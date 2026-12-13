import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第十九条（节选）　鼓励和支持国家机关、企业事业单位、社会组织和个人以提供资金、技术、劳动力、媒介资源等形式对文明行为促进活动提供支持。
两项措施逐项核对
-/
def check_abfb1bdaf2ed_19 : Rule :=
  ⟨"", ["鼓励", "支持"], "国家机关、企业事业单位、社会组织和个人以提供资金、技术、劳动力、媒介资源等形式对文明行为促进活动提供支持"⟩
theorem rule_abfb1bdaf2ed_19 (e : Evidence) (f : String → Fact) :
    ((review check_abfb1bdaf2ed_19 e).1 = .recorded ↔
      check_abfb1bdaf2ed_19.verbs ≠ [] ∧ e.scope check_abfb1bdaf2ed_19.context = .yes ∧
      e.sameSubject check_abfb1bdaf2ed_19.subject = .yes ∧
      ∀ v ∈ check_abfb1bdaf2ed_19.verbs, e.measure v check_abfb1bdaf2ed_19.subject = .yes) ∧
    review check_abfb1bdaf2ed_19 {e with outcome := f} = ((review check_abfb1bdaf2ed_19 e).1, f check_abfb1bdaf2ed_19.subject) :=
  ⟨recorded_iff check_abfb1bdaf2ed_19 e, outcome_independent check_abfb1bdaf2ed_19 e f⟩
example : tests check_abfb1bdaf2ed_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第十条（节选）　支持城乡配送公共服务平台建设，规范居民小区快递投放点设置，支持物流企业合理布局区、乡镇（街道）、村（社区）三级配送节点，完善城乡双向畅通的物流配送网络。
工作措施与目标分列核对
-/
def check_f56d63836b01_10 : Rule :=
  ⟨"", ["支持"], "城乡配送公共服务平台建设，规范居民小区快递投放点设置，支持物流企业合理布局区、乡镇（街道）、村（社区）三级配送节点，完善城乡双向畅通的物流配送网络"⟩
theorem rule_f56d63836b01_10 (e : Evidence) (f : String → Fact) :
    ((review check_f56d63836b01_10 e).1 = .recorded ↔
      check_f56d63836b01_10.verbs ≠ [] ∧ e.scope check_f56d63836b01_10.context = .yes ∧
      e.sameSubject check_f56d63836b01_10.subject = .yes ∧
      ∀ v ∈ check_f56d63836b01_10.verbs, e.measure v check_f56d63836b01_10.subject = .yes) ∧
    review check_f56d63836b01_10 {e with outcome := f} = ((review check_f56d63836b01_10 e).1, f check_f56d63836b01_10.subject) :=
  ⟨recorded_iff check_f56d63836b01_10 e, outcome_independent check_f56d63836b01_10 e f⟩
example : tests check_f56d63836b01_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第十九条（节选）　支持跨境电商、国际快递等国际物流发展，鼓励物流企业开拓国际市场，加强国际交流合作。
工作措施与目标分列核对
-/
def check_f56d63836b01_19 : Rule :=
  ⟨"", ["支持"], "跨境电商、国际快递等国际物流发展，鼓励物流企业开拓国际市场，加强国际交流合作"⟩
theorem rule_f56d63836b01_19 (e : Evidence) (f : String → Fact) :
    ((review check_f56d63836b01_19 e).1 = .recorded ↔
      check_f56d63836b01_19.verbs ≠ [] ∧ e.scope check_f56d63836b01_19.context = .yes ∧
      e.sameSubject check_f56d63836b01_19.subject = .yes ∧
      ∀ v ∈ check_f56d63836b01_19.verbs, e.measure v check_f56d63836b01_19.subject = .yes) ∧
    review check_f56d63836b01_19 {e with outcome := f} = ((review check_f56d63836b01_19 e).1, f check_f56d63836b01_19.subject) :=
  ⟨recorded_iff check_f56d63836b01_19 e, outcome_independent check_f56d63836b01_19 e f⟩
example : tests check_f56d63836b01_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
