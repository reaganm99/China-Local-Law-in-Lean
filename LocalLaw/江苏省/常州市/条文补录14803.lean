import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第五十一条（节选）　本市建立评估清理机制，定期或者根据需要对涉及经营主体生产经营活动的地方性法规、规章和其他规范性文件以及具体政策措施进行评估，并按照法定权限和程序及时修改或者废止。
工作措施与目标分列核对
-/
def check_1b1079f1390b_51 : Rule :=
  ⟨"本市", ["建立"], "评估清理机制，定期或者根据需要对涉及经营主体生产经营活动的地方性法规、规章和其他规范性文件以及具体政策措施进行评估，并按照法定权限和程序及时修改或者废止"⟩
theorem rule_1b1079f1390b_51 (e : Evidence) (f : String → Fact) :
    ((review check_1b1079f1390b_51 e).1 = .recorded ↔
      check_1b1079f1390b_51.verbs ≠ [] ∧ e.scope check_1b1079f1390b_51.context = .yes ∧
      e.sameSubject check_1b1079f1390b_51.subject = .yes ∧
      ∀ v ∈ check_1b1079f1390b_51.verbs, e.measure v check_1b1079f1390b_51.subject = .yes) ∧
    review check_1b1079f1390b_51 {e with outcome := f} = ((review check_1b1079f1390b_51 e).1, f check_1b1079f1390b_51.subject) :=
  ⟨recorded_iff check_1b1079f1390b_51 e, outcome_independent check_1b1079f1390b_51 e f⟩
example : tests check_1b1079f1390b_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
