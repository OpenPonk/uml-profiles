"
Verifies the Issues example UML profile factory, IssueTag stereotype properties, bidirectional UML element extension links, idempotent stereotype application, and XMI roundtrip serialization.
"
Class {
	#name : 'IPIssuesProfileTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-UML-Profiles-Tests-IssuesProfile',
	#package : 'OpenPonk-UML-Profiles-Tests',
	#tag : 'IssuesProfile'
}

{ #category : 'tests' }
IPIssuesProfileTest >> testApplyAndUnapplyStereotypeIsIdempotent [

	| umlClass firstTag secondTag |
	umlClass := OPUMLClass new name: 'Ticket'.
	firstTag := IPIssueTag new.
	secondTag := IPIssueTag new.
	umlClass applyStereotype: firstTag.
	self assert: umlClass appliedStereotypes size equals: 1.
	self assert: umlClass extension_IssueTag identicalTo: firstTag.
	self assert: firstTag base_Element identicalTo: umlClass.
	self assert: (firstTag oclIsTypeOf: 'IssueTag') description: 'IssueTag stereotype should identify as IssueTag'.

	umlClass applyStereotype: secondTag.
	self assert: umlClass appliedStereotypes size equals: 1.
	self assert: umlClass extension_IssueTag identicalTo: firstTag.

	umlClass unapplyStereotype: firstTag.
	self assertEmpty: umlClass appliedStereotypes.
	self assert: umlClass extension_IssueTag isNil description: 'Unapplying IssueTag should clear extension_IssueTag'.
	self assert: firstTag base_Element isNil description: 'Unapplying IssueTag should clear base_Element'
]

{ #category : 'tests' }
IPIssuesProfileTest >> testBidirectionalExtensionLink [

	| firstElement secondElement issueTag |
	firstElement := OPUMLClass new name: 'First'.
	secondElement := OPUMLClass new name: 'Second'.
	issueTag := IPIssueTag new.

	firstElement extension_IssueTag: issueTag.
	self assert: firstElement extension_IssueTag identicalTo: issueTag.
	self assert: issueTag base_Element identicalTo: firstElement.

	issueTag base_Element: secondElement.
	self assert: firstElement extension_IssueTag isNil description: 'Previous element extension should be cleared on reassignment'.
	self assert: secondElement extension_IssueTag identicalTo: issueTag.
	self assert: issueTag base_Element identicalTo: secondElement.

	issueTag base_Element: nil.
	self assert: secondElement extension_IssueTag isNil description: 'Clearing base_Element should clear extension_IssueTag'.
	self assert: issueTag base_Element isNil description: 'base_Element should be nil after clearing'
]

{ #category : 'tests' }
IPIssuesProfileTest >> testClassAAndClassB [

	| factory classA classB |
	factory := IPIssuesProfileFactory new.
	classA := factory classA.
	self assert: classA name equals: 'A'.
	self assert: classA uuid equals: 'A'.
	self assertCollection: (classA ownedAttributes collect: #name) hasSameElements: #( 'width' 'length' ).
	self assertCollection: (classA ownedAttributes collect: #uuid) hasSameElements: #( 'A-width' 'A-length' ).

	classB := factory classB.
	self assert: classB name equals: 'B'.
	self assert: classB uuid equals: 'B'.
	self assertCollection: (classB ownedAttributes collect: #name) hasSameElements: #( 'x' 'y' ).
	self assertCollection: (classB ownedAttributes collect: #uuid) hasSameElements: #( 'B-x' 'B-y' ).
	self assert: (classB ownedAttributes detect: [ :each | each name = 'x' ]) type name equals: 'String'
]

{ #category : 'tests' }
IPIssuesProfileTest >> testCreateProfile [

	| profile issueTagStereotype reviewedProperty |
	profile := IPIssuesProfileFactory new createProfile.
	self assert: profile name equals: 'IssuesProfile'.
	self assert: profile URI equals: 'http://www.example.com/IssuesProfile/0.0'.
	self assert: profile implementationPackage equals: 'OpenPonk-IssuesProfile'.
	self assert: profile implementationPrefix equals: 'IP'.
	self assert: profile packageImports size equals: 1.
	self assert: profile metamodelReferences size equals: 1.
	self assert: profile ownedStereotype size equals: 1.
	issueTagStereotype := profile ownedStereotype anyOne.
	self assert: issueTagStereotype name equals: #IssueTag.
	self assert: issueTagStereotype profile identicalTo: profile.
	reviewedProperty := issueTagStereotype ownedAttributes detect: [ :each | each name = 'reviewed' ].
	self deny: reviewedProperty defaultValue value description: 'reviewed property defaultValue should be false'
]

{ #category : 'tests' }
IPIssuesProfileTest >> testExampleModelAndXmiRoundtrip [

	| model xmi readModel classA |
	model := IPIssuesProfileFactory new exampleModel.
	self assert: model name equals: 'Empty Model'.
	self assert: model profileApplications size equals: 1.
	self assert: model profileApplications first appliedProfile identicalTo: IPIssuesProfileFactory profile.
	self assertCollection: (model packagedElements collect: #name) hasSameElements: #( 'A' 'B' ).
	classA := model packagedElements detect: [ :each | each name = 'A' ].
	classA appliedStereotypes first reviewed: true.

	xmi := OPUMLXMIWriter toString: model.
	readModel := OPUMLXMIReader readFrom: xmi readStream.
	self assertCollection: (readModel packagedElements collect: #name) hasSameElements: #( 'A' 'B' ).
	self
		assert: (readModel packagedElements detect: [ :each | each name = 'A' ]) appliedStereotypes first reviewed
		description: 'Deserialized IssueTag should preserve reviewed = true'.
	self
		deny: (readModel packagedElements detect: [ :each | each name = 'B' ]) appliedStereotypes first reviewed
		description: 'Deserialized IssueTag should preserve reviewed = false'
]

{ #category : 'tests' }
IPIssuesProfileTest >> testIssueTagPropertiesAndMetaClass [

	| issueTag |
	issueTag := IPIssueTag new.
	self deny: issueTag reviewed description: 'reviewed should default to false'.
	self assert: issueTag umlClassName equals: 'IssueTag'.
	self assert: issueTag umlMetaClass name equals: #IssueTag.
	self assert: issueTag uuid isNotNil description: 'IssueTag stereotype should provide a UUID'.

	issueTag reviewed: true.
	self assert: issueTag reviewed description: 'reviewed should reflect assigned true value'
]

{ #category : 'tests' }
IPIssuesProfileTest >> testProfileReset [

	| firstProfile secondProfile |
	IPIssuesProfileFactory reset.
	firstProfile := IPIssuesProfileFactory profile.
	IPIssuesProfileFactory reset.
	secondProfile := IPIssuesProfileFactory profile.
	self deny: secondProfile identicalTo: firstProfile
]
