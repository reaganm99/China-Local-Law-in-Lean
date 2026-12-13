import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第七条（节选）　县级以上人民政府人力资源社会保障行政部门联合地方总工会、用人单位代表组织等建立健全劳动人事争议风险监测预警机制，开展劳动人事争议风险的监测研判和预警工作。
制度建立健全的事项与责任范围
-/
def check_5546a2343297_7 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门联合地方总工会、用人单位代表组织等", ["建立健全"], "劳动人事争议风险监测预警机制"⟩
theorem rule_5546a2343297_7 (e : Evidence) (f : String → Fact) :
    ((review check_5546a2343297_7 e).1 = .recorded ↔
      check_5546a2343297_7.verbs ≠ [] ∧ e.scope check_5546a2343297_7.context = .yes ∧
      e.sameSubject check_5546a2343297_7.subject = .yes ∧
      ∀ v ∈ check_5546a2343297_7.verbs, e.measure v check_5546a2343297_7.subject = .yes) ∧
    review check_5546a2343297_7 {e with outcome := f} = ((review check_5546a2343297_7 e).1, f check_5546a2343297_7.subject) :=
  ⟨recorded_iff check_5546a2343297_7 e, outcome_independent check_5546a2343297_7 e f⟩
example : tests check_5546a2343297_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
