import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门、新闻媒体应当加强海绵城市建设宣传和相关知识普及，推广海绵城市建设创新举措和经验。
工作措施与目标分列核对
-/
def check_1dc2b558c1ff_7 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门、新闻媒体应当", ["加强"], "海绵城市建设宣传和相关知识普及，推广海绵城市建设创新举措和经验"⟩
theorem rule_1dc2b558c1ff_7 (e : Evidence) (f : String → Fact) :
    ((review check_1dc2b558c1ff_7 e).1 = .recorded ↔
      check_1dc2b558c1ff_7.verbs ≠ [] ∧ e.scope check_1dc2b558c1ff_7.context = .yes ∧
      e.sameSubject check_1dc2b558c1ff_7.subject = .yes ∧
      ∀ v ∈ check_1dc2b558c1ff_7.verbs, e.measure v check_1dc2b558c1ff_7.subject = .yes) ∧
    review check_1dc2b558c1ff_7 {e with outcome := f} = ((review check_1dc2b558c1ff_7 e).1, f check_1dc2b558c1ff_7.subject) :=
  ⟨recorded_iff check_1dc2b558c1ff_7 e, outcome_independent check_1dc2b558c1ff_7 e f⟩
example : tests check_1dc2b558c1ff_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
