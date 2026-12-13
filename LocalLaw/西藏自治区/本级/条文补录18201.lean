import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）和有关法律、法规的规定，结合自治区实际，制定本细则。
地方制定条款中的本地实际
-/
def check_758e72528b0c_1 : Rule :=
  ⟨"根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）和有关法律、法规的规定，", .circumstance, "结合自治区实际", "制定本细则"⟩
theorem rule_758e72528b0c_1 (e : Evidence) :
    review check_758e72528b0c_1 e = .recorded ↔ e.scope check_758e72528b0c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_758e72528b0c_1 e = .yes ∧ e.record check_758e72528b0c_1.action = .yes ∧
      e.follows check_758e72528b0c_1.basis check_758e72528b0c_1.action = .yes :=
  recorded_iff check_758e72528b0c_1 e
example : tests check_758e72528b0c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第一条（节选）　根据《中华人民共和国生态环境法典》、《中华人民共和国水法》（以下简称《水法》），结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_2a384ddce6c1_1 : Rule :=
  ⟨"根据《中华人民共和国生态环境法典》、《中华人民共和国水法》（以下简称《水法》），", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_2a384ddce6c1_1 (e : Evidence) :
    review check_2a384ddce6c1_1 e = .recorded ↔ e.scope check_2a384ddce6c1_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2a384ddce6c1_1 e = .yes ∧ e.record check_2a384ddce6c1_1.action = .yes ∧
      e.follows check_2a384ddce6c1_1.basis check_2a384ddce6c1_1.action = .yes :=
  recorded_iff check_2a384ddce6c1_1 e
example : tests check_2a384ddce6c1_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第一条（节选）　根据《中华人民共和国老年人权益保障法》和有关法律法规，结合西藏实际，制定本办法。
地方制定条款中的本地实际
-/
def check_d526e8aaf9ea_1 : Rule :=
  ⟨"根据《中华人民共和国老年人权益保障法》和有关法律法规，", .circumstance, "结合西藏实际", "制定本办法"⟩
theorem rule_d526e8aaf9ea_1 (e : Evidence) :
    review check_d526e8aaf9ea_1 e = .recorded ↔ e.scope check_d526e8aaf9ea_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d526e8aaf9ea_1 e = .yes ∧ e.record check_d526e8aaf9ea_1.action = .yes ∧
      e.follows check_d526e8aaf9ea_1.basis check_d526e8aaf9ea_1.action = .yes :=
  recorded_iff check_d526e8aaf9ea_1 e
example : tests check_d526e8aaf9ea_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第一条（节选）　根据《中华人民共和国生态环境法典》、《中华人民共和国草原法》及相关法律、法规，结合自治区实际，制定本办法。
地方制定条款中的本地实际
-/
def check_8d22e6f31869_1 : Rule :=
  ⟨"根据《中华人民共和国生态环境法典》、《中华人民共和国草原法》及相关法律、法规，", .circumstance, "结合自治区实际", "制定本办法"⟩
theorem rule_8d22e6f31869_1 (e : Evidence) :
    review check_8d22e6f31869_1 e = .recorded ↔ e.scope check_8d22e6f31869_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8d22e6f31869_1 e = .yes ∧ e.record check_8d22e6f31869_1.action = .yes ∧
      e.follows check_8d22e6f31869_1.basis check_8d22e6f31869_1.action = .yes :=
  recorded_iff check_8d22e6f31869_1 e
example : tests check_8d22e6f31869_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第一条（节选）　根据《中华人民共和国野生动物保护法》，结合我区实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_87584af74f84_1 : Rule :=
  ⟨"根据《中华人民共和国野生动物保护法》，", .circumstance, "结合我区实际情况", "制定本办法"⟩
theorem rule_87584af74f84_1 (e : Evidence) :
    review check_87584af74f84_1 e = .recorded ↔ e.scope check_87584af74f84_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_87584af74f84_1 e = .yes ∧ e.record check_87584af74f84_1.action = .yes ∧
      e.follows check_87584af74f84_1.basis check_87584af74f84_1.action = .yes :=
  recorded_iff check_87584af74f84_1 e
example : tests check_87584af74f84_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第一条（节选）　根据《中华人民共和国气象法》及有关法律、法规，结合西藏实际，制定本条例。
地方制定条款中的本地实际
-/
def check_dab0a617fa17_1 : Rule :=
  ⟨"根据《中华人民共和国气象法》及有关法律、法规，", .circumstance, "结合西藏实际", "制定本条例"⟩
theorem rule_dab0a617fa17_1 (e : Evidence) :
    review check_dab0a617fa17_1 e = .recorded ↔ e.scope check_dab0a617fa17_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dab0a617fa17_1 e = .yes ∧ e.record check_dab0a617fa17_1.action = .yes ∧
      e.follows check_dab0a617fa17_1.basis check_dab0a617fa17_1.action = .yes :=
  recorded_iff check_dab0a617fa17_1 e
example : tests check_dab0a617fa17_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
