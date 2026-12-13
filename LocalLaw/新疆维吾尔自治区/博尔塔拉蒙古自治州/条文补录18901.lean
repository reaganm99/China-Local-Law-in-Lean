import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第二十八条（节选）　常务委员会全体会议听取自治州人民政府、自治州监察委员会、自治州中级人民法院、自治州人民检察院的工作报告；
专门事项的工作原则与地方行动
-/
def check_f49b044c4245_28 : Rule :=
  ⟨"常务委员会全体会议", ["听取"], "自治州人民政府、自治州监察委员会、自治州中级人民法院、自治州人民检察院的工作报告"⟩
theorem rule_f49b044c4245_28 (e : Evidence) (f : String → Fact) :
    ((review check_f49b044c4245_28 e).1 = .recorded ↔
      check_f49b044c4245_28.verbs ≠ [] ∧ e.scope check_f49b044c4245_28.context = .yes ∧
      e.sameSubject check_f49b044c4245_28.subject = .yes ∧
      ∀ v ∈ check_f49b044c4245_28.verbs, e.measure v check_f49b044c4245_28.subject = .yes) ∧
    review check_f49b044c4245_28 {e with outcome := f} = ((review check_f49b044c4245_28 e).1, f check_f49b044c4245_28.subject) :=
  ⟨recorded_iff check_f49b044c4245_28 e, outcome_independent check_f49b044c4245_28 e f⟩
example : tests check_f49b044c4245_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
