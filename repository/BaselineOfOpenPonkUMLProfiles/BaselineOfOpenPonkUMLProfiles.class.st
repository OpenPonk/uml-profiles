"
Baseline for https://github.com/OpenPonk/uml-profiles
"
Class {
	#name : 'BaselineOfOpenPonkUMLProfiles',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfOpenPonkUMLProfiles',
	#package : 'BaselineOfOpenPonkUMLProfiles'
}

{ #category : 'baselines' }
BaselineOfOpenPonkUMLProfiles >> baseline: spec [

	<baseline>
	spec for: #common do: [
			spec baseline: 'OpenPonkUMLMetamodel' with: [ spec repository: 'github://OpenPonk/uml-metamodel' ].
			spec baseline: 'OpenPonkUMLXMI' with: [ spec repository: 'github://OpenPonk/uml-xmi' ].
			spec package: 'OpenPonk-UML-Profiles' with: [ spec requires: #( 'OpenPonkUMLMetamodel' 'OpenPonkUMLXMI' ) ].
			spec package: 'OpenPonk-ClockProfile' with: [ spec requires: #( 'OpenPonk-UML-Profiles' ) ].
			spec package: 'OpenPonk-IssuesProfile' with: [ spec requires: #( 'OpenPonk-UML-Profiles' ) ].
			spec
				package: 'OpenPonk-UML-Profiles-Tests'
				with: [ spec requires: #( 'OpenPonk-UML-Profiles' 'OpenPonk-ClockProfile' 'OpenPonk-IssuesProfile' ) ].
			spec
				group: 'default'
				with: #( 'OpenPonk-UML-Profiles' 'OpenPonk-ClockProfile' 'OpenPonk-IssuesProfile' 'OpenPonk-UML-Profiles-Tests' ) ]
]
