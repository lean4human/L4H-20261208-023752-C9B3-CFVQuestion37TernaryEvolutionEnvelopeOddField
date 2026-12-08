-- trureturing-ref: ae730907a652f2aa2eabd563a82c9a38e038b9d3
import Target
import D5.S3.QuadraticForms.EvolutionAlgebras.TernaryOddFieldEnvelope

theorem wishpool_solution : wishpool_target_prop := by
  intro K V _ _ _ htwo hcard hdim μ hcomm
  obtain ⟨ν, f, hdim', hE, hnat, hinj, hmul, hspan⟩ :=
    D5.S3.QuadraticForms.EvolutionAlgebras.TernaryOddFieldEnvelope.five_dimensional_envelope
      htwo hcard μ hdim hcomm
  exact ⟨ν, f, hdim', hE.1, hnat, hinj, hmul, hspan⟩
