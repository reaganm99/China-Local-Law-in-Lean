import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第三十一条（节选）　公告明确周边停车设施设置，机动车的行驶路线，合理设置旅游车辆上、下客站点，即停即走，引导旅游车辆集中停放。
制度和政策行动的记录与成效分核
-/
def check_ccf69c6c2aaf_31 : Rule :=
  ⟨"公告明确周边停车设施设置，机动车的行驶路线，合理设置旅游车辆上、下客站点，即停即走，", ["引导"], "旅游车辆集中停放"⟩
theorem rule_ccf69c6c2aaf_31 (e : Evidence) (f : String → Fact) :
    ((review check_ccf69c6c2aaf_31 e).1 = .recorded ↔
      check_ccf69c6c2aaf_31.verbs ≠ [] ∧ e.scope check_ccf69c6c2aaf_31.context = .yes ∧
      e.sameSubject check_ccf69c6c2aaf_31.subject = .yes ∧
      ∀ v ∈ check_ccf69c6c2aaf_31.verbs, e.measure v check_ccf69c6c2aaf_31.subject = .yes) ∧
    review check_ccf69c6c2aaf_31 {e with outcome := f} = ((review check_ccf69c6c2aaf_31 e).1, f check_ccf69c6c2aaf_31.subject) :=
  ⟨recorded_iff check_ccf69c6c2aaf_31 e, outcome_independent check_ccf69c6c2aaf_31 e f⟩
example : tests check_ccf69c6c2aaf_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
