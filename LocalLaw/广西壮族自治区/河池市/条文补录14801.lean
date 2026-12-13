import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第二十四条（节选）　市、县（区）人民政府统筹安排本行政区域内生活垃圾收集、运输、处置设施建设，推行生活垃圾分类投放、分类收运和分类处置，并加强宣传教育和引导。
工作措施与目标分列核对
-/
def check_95c5dd905a4d_24 : Rule :=
  ⟨"市、县（区）人民政府", ["统筹"], "安排本行政区域内生活垃圾收集、运输、处置设施建设，推行生活垃圾分类投放、分类收运和分类处置，并加强宣传教育和引导"⟩
theorem rule_95c5dd905a4d_24 (e : Evidence) (f : String → Fact) :
    ((review check_95c5dd905a4d_24 e).1 = .recorded ↔
      check_95c5dd905a4d_24.verbs ≠ [] ∧ e.scope check_95c5dd905a4d_24.context = .yes ∧
      e.sameSubject check_95c5dd905a4d_24.subject = .yes ∧
      ∀ v ∈ check_95c5dd905a4d_24.verbs, e.measure v check_95c5dd905a4d_24.subject = .yes) ∧
    review check_95c5dd905a4d_24 {e with outcome := f} = ((review check_95c5dd905a4d_24 e).1, f check_95c5dd905a4d_24.subject) :=
  ⟨recorded_iff check_95c5dd905a4d_24 e, outcome_independent check_95c5dd905a4d_24 e f⟩
example : tests check_95c5dd905a4d_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
