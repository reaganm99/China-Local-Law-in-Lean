import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第二十条（节选）　鼓励和支持通过邻里互助、亲友相助、老年人互助、志愿服务等模式开展互助养老服务，倡导低龄、健康老年人为高龄、独居、空巢、留守、失能、重病、残疾、计划生育特殊家庭等老年人提供志愿服务。
两项措施逐项核对
-/
def check_43f60a68e5f4_20 : Rule :=
  ⟨"", ["鼓励", "支持"], "通过邻里互助、亲友相助、老年人互助、志愿服务等模式开展互助养老服务，倡导低龄、健康老年人为高龄、独居、空巢、留守、失能、重病、残疾、计划生育特殊家庭等老年人提供志愿服务"⟩
theorem rule_43f60a68e5f4_20 (e : Evidence) (f : String → Fact) :
    ((review check_43f60a68e5f4_20 e).1 = .recorded ↔
      check_43f60a68e5f4_20.verbs ≠ [] ∧ e.scope check_43f60a68e5f4_20.context = .yes ∧
      e.sameSubject check_43f60a68e5f4_20.subject = .yes ∧
      ∀ v ∈ check_43f60a68e5f4_20.verbs, e.measure v check_43f60a68e5f4_20.subject = .yes) ∧
    review check_43f60a68e5f4_20 {e with outcome := f} = ((review check_43f60a68e5f4_20 e).1, f check_43f60a68e5f4_20.subject) :=
  ⟨recorded_iff check_43f60a68e5f4_20 e, outcome_independent check_43f60a68e5f4_20 e f⟩
example : tests check_43f60a68e5f4_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第三十九条（节选）　支持和推动对雨水、再生水、咸水、微咸水等非常规水的收集、开发、利用，将非常规水纳入水资源统一配置。
两项措施逐项核对
-/
def check_3c866d3e024b_39 : Rule :=
  ⟨"", ["支持", "推动"], "对雨水、再生水、咸水、微咸水等非常规水的收集、开发、利用，将非常规水纳入水资源统一配置"⟩
theorem rule_3c866d3e024b_39 (e : Evidence) (f : String → Fact) :
    ((review check_3c866d3e024b_39 e).1 = .recorded ↔
      check_3c866d3e024b_39.verbs ≠ [] ∧ e.scope check_3c866d3e024b_39.context = .yes ∧
      e.sameSubject check_3c866d3e024b_39.subject = .yes ∧
      ∀ v ∈ check_3c866d3e024b_39.verbs, e.measure v check_3c866d3e024b_39.subject = .yes) ∧
    review check_3c866d3e024b_39 {e with outcome := f} = ((review check_3c866d3e024b_39 e).1, f check_3c866d3e024b_39.subject) :=
  ⟨recorded_iff check_3c866d3e024b_39 e, outcome_independent check_3c866d3e024b_39 e f⟩
example : tests check_3c866d3e024b_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第四十条（节选）　支持和推动农村集体经济组织、新型农业经营主体、农民用水合作组织和个人因地制宜建设集雨水池、坑塘、渠道等蓄水设施，拦蓄雨洪水，开发利用微咸水，增加有效水源。
两项措施逐项核对
-/
def check_3c866d3e024b_40 : Rule :=
  ⟨"", ["支持", "推动"], "农村集体经济组织、新型农业经营主体、农民用水合作组织和个人因地制宜建设集雨水池、坑塘、渠道等蓄水设施，拦蓄雨洪水，开发利用微咸水，增加有效水源"⟩
theorem rule_3c866d3e024b_40 (e : Evidence) (f : String → Fact) :
    ((review check_3c866d3e024b_40 e).1 = .recorded ↔
      check_3c866d3e024b_40.verbs ≠ [] ∧ e.scope check_3c866d3e024b_40.context = .yes ∧
      e.sameSubject check_3c866d3e024b_40.subject = .yes ∧
      ∀ v ∈ check_3c866d3e024b_40.verbs, e.measure v check_3c866d3e024b_40.subject = .yes) ∧
    review check_3c866d3e024b_40 {e with outcome := f} = ((review check_3c866d3e024b_40 e).1, f check_3c866d3e024b_40.subject) :=
  ⟨recorded_iff check_3c866d3e024b_40 e, outcome_independent check_3c866d3e024b_40 e f⟩
example : tests check_3c866d3e024b_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
