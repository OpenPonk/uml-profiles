"
I am a factory and builder for the OpenPonk Clock UML profile. I define the profile, construct stereotypes like 'Clock', and provide example models demonstrating how to apply these stereotypes to UML Classes.
"
Class {
	#name : 'ClClockProfileFactory',
	#superclass : 'OPUmlCustomProfile',
	#category : 'OpenPonk-ClockProfile-Model',
	#package : 'OpenPonk-ClockProfile',
	#tag : 'Model'
}

{ #category : 'class initialization' }
ClClockProfileFactory class >> reset [

	<script>
	super reset
]

{ #category : 'actions' }
ClClockProfileFactory >> createProfile [

	| profile classMetaclass clock clockPair |
	profile := OPUMLProfile new
		           name: 'Clock';
		           uuid: '_0';
		           URI: 'http://www.example.com/Clock/0.1';
		           implementationPackage: 'OpenPonk-ClockProfile';
		           implementationPrefix: 'Cl'.
	classMetaclass := self metaClassNamed: 'Class'.
	clockPair := self newStereotype: 'Clock' to: classMetaclass.
	profile packagedElements addAll: clockPair.
	clock := clockPair first.
	OPUMLProperty new
		name: 'osVersion';
		uuid: clock uuid , '-osVersion';
		owningClass: clock;
		type: (OPUMLPrimitiveType new name: 'String').
	OPUMLProperty new
		name: 'posixCompliant';
		uuid: clock uuid , '-posixCompliant';
		owningClass: clock;
		type: (OPUMLPrimitiveType new name: 'Boolean').
	profile ownedStereotype do: [ :each | each profile: profile ].
	^ profile
]

{ #category : 'instance creation' }
ClClockProfileFactory >> modelWithAppliedStereotype [

	<gtExample>
	| model class profile |
	model := OPUMLPackage new name: 'Empty Model'.
	profile := self class profile.
	model profileApplications add: (OPUMLProfileApplication new appliedProfile: profile).
	class := OPUMLClass new name: 'StopWatch'.
	class applyStereotype: (profile packagedElements detect: [ :each | each name = 'Clock' ]) implementationClass new.
	model packagedElements add: class.
	^ model
]
