import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第二十二条（节选）　鼓励和引导经营快递业务的企业加大科技投入，采用先进技术，促进自动化分拣设备、机械化装卸设备、智能末端服务设施以及快件信息化管理系统等的推广应用，支持与电子商务平台开展数据交换共享，提升配送效率。
两项措施逐项核对
-/
def check_6d93102ff9e3_22 : Rule :=
  ⟨"", ["鼓励", "引导"], "经营快递业务的企业加大科技投入，采用先进技术，促进自动化分拣设备、机械化装卸设备、智能末端服务设施以及快件信息化管理系统等的推广应用，支持与电子商务平台开展数据交换共享，提升配送效率"⟩
theorem rule_6d93102ff9e3_22 (e : Evidence) (f : String → Fact) :
    ((review check_6d93102ff9e3_22 e).1 = .recorded ↔
      check_6d93102ff9e3_22.verbs ≠ [] ∧ e.scope check_6d93102ff9e3_22.context = .yes ∧
      e.sameSubject check_6d93102ff9e3_22.subject = .yes ∧
      ∀ v ∈ check_6d93102ff9e3_22.verbs, e.measure v check_6d93102ff9e3_22.subject = .yes) ∧
    review check_6d93102ff9e3_22 {e with outcome := f} = ((review check_6d93102ff9e3_22 e).1, f check_6d93102ff9e3_22.subject) :=
  ⟨recorded_iff check_6d93102ff9e3_22 e, outcome_independent check_6d93102ff9e3_22 e f⟩
example : tests check_6d93102ff9e3_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第九条（节选）　鼓励和支持各类投资主体举办老年教育机构，鼓励社会组织和个人捐资助学。
两项措施逐项核对
-/
def check_b254fc823888_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "各类投资主体举办老年教育机构，鼓励社会组织和个人捐资助学"⟩
theorem rule_b254fc823888_9 (e : Evidence) (f : String → Fact) :
    ((review check_b254fc823888_9 e).1 = .recorded ↔
      check_b254fc823888_9.verbs ≠ [] ∧ e.scope check_b254fc823888_9.context = .yes ∧
      e.sameSubject check_b254fc823888_9.subject = .yes ∧
      ∀ v ∈ check_b254fc823888_9.verbs, e.measure v check_b254fc823888_9.subject = .yes) ∧
    review check_b254fc823888_9 {e with outcome := f} = ((review check_b254fc823888_9 e).1, f check_b254fc823888_9.subject) :=
  ⟨recorded_iff check_b254fc823888_9 e, outcome_independent check_b254fc823888_9 e f⟩
example : tests check_b254fc823888_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第五条（节选）　倡导优质优价、品质消费，鼓励优先购买优质产品和服务。
工作措施与目标分列核对
-/
def check_aa4c9ac8c224_5 : Rule :=
  ⟨"", ["倡导"], "优质优价、品质消费，鼓励优先购买优质产品和服务"⟩
theorem rule_aa4c9ac8c224_5 (e : Evidence) (f : String → Fact) :
    ((review check_aa4c9ac8c224_5 e).1 = .recorded ↔
      check_aa4c9ac8c224_5.verbs ≠ [] ∧ e.scope check_aa4c9ac8c224_5.context = .yes ∧
      e.sameSubject check_aa4c9ac8c224_5.subject = .yes ∧
      ∀ v ∈ check_aa4c9ac8c224_5.verbs, e.measure v check_aa4c9ac8c224_5.subject = .yes) ∧
    review check_aa4c9ac8c224_5 {e with outcome := f} = ((review check_aa4c9ac8c224_5 e).1, f check_aa4c9ac8c224_5.subject) :=
  ⟨recorded_iff check_aa4c9ac8c224_5 e, outcome_independent check_aa4c9ac8c224_5 e f⟩
example : tests check_aa4c9ac8c224_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第八条（节选）　本市推动苏皖鲁豫省际交界地区青年发展促进工作的协同，支持信息共享、政策协调、制度衔接和服务贯通，加强青年发展促进工作跨区域交流合作。
工作措施与目标分列核对
-/
def check_2dc5c7b23265_8 : Rule :=
  ⟨"本市", ["推动"], "苏皖鲁豫省际交界地区青年发展促进工作的协同，支持信息共享、政策协调、制度衔接和服务贯通，加强青年发展促进工作跨区域交流合作"⟩
theorem rule_2dc5c7b23265_8 (e : Evidence) (f : String → Fact) :
    ((review check_2dc5c7b23265_8 e).1 = .recorded ↔
      check_2dc5c7b23265_8.verbs ≠ [] ∧ e.scope check_2dc5c7b23265_8.context = .yes ∧
      e.sameSubject check_2dc5c7b23265_8.subject = .yes ∧
      ∀ v ∈ check_2dc5c7b23265_8.verbs, e.measure v check_2dc5c7b23265_8.subject = .yes) ∧
    review check_2dc5c7b23265_8 {e with outcome := f} = ((review check_2dc5c7b23265_8 e).1, f check_2dc5c7b23265_8.subject) :=
  ⟨recorded_iff check_2dc5c7b23265_8 e, outcome_independent check_2dc5c7b23265_8 e f⟩
example : tests check_2dc5c7b23265_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
