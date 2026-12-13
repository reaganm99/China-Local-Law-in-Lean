import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第一条（节选）　为了继承和弘扬中医药，保障和促进本市中医药传承创新发展，推进健康上海建设，保护公众健康，根据《中华人民共和国中医药法》和其他法律、行政法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_081afdb5775d_1 : Rule :=
  ⟨"为了继承和弘扬中医药，保障和促进本市中医药传承创新发展，推进健康上海建设，保护公众健康，根据《中华人民共和国中医药法》和其他法律、行政法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_081afdb5775d_1 (e : Evidence) :
    review check_081afdb5775d_1 e = .recorded ↔ e.scope check_081afdb5775d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_081afdb5775d_1 e = .yes ∧ e.record check_081afdb5775d_1.action = .yes ∧
      e.follows check_081afdb5775d_1.basis check_081afdb5775d_1.action = .yes :=
  recorded_iff check_081afdb5775d_1 e
example : tests check_081afdb5775d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第一条（节选）　为了妥善处理中小学校学生伤害事故，保障中小学生和学校的合法权益，维护正常的教育教学秩序，根据国家有关法律、行政法规的规定，结合本市实际情况，制定本条例。
地方制定条款中的本地实际
-/
def check_911c981b2ee7_1 : Rule :=
  ⟨"为了妥善处理中小学校学生伤害事故，保障中小学生和学校的合法权益，维护正常的教育教学秩序，根据国家有关法律、行政法规的规定，", .circumstance, "结合本市实际情况", "制定本条例"⟩
theorem rule_911c981b2ee7_1 (e : Evidence) :
    review check_911c981b2ee7_1 e = .recorded ↔ e.scope check_911c981b2ee7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_911c981b2ee7_1 e = .yes ∧ e.record check_911c981b2ee7_1.action = .yes ∧
      e.follows check_911c981b2ee7_1.basis check_911c981b2ee7_1.action = .yes :=
  recorded_iff check_911c981b2ee7_1 e
example : tests check_911c981b2ee7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，结合本市实际，制定本实施细则。
地方制定条款中的本地实际
-/
def check_c4eb1675a11e_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《全国人民代表大会常务委员会关于县级以下人民代表大会代表直接选举的若干规定》，", .circumstance, "结合本市实际", "制定本实施细则"⟩
theorem rule_c4eb1675a11e_1 (e : Evidence) :
    review check_c4eb1675a11e_1 e = .recorded ↔ e.scope check_c4eb1675a11e_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c4eb1675a11e_1 e = .yes ∧ e.record check_c4eb1675a11e_1.action = .yes ∧
      e.follows check_c4eb1675a11e_1.basis check_c4eb1675a11e_1.action = .yes :=
  recorded_iff check_c4eb1675a11e_1 e
example : tests check_c4eb1675a11e_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第一条（节选）　根据《中华人民共和国突发事件应对法》，结合本市实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_65cd11a7a5ee_1 : Rule :=
  ⟨"根据《中华人民共和国突发事件应对法》，", .circumstance, "结合本市实际情况", "制定本办法"⟩
theorem rule_65cd11a7a5ee_1 (e : Evidence) :
    review check_65cd11a7a5ee_1 e = .recorded ↔ e.scope check_65cd11a7a5ee_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_65cd11a7a5ee_1 e = .yes ∧ e.record check_65cd11a7a5ee_1.action = .yes ∧
      e.follows check_65cd11a7a5ee_1.basis check_65cd11a7a5ee_1.action = .yes :=
  recorded_iff check_65cd11a7a5ee_1 e
example : tests check_65cd11a7a5ee_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
