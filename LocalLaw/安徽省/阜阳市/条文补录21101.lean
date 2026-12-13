import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第七条（节选）　设立阜阳企业家日，共同营造尊重企业家的社会氛围。
地方治理明确措施的记录
-/
def check_3c6a2eefc720_7 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["设立"], "阜阳企业家日"⟩
theorem rule_3c6a2eefc720_7 (e : Evidence) (f : String → Fact) :
    ((review check_3c6a2eefc720_7 e).1 = .recorded ↔
      check_3c6a2eefc720_7.verbs ≠ [] ∧ e.scope check_3c6a2eefc720_7.context = .yes ∧
      e.sameSubject check_3c6a2eefc720_7.subject = .yes ∧
      ∀ v ∈ check_3c6a2eefc720_7.verbs, e.measure v check_3c6a2eefc720_7.subject = .yes) ∧
    review check_3c6a2eefc720_7 {e with outcome := f} = ((review check_3c6a2eefc720_7 e).1, f check_3c6a2eefc720_7.subject) :=
  ⟨recorded_iff check_3c6a2eefc720_7 e, outcome_independent check_3c6a2eefc720_7 e f⟩
example : tests check_3c6a2eefc720_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
