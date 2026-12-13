import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第十三条（节选）　新建、改建、扩建的城市排水工程，实行质量保修制度，保修期自工程验收合格之日起2年。
地方治理明确措施的记录
-/
def check_e391dbe112de_13 : Rule :=
  ⟨"新建、改建、扩建的城市排水工程，", ["实行"], "质量保修制度"⟩
theorem rule_e391dbe112de_13 (e : Evidence) (f : String → Fact) :
    ((review check_e391dbe112de_13 e).1 = .recorded ↔
      check_e391dbe112de_13.verbs ≠ [] ∧ e.scope check_e391dbe112de_13.context = .yes ∧
      e.sameSubject check_e391dbe112de_13.subject = .yes ∧
      ∀ v ∈ check_e391dbe112de_13.verbs, e.measure v check_e391dbe112de_13.subject = .yes) ∧
    review check_e391dbe112de_13 {e with outcome := f} = ((review check_e391dbe112de_13 e).1, f check_e391dbe112de_13.subject) :=
  ⟨recorded_iff check_e391dbe112de_13 e, outcome_independent check_e391dbe112de_13 e f⟩
example : tests check_e391dbe112de_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
