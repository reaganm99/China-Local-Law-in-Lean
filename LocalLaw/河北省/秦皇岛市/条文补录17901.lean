import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第二十七条（节选）　本市按照精品化、国际化方向，完善旅游集散中心、游客服务中心、旅游厕所等旅游基础服务设施。
制度和政策行动的记录与成效分核
-/
def check_c2c9a1e27bee_27 : Rule :=
  ⟨"本市按照精品化、国际化方向，", ["完善"], "旅游集散中心、游客服务中心、旅游厕所等旅游基础服务设施"⟩
theorem rule_c2c9a1e27bee_27 (e : Evidence) (f : String → Fact) :
    ((review check_c2c9a1e27bee_27 e).1 = .recorded ↔
      check_c2c9a1e27bee_27.verbs ≠ [] ∧ e.scope check_c2c9a1e27bee_27.context = .yes ∧
      e.sameSubject check_c2c9a1e27bee_27.subject = .yes ∧
      ∀ v ∈ check_c2c9a1e27bee_27.verbs, e.measure v check_c2c9a1e27bee_27.subject = .yes) ∧
    review check_c2c9a1e27bee_27 {e with outcome := f} = ((review check_c2c9a1e27bee_27 e).1, f check_c2c9a1e27bee_27.subject) :=
  ⟨recorded_iff check_c2c9a1e27bee_27 e, outcome_independent check_c2c9a1e27bee_27 e f⟩
example : tests check_c2c9a1e27bee_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
