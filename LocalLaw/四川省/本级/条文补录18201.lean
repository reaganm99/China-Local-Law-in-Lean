import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法），结合四川省实际，制定本实施办法。
地方制定条款中的本地实际
-/
def check_9dd5f7b353fc_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法），", .circumstance, "结合四川省实际", "制定本实施办法"⟩
theorem rule_9dd5f7b353fc_1 (e : Evidence) :
    review check_9dd5f7b353fc_1 e = .recorded ↔ e.scope check_9dd5f7b353fc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9dd5f7b353fc_1 e = .yes ∧ e.record check_9dd5f7b353fc_1.action = .yes ∧
      e.follows check_9dd5f7b353fc_1.basis check_9dd5f7b353fc_1.action = .yes :=
  recorded_iff check_9dd5f7b353fc_1 e
example : tests check_9dd5f7b353fc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第一条（节选）　根据《中华人民共和国民办教育促进法》以及有关法律、法规的规定，结合四川省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_2d6dc5288e99_1 : Rule :=
  ⟨"根据《中华人民共和国民办教育促进法》以及有关法律、法规的规定，", .circumstance, "结合四川省实际", "制定本办法"⟩
theorem rule_2d6dc5288e99_1 (e : Evidence) :
    review check_2d6dc5288e99_1 e = .recorded ↔ e.scope check_2d6dc5288e99_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2d6dc5288e99_1 e = .yes ∧ e.record check_2d6dc5288e99_1.action = .yes ∧
      e.follows check_2d6dc5288e99_1.basis check_2d6dc5288e99_1.action = .yes :=
  recorded_iff check_2d6dc5288e99_1 e
example : tests check_2d6dc5288e99_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287e68bf38f9
原文节选
第一条（节选）　依据《中华人民共和国行政处罚法》第十三条第二款的规定，结合四川省的实际，制定本规定。
地方制定条款中的本地实际
-/
def check_2574f0c03cea_1 : Rule :=
  ⟨"依据《中华人民共和国行政处罚法》第十三条第二款的规定，", .circumstance, "结合四川省的实际", "制定本规定"⟩
theorem rule_2574f0c03cea_1 (e : Evidence) :
    review check_2574f0c03cea_1 e = .recorded ↔ e.scope check_2574f0c03cea_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2574f0c03cea_1 e = .yes ∧ e.record check_2574f0c03cea_1.action = .yes ∧
      e.follows check_2574f0c03cea_1.basis check_2574f0c03cea_1.action = .yes :=
  recorded_iff check_2574f0c03cea_1 e
example : tests check_2574f0c03cea_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第一条（节选）　根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合四川省实际，制定本实施办法。
地方制定条款中的本地实际
-/
def check_26a56d2cdbd4_1 : Rule :=
  ⟨"根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，", .circumstance, "结合四川省实际", "制定本实施办法"⟩
theorem rule_26a56d2cdbd4_1 (e : Evidence) :
    review check_26a56d2cdbd4_1 e = .recorded ↔ e.scope check_26a56d2cdbd4_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_26a56d2cdbd4_1 e = .yes ∧ e.record check_26a56d2cdbd4_1.action = .yes ∧
      e.follows check_26a56d2cdbd4_1.basis check_26a56d2cdbd4_1.action = .yes :=
  recorded_iff check_26a56d2cdbd4_1 e
example : tests check_26a56d2cdbd4_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第一条（节选）　根据《中华人民共和国生态环境法典》等法律法规，结合四川省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_138321ee86d2_1 : Rule :=
  ⟨"根据《中华人民共和国生态环境法典》等法律法规，", .circumstance, "结合四川省实际", "制定本条例"⟩
theorem rule_138321ee86d2_1 (e : Evidence) :
    review check_138321ee86d2_1 e = .recorded ↔ e.scope check_138321ee86d2_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_138321ee86d2_1 e = .yes ∧ e.record check_138321ee86d2_1.action = .yes ∧
      e.follows check_138321ee86d2_1.basis check_138321ee86d2_1.action = .yes :=
  recorded_iff check_138321ee86d2_1 e
example : tests check_138321ee86d2_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第一条（节选）　为防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》等法律、法规，结合四川省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_e6dde9287e30_1 : Rule :=
  ⟨"为防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》等法律、法规，", .circumstance, "结合四川省实际", "制定本条例"⟩
theorem rule_e6dde9287e30_1 (e : Evidence) :
    review check_e6dde9287e30_1 e = .recorded ↔ e.scope check_e6dde9287e30_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e6dde9287e30_1 e = .yes ∧ e.record check_e6dde9287e30_1.action = .yes ∧
      e.follows check_e6dde9287e30_1.basis check_e6dde9287e30_1.action = .yes :=
  recorded_iff check_e6dde9287e30_1 e
example : tests check_e6dde9287e30_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
