import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第八条（节选）　各级人民政府鼓励、支持市容和环境卫生技术的研究和推广，推进市容和环境卫生服务市场化和社会化，引导社会资本参与市容和环境卫生设施的建设和经营。
两项措施逐项核对
-/
def check_51a243f639ad_8 : Rule :=
  ⟨"各级人民政府", ["鼓励", "支持"], "市容和环境卫生技术的研究和推广，推进市容和环境卫生服务市场化和社会化，引导社会资本参与市容和环境卫生设施的建设和经营"⟩
theorem rule_51a243f639ad_8 (e : Evidence) (f : String → Fact) :
    ((review check_51a243f639ad_8 e).1 = .recorded ↔
      check_51a243f639ad_8.verbs ≠ [] ∧ e.scope check_51a243f639ad_8.context = .yes ∧
      e.sameSubject check_51a243f639ad_8.subject = .yes ∧
      ∀ v ∈ check_51a243f639ad_8.verbs, e.measure v check_51a243f639ad_8.subject = .yes) ∧
    review check_51a243f639ad_8 {e with outcome := f} = ((review check_51a243f639ad_8 e).1, f check_51a243f639ad_8.subject) :=
  ⟨recorded_iff check_51a243f639ad_8 e, outcome_independent check_51a243f639ad_8 e f⟩
example : tests check_51a243f639ad_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
