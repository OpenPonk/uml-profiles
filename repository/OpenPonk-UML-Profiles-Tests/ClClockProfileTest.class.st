"
Verifies the Clock example UML profile factory, Clock stereotype properties, bidirectional UML class extension links, idempotent stereotype application, and XMI roundtrip serialization.
"
Class {
	#name : 'ClClockProfileTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-UML-Profiles-Tests-ClockProfile',
	#package : 'OpenPonk-UML-Profiles-Tests',
	#tag : 'ClockProfile'
}

{ #category : 'tests' }
ClClockProfileTest >> testApplyAndUnapplyStereotypeIsIdempotent [

	| umlClass firstClock secondClock |
	umlClass := OPUMLClass new name: 'Watch'.
	firstClock := ClClock new.
	secondClock := ClClock new.
	umlClass applyStereotype: firstClock.
	self assert: umlClass appliedStereotypes size equals: 1.
	self assert: umlClass extension_Clock identicalTo: firstClock.
	self assert: firstClock base_Class identicalTo: umlClass.
	self assert: (firstClock oclIsTypeOf: 'Clock') description: 'Clock stereotype should identify as Clock'.

	umlClass applyStereotype: secondClock.
	self assert: umlClass appliedStereotypes size equals: 1.
	self assert: umlClass extension_Clock identicalTo: firstClock.

	umlClass unapplyStereotype: firstClock.
	self assertEmpty: umlClass appliedStereotypes.
	self assert: umlClass extension_Clock isNil description: 'Unapplying Clock should clear extension_Clock'.
	self assert: firstClock base_Class isNil description: 'Unapplying Clock should clear base_Class'
]

{ #category : 'tests' }
ClClockProfileTest >> testBidirectionalExtensionLink [

	| firstClass secondClass clock |
	firstClass := OPUMLClass new name: 'First'.
	secondClass := OPUMLClass new name: 'Second'.
	clock := ClClock new.

	firstClass extension_Clock: clock.
	self assert: firstClass extension_Clock identicalTo: clock.
	self assert: clock base_Class identicalTo: firstClass.

	clock base_Class: secondClass.
	self assert: firstClass extension_Clock isNil description: 'Previous class extension should be cleared on reassignment'.
	self assert: secondClass extension_Clock identicalTo: clock.
	self assert: clock base_Class identicalTo: secondClass.

	clock base_Class: nil.
	self assert: secondClass extension_Clock isNil description: 'Clearing base_Class should clear extension_Clock'.
	self assert: clock base_Class isNil description: 'base_Class should be nil after clearing'
]

{ #category : 'tests' }
ClClockProfileTest >> testClockPropertiesAndMetaClass [

	| clock |
	clock := ClClock new.
	self deny: clock posixCompliant description: 'posixCompliant should default to false'.
	self assert: clock osVersion isNil description: 'osVersion should default to nil'.
	self assert: clock umlClassName equals: 'Clock'.
	self assert: clock umlMetaClass name equals: 'Clock'.
	self assert: clock uuid isNotNil description: 'Clock stereotype should provide a UUID'.

	clock
		osVersion: 'Linux 6.1';
		posixCompliant: true.
	self assert: clock osVersion equals: 'Linux 6.1'.
	self assert: clock posixCompliant description: 'posixCompliant should reflect assigned true value'
]

{ #category : 'tests' }
ClClockProfileTest >> testCreateProfile [

	| profile clockStereotype propertyNames |
	profile := ClClockProfileFactory new createProfile.
	self assert: profile name equals: 'Clock'.
	self assert: profile URI equals: 'http://www.example.com/Clock/0.1'.
	self assert: profile implementationPackage equals: 'OpenPonk-ClockProfile'.
	self assert: profile implementationPrefix equals: 'Cl'.
	self assert: profile ownedStereotype size equals: 1.
	clockStereotype := profile ownedStereotype anyOne.
	self assert: clockStereotype name equals: 'Clock'.
	self assert: clockStereotype profile identicalTo: profile.
	propertyNames := clockStereotype ownedAttributes collect: #name.
	self assertCollection: propertyNames hasSameElements: #( 'base_Class' 'osVersion' 'posixCompliant' )
]

{ #category : 'tests' }
ClClockProfileTest >> testModelWithAppliedStereotypeAndXmiRoundtrip [

	| model stopWatch clock xmi readModel readStopWatch readClock |
	model := ClClockProfileFactory new modelWithAppliedStereotype.
	self assert: model name equals: 'Empty Model'.
	self assert: model profileApplications size equals: 1.
	self assert: model profileApplications first appliedProfile identicalTo: ClClockProfileFactory profile.
	self assert: model packagedElements size equals: 1.
	stopWatch := model packagedElements first.
	self assert: stopWatch name equals: 'StopWatch'.
	self assert: stopWatch appliedStereotypes size equals: 1.
	clock := stopWatch appliedStereotypes first.
	self assert: clock class identicalTo: ClClock.
	clock
		osVersion: 'POSIX-2024';
		posixCompliant: true.

	xmi := OPUMLXMIWriter toString: model.
	readModel := OPUMLXMIReader readFrom: xmi readStream.
	readStopWatch := readModel packagedElements first.
	self assert: readStopWatch name equals: 'StopWatch'.
	self assert: readStopWatch appliedStereotypes size equals: 1.
	readClock := readStopWatch appliedStereotypes first.
	self assert: readClock class identicalTo: ClClock.
	self assert: readClock osVersion equals: 'POSIX-2024'.
	self assert: readClock posixCompliant description: 'Deserialized Clock stereotype should preserve posixCompliant'
]
