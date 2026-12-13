import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第三十七条（节选）　鼓励开展现钞跨境调运，优化现钞押运出入合作中心通关程序。
工作措施与目标分列核对
-/
def check_c8ed213a6287_37 : Rule :=
  ⟨"", ["鼓励"], "开展现钞跨境调运，优化现钞押运出入合作中心通关程序"⟩
theorem rule_c8ed213a6287_37 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_37 e).1 = .recorded ↔
      check_c8ed213a6287_37.verbs ≠ [] ∧ e.scope check_c8ed213a6287_37.context = .yes ∧
      e.sameSubject check_c8ed213a6287_37.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_37.verbs, e.measure v check_c8ed213a6287_37.subject = .yes) ∧
    review check_c8ed213a6287_37 {e with outcome := f} = ((review check_c8ed213a6287_37 e).1, f check_c8ed213a6287_37.subject) :=
  ⟨recorded_iff check_c8ed213a6287_37 e, outcome_independent check_c8ed213a6287_37 e f⟩
example : tests check_c8ed213a6287_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第三十八条（节选）　鼓励银行业金融机构、非银行支付机构和具有法定资质的清算机构加大合作力度，研发服务跨境电子商务等贸易新业态以及边民互市贸易的跨境支付产品，为市场交易主体提供安全、高效、低成本的跨境支付服务。
工作措施与目标分列核对
-/
def check_c8ed213a6287_38 : Rule :=
  ⟨"", ["鼓励"], "银行业金融机构、非银行支付机构和具有法定资质的清算机构加大合作力度，研发服务跨境电子商务等贸易新业态以及边民互市贸易的跨境支付产品，为市场交易主体提供安全、高效、低成本的跨境支付服务"⟩
theorem rule_c8ed213a6287_38 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_38 e).1 = .recorded ↔
      check_c8ed213a6287_38.verbs ≠ [] ∧ e.scope check_c8ed213a6287_38.context = .yes ∧
      e.sameSubject check_c8ed213a6287_38.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_38.verbs, e.measure v check_c8ed213a6287_38.subject = .yes) ∧
    review check_c8ed213a6287_38 {e with outcome := f} = ((review check_c8ed213a6287_38 e).1, f check_c8ed213a6287_38.subject) :=
  ⟨recorded_iff check_c8ed213a6287_38 e, outcome_independent check_c8ed213a6287_38 e f⟩
example : tests check_c8ed213a6287_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第三十二条（节选）　鼓励企业、高等院校、科研机构以及其他组织和个人，兴办创业园、创业中心等各种形式的企业孵化器，并对其建设和经营给予扶持，推动高新技术成果转化和产业发展。
工作措施与目标分列核对
-/
def check_8f1bbb8eef54_32 : Rule :=
  ⟨"", ["鼓励"], "企业、高等院校、科研机构以及其他组织和个人，兴办创业园、创业中心等各种形式的企业孵化器，并对其建设和经营给予扶持，推动高新技术成果转化和产业发展"⟩
theorem rule_8f1bbb8eef54_32 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_32 e).1 = .recorded ↔
      check_8f1bbb8eef54_32.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_32.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_32.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_32.verbs, e.measure v check_8f1bbb8eef54_32.subject = .yes) ∧
    review check_8f1bbb8eef54_32 {e with outcome := f} = ((review check_8f1bbb8eef54_32 e).1, f check_8f1bbb8eef54_32.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_32 e, outcome_independent check_8f1bbb8eef54_32 e f⟩
example : tests check_8f1bbb8eef54_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第三十二条（节选）　支持开展自治区名中医评选活动。
工作措施与目标分列核对
-/
def check_731d4972a73f_32 : Rule :=
  ⟨"", ["支持"], "开展自治区名中医评选活动"⟩
theorem rule_731d4972a73f_32 (e : Evidence) (f : String → Fact) :
    ((review check_731d4972a73f_32 e).1 = .recorded ↔
      check_731d4972a73f_32.verbs ≠ [] ∧ e.scope check_731d4972a73f_32.context = .yes ∧
      e.sameSubject check_731d4972a73f_32.subject = .yes ∧
      ∀ v ∈ check_731d4972a73f_32.verbs, e.measure v check_731d4972a73f_32.subject = .yes) ∧
    review check_731d4972a73f_32 {e with outcome := f} = ((review check_731d4972a73f_32 e).1, f check_731d4972a73f_32.subject) :=
  ⟨recorded_iff check_731d4972a73f_32 e, outcome_independent check_731d4972a73f_32 e f⟩
example : tests check_731d4972a73f_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
