import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第一条（节选）　根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称《地方组织法》）、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合市人民代表大会的实践经验，制定本规则。
地方治理明确措施的记录
-/
def check_62d3c5eccecc_1 : Rule :=
  ⟨"根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称《地方组织法》）、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合市人民代表大会的实践经验，", ["制定"], "本规则"⟩
theorem rule_62d3c5eccecc_1 (e : Evidence) (f : String → Fact) :
    ((review check_62d3c5eccecc_1 e).1 = .recorded ↔
      check_62d3c5eccecc_1.verbs ≠ [] ∧ e.scope check_62d3c5eccecc_1.context = .yes ∧
      e.sameSubject check_62d3c5eccecc_1.subject = .yes ∧
      ∀ v ∈ check_62d3c5eccecc_1.verbs, e.measure v check_62d3c5eccecc_1.subject = .yes) ∧
    review check_62d3c5eccecc_1 {e with outcome := f} = ((review check_62d3c5eccecc_1 e).1, f check_62d3c5eccecc_1.subject) :=
  ⟨recorded_iff check_62d3c5eccecc_1 e, outcome_independent check_62d3c5eccecc_1 e f⟩
example : tests check_62d3c5eccecc_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
