import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第一条（节选）　为了继承和弘扬中医药，保障和促进中医药事业创新发展，保护人民生命安全和身体健康，推进健康天津建设，根据《中华人民共和国中医药法》等法律、行政法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_fe8bfe3d2452_1 : Rule :=
  ⟨"为了继承和弘扬中医药，保障和促进中医药事业创新发展，保护人民生命安全和身体健康，推进健康天津建设，根据《中华人民共和国中医药法》等法律、行政法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_fe8bfe3d2452_1 (e : Evidence) :
    review check_fe8bfe3d2452_1 e = .recorded ↔ e.scope check_fe8bfe3d2452_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fe8bfe3d2452_1 e = .yes ∧ e.record check_fe8bfe3d2452_1.action = .yes ∧
      e.follows check_fe8bfe3d2452_1.basis check_fe8bfe3d2452_1.action = .yes :=
  recorded_iff check_fe8bfe3d2452_1 e
example : tests check_fe8bfe3d2452_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市制定规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc368e0c87
原文节选
第一条（节选）　根据《中华人民共和国行政处罚法》第十三条第二款的规定，结合本市实际情况，制定本规定。
地方制定条款中的本地实际
-/
def check_5f993e8cfc3b_1 : Rule :=
  ⟨"根据《中华人民共和国行政处罚法》第十三条第二款的规定，", .circumstance, "结合本市实际情况", "制定本规定"⟩
theorem rule_5f993e8cfc3b_1 (e : Evidence) :
    review check_5f993e8cfc3b_1 e = .recorded ↔ e.scope check_5f993e8cfc3b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5f993e8cfc3b_1 e = .yes ∧ e.record check_5f993e8cfc3b_1.action = .yes ∧
      e.follows check_5f993e8cfc3b_1.basis check_5f993e8cfc3b_1.action = .yes :=
  recorded_iff check_5f993e8cfc3b_1 e
example : tests check_5f993e8cfc3b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，结合本市实际，制定本实施细则。
地方制定条款中的本地实际
-/
def check_6c08b68ed8d9_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，", .circumstance, "结合本市实际", "制定本实施细则"⟩
theorem rule_6c08b68ed8d9_1 (e : Evidence) :
    review check_6c08b68ed8d9_1 e = .recorded ↔ e.scope check_6c08b68ed8d9_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6c08b68ed8d9_1 e = .yes ∧ e.record check_6c08b68ed8d9_1.action = .yes ∧
      e.follows check_6c08b68ed8d9_1.basis check_6c08b68ed8d9_1.action = .yes :=
  recorded_iff check_6c08b68ed8d9_1 e
example : tests check_6c08b68ed8d9_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
