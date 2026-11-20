"
I am a builder and manager for custom UML profiles. I provide an API to dynamically construct UML profiles, define new stereotypes, and establish extensions mapping those stereotypes to specific UML metaclasses.
"
Class {
	#name : 'OPUmlCustomProfile',
	#superclass : 'Object',
	#classInstVars : [
		'profile',
		'metaClassMap'
	],
	#category : 'OpenPonk-UML-Profiles-Profile',
	#package : 'OpenPonk-UML-Profiles',
	#tag : 'Profile'
}

{ #category : 'class initialization' }
OPUmlCustomProfile class >> initialize [

	OPUMLXMIReader registerProfileFactoryProvider: [ self allSubclasses reject: #isAbstract ] for: self
]

{ #category : 'accessing' }
OPUmlCustomProfile class >> legacyURIs [
	^ #()
]

{ #category : 'testing' }
OPUmlCustomProfile class >> matchesURI: aUriString [
	^ self profile URI = aUriString or: [ self legacyURIs includes: aUriString ]
]

{ #category : 'accessing' }
OPUmlCustomProfile class >> metaClassFor: anElement [
	"
	metaClassMap := nil
	"

	metaClassMap
		ifNil: [ metaClassMap := (self profile ownedStereotype collect: [ :each | each name -> each ])
				asDictionary ].
	^ metaClassMap at: anElement umlClassName
]

{ #category : 'accessing' }
OPUmlCustomProfile class >> profile [
	<script: 'self profile inspect'>
	^ profile ifNil: [ profile := self new createProfile ]
]

{ #category : 'class initialization' }
OPUmlCustomProfile class >> reset [

	<script>
	profile := nil.
	metaClassMap := nil
]

{ #category : 'actions' }
OPUmlCustomProfile >> createProfile [
	^ self subclassResponsibility
]

{ #category : 'actions' }
OPUmlCustomProfile >> metaClassNamed: aClassName [
	^ OPUMLXMISpecsStorage metaClassNamed: aClassName
]

{ #category : 'instance creation' }
OPUmlCustomProfile >> newStereotype: aName to: aBaseClass [
	^ self newStereotype: aName to: aBaseClass optional: true
]

{ #category : 'instance creation' }
OPUmlCustomProfile >> newStereotype: aName to: aBaseClass optional: isOptional [

	| stereotype baseName extension baseProperty extensionProperty |
	baseName := aBaseClass name.
	stereotype := OPUMLStereotype new name: aName.
	stereotype uuid: stereotype name.
	extension := OPUMLExtension new.
	extension name: (String streamContents: [ :stream |
				 stream << baseName.
				 stream << '_'.
				 stream << aName ]).
	extension uuid: extension name.
	(baseProperty := OPUMLProperty new)
		name: 'base_' , baseName;
		uuid: (String streamContents: [ :stream |
						 stream << stereotype uuid.
						 stream << '-'.
						 stream << baseProperty name ]);
		owningClass: stereotype;
		type: aBaseClass.
	(extensionProperty := OPUMLProperty new)
		name: 'extension_' , stereotype name;
		uuid: (String streamContents: [ :stream |
						 stream << extension uuid.
						 stream << '-'.
						 stream << extensionProperty name ]);
		owningAssociation: extension;
		aggregation: OPUMLAggregationKind composite;
		type: stereotype.
	extension memberEnds: {
			baseProperty.
			extensionProperty }.
	extension ownedEnd: extensionProperty.
	extensionProperty lowerValue: (OPUMLLiteralInteger new
			 value: (isOptional
					  ifTrue: [ 0 ]
					  ifFalse: [ 1 ]);
			 uuid: extensionProperty uuid , '-_lowerValue').
	^ {
		  stereotype.
		  extension }
]
