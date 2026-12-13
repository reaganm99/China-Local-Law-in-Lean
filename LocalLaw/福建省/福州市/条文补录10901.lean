import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第七十一条（节选）　常务委员会根据实际需要设立基层立法联系点，建立完善联系与指导机制，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_9a18f0e06cd7_71 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，建立完善联系与指导机制，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_9a18f0e06cd7_71 (e : Evidence) :
    review check_9a18f0e06cd7_71 e = .recorded ↔ e.scope check_9a18f0e06cd7_71.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9a18f0e06cd7_71 e = .yes ∧ e.record check_9a18f0e06cd7_71.action = .yes ∧
      e.follows check_9a18f0e06cd7_71.basis check_9a18f0e06cd7_71.action = .yes :=
  recorded_iff check_9a18f0e06cd7_71 e
example : tests check_9a18f0e06cd7_71 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第三十二条（节选）　市人民代表大会代表向大会提出的建议、批评和意见，以及提出的议案经主席团决定作为建议、批评和意见处理的，按照《福州市人民代表大会代表建议、批评和意见处理办法》办理。
明示办理依据和办理记录
-/
def check_89354d4785b3_32 : Rule :=
  ⟨"市人民代表大会代表向大会提出的建议、批评和意见，以及提出的议案经主席团决定作为建议、批评和意见处理的，", .standard, "按照《福州市人民代表大会代表建议、批评和意见处理办法》", "办理"⟩
theorem rule_89354d4785b3_32 (e : Evidence) :
    review check_89354d4785b3_32 e = .recorded ↔ e.scope check_89354d4785b3_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_89354d4785b3_32 e = .yes ∧ e.record check_89354d4785b3_32.action = .yes ∧
      e.follows check_89354d4785b3_32.basis check_89354d4785b3_32.action = .yes :=
  recorded_iff check_89354d4785b3_32 e
example : tests check_89354d4785b3_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第七条（节选）　依法确定的轨道交通建设、运营单位依照本条例分别负责轨道交通的建设、运营、开发等工作。
明示办理依据和办理记录
-/
def check_c1c8ed7b74ac_7 : Rule :=
  ⟨"依法确定的轨道交通建设、运营单位", .standard, "依照本条例", "分别负责轨道交通的建设、运营、开发等工作"⟩
theorem rule_c1c8ed7b74ac_7 (e : Evidence) :
    review check_c1c8ed7b74ac_7 e = .recorded ↔ e.scope check_c1c8ed7b74ac_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c1c8ed7b74ac_7 e = .yes ∧ e.record check_c1c8ed7b74ac_7.action = .yes ∧
      e.follows check_c1c8ed7b74ac_7.basis check_c1c8ed7b74ac_7.action = .yes :=
  recorded_iff check_c1c8ed7b74ac_7 e
example : tests check_c1c8ed7b74ac_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第三条（节选）　爱国卫生运动委员会成员单位按照责任分工，履行除四害工作职责。
授权范围和办理记录
-/
def check_d4bce5fd1a53_3 : Rule :=
  ⟨"爱国卫生运动委员会成员单位", .authorization, "按照责任分工", "履行除四害工作职责"⟩
theorem rule_d4bce5fd1a53_3 (e : Evidence) :
    review check_d4bce5fd1a53_3 e = .recorded ↔ e.scope check_d4bce5fd1a53_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d4bce5fd1a53_3 e = .yes ∧ e.record check_d4bce5fd1a53_3.action = .yes ∧
      e.follows check_d4bce5fd1a53_3.basis check_d4bce5fd1a53_3.action = .yes :=
  recorded_iff check_d4bce5fd1a53_3 e
example : tests check_d4bce5fd1a53_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
