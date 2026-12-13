import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第十一条（节选）　自治州、县（市）人民政府鼓励、支持公民、法人和其他组织，向公众提供公共文化设施和产品，开展公共文化活动和服务。
两项措施逐项核对
-/
def check_0d34c929c5ad_11 : Rule :=
  ⟨"自治州、县（市）人民政府", ["鼓励", "支持"], "公民、法人和其他组织，向公众提供公共文化设施和产品，开展公共文化活动和服务"⟩
theorem rule_0d34c929c5ad_11 (e : Evidence) (f : String → Fact) :
    ((review check_0d34c929c5ad_11 e).1 = .recorded ↔
      check_0d34c929c5ad_11.verbs ≠ [] ∧ e.scope check_0d34c929c5ad_11.context = .yes ∧
      e.sameSubject check_0d34c929c5ad_11.subject = .yes ∧
      ∀ v ∈ check_0d34c929c5ad_11.verbs, e.measure v check_0d34c929c5ad_11.subject = .yes) ∧
    review check_0d34c929c5ad_11 {e with outcome := f} = ((review check_0d34c929c5ad_11 e).1, f check_0d34c929c5ad_11.subject) :=
  ⟨recorded_iff check_0d34c929c5ad_11 e, outcome_independent check_0d34c929c5ad_11 e f⟩
example : tests check_0d34c929c5ad_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第二十七条（节选）　鼓励、支持文化、餐饮、住宿、旅游等经营者参与黄河文化集中展示展演活动。
两项措施逐项核对
-/
def check_730c99375a64_27 : Rule :=
  ⟨"", ["鼓励", "支持"], "文化、餐饮、住宿、旅游等经营者参与黄河文化集中展示展演活动"⟩
theorem rule_730c99375a64_27 (e : Evidence) (f : String → Fact) :
    ((review check_730c99375a64_27 e).1 = .recorded ↔
      check_730c99375a64_27.verbs ≠ [] ∧ e.scope check_730c99375a64_27.context = .yes ∧
      e.sameSubject check_730c99375a64_27.subject = .yes ∧
      ∀ v ∈ check_730c99375a64_27.verbs, e.measure v check_730c99375a64_27.subject = .yes) ∧
    review check_730c99375a64_27 {e with outcome := f} = ((review check_730c99375a64_27 e).1, f check_730c99375a64_27.subject) :=
  ⟨recorded_iff check_730c99375a64_27 e, outcome_independent check_730c99375a64_27 e f⟩
example : tests check_730c99375a64_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
