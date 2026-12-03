"
Verifies custom UML profile construction, URI matching, metaclass lookup caching, stereotype extension creation, and profile/stereotype implementation metadata.
"
Class {
	#name : 'OPUmlCustomProfileTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-UML-Profiles-Tests-Profile',
	#package : 'OpenPonk-UML-Profiles-Tests',
	#tag : 'Profile'
}

{ #category : 'tests' }
OPUmlCustomProfileTest >> testCreateProfileIsSubclassResponsibility [

	self should: [ OPUmlCustomProfile new createProfile ] raise: SubclassResponsibility
]

{ #category : 'tests' }
OPUmlCustomProfileTest >> testLegacyURIsDefaultsToEmpty [

	self assertEmpty: OPUmlCustomProfile legacyURIs
]

{ #category : 'tests' }
OPUmlCustomProfileTest >> testMatchesURI [

	self
		assert: (ClClockProfileFactory matchesURI: 'http://www.example.com/Clock/0.1')
		description: 'Profile factory should match its primary profile URI'.
	self
		deny: (ClClockProfileFactory matchesURI: 'http://www.example.com/Unknown/0.1')
		description: 'Profile factory should reject an unknown URI'
]

{ #category : 'tests' }
OPUmlCustomProfileTest >> testMetaClassForCachesResultAndResets [

	| firstLookup secondLookup |
	ClClockProfileFactory reset.
	firstLookup := ClClockProfileFactory metaClassFor: ClClock new.
	secondLookup := ClClockProfileFactory metaClassFor: ClClock new.
	self assert: firstLookup name equals: 'Clock'.
	self assert: secondLookup identicalTo: firstLookup
]

{ #category : 'tests' }
OPUmlCustomProfileTest >> testMetaClassNamed [

	| classMetaClass |
	classMetaClass := OPUmlCustomProfile new metaClassNamed: 'Class'.
	self assert: classMetaClass name equals: 'Class'
]

{ #category : 'tests' }
OPUmlCustomProfileTest >> testNewStereotypeOptionalAndRequired [

	| classMetaClass optionalPair optionalStereotype optionalExtension requiredPair requiredExtension |
	classMetaClass := OPUmlCustomProfile new metaClassNamed: 'Class'.
	optionalPair := OPUmlCustomProfile new newStereotype: 'Sample' to: classMetaClass.
	optionalStereotype := optionalPair first.
	optionalExtension := optionalPair second.
	self assert: optionalStereotype name equals: 'Sample'.
	self assert: optionalStereotype uuid equals: 'Sample'.
	self assert: optionalExtension name equals: 'Class_Sample'.
	self assert: optionalExtension uuid equals: 'Class_Sample'.
	self assert: optionalExtension ownedEnd name equals: 'extension_Sample'.
	self assert: optionalExtension ownedEnd aggregation equals: OPUMLAggregationKind composite.
	self assert: optionalExtension ownedEnd lowerValue value equals: 0.
	self assert: optionalExtension memberEnds size equals: 2.
	self assert: optionalExtension memberEnds first name equals: 'base_Class'.
	self assert: optionalExtension memberEnds first type identicalTo: classMetaClass.

	requiredPair := OPUmlCustomProfile new newStereotype: 'RequiredSample' to: classMetaClass optional: false.
	requiredExtension := requiredPair second.
	self assert: requiredExtension ownedEnd lowerValue value equals: 1
]

{ #category : 'tests' }
OPUmlCustomProfileTest >> testProfileCachingAndReset [

	| firstProfile secondProfile resetProfile |
	ClClockProfileFactory reset.
	firstProfile := ClClockProfileFactory profile.
	secondProfile := ClClockProfileFactory profile.
	self assert: secondProfile identicalTo: firstProfile.
	ClClockProfileFactory reset.
	resetProfile := ClClockProfileFactory profile.
	self deny: resetProfile identicalTo: firstProfile
]

{ #category : 'tests' }
OPUmlCustomProfileTest >> testProfileImplementationPackageAndPrefix [

	| profile returnedFromPackage returnedFromPrefix |
	profile := OPUMLProfile new.
	self assert: profile implementationPackage equals: 'Unclassified'.
	self assert: profile implementationPrefix equals: 'XYZ'.

	returnedFromPackage := profile implementationPackage: 'Custom-Package'.
	returnedFromPrefix := profile implementationPrefix: 'CP'.
	self assert: returnedFromPackage identicalTo: profile.
	self assert: returnedFromPrefix identicalTo: profile.
	self assert: profile implementationPackage equals: 'Custom-Package'.
	self assert: profile implementationPrefix equals: 'CP'
]

{ #category : 'tests' }
OPUmlCustomProfileTest >> testProfileRegistersProviderWithXMIReader [

	[
		OPUMLXMIReader unregisterProfileFactoryProviderFor: OPUmlCustomProfile.
		self denyCollection: OPUMLXMIReader defaultProfileFactories includesAny: {
				ClClockProfileFactory.
				IPIssuesProfileFactory }.
		OPUmlCustomProfile initialize.
		self assertCollection: OPUMLXMIReader defaultProfileFactories includesAll: {
				ClClockProfileFactory.
				IPIssuesProfileFactory } ] ensure: [ OPUmlCustomProfile initialize ]
]

{ #category : 'tests' }
OPUmlCustomProfileTest >> testStereotypeImplementationClassAndName [

	| profile stereotype |
	profile := OPUMLProfile new
		           implementationPrefix: 'Cl';
		           yourself.
	stereotype := OPUMLStereotype new
		              name: 'Clock';
		              yourself.
	profile packagedElements add: stereotype.
	self assert: stereotype implementationClassName equals: #ClClock.
	self assert: stereotype implementationClass identicalTo: ClClock.

	stereotype tagAt: #implementationClassName put: #IPIssueTag.
	self assert: stereotype implementationClassName equals: #IPIssueTag.
	self assert: stereotype implementationClass identicalTo: IPIssueTag
]
