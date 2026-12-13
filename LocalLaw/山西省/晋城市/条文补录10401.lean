import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第二十八条（节选）　鼓励和支持社会资本投资旅游住宿业，引导创建会议型酒店、度假型酒店、主题文化型酒店和生态型酒店等，完善旅游接待功能，满足市场多样化需求。
两项措施逐项核对
-/
def check_97b272618250_28 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会资本投资旅游住宿业，引导创建会议型酒店、度假型酒店、主题文化型酒店和生态型酒店等，完善旅游接待功能，满足市场多样化需求"⟩
theorem rule_97b272618250_28 (e : Evidence) (f : String → Fact) :
    ((review check_97b272618250_28 e).1 = .recorded ↔
      check_97b272618250_28.verbs ≠ [] ∧ e.scope check_97b272618250_28.context = .yes ∧
      e.sameSubject check_97b272618250_28.subject = .yes ∧
      ∀ v ∈ check_97b272618250_28.verbs, e.measure v check_97b272618250_28.subject = .yes) ∧
    review check_97b272618250_28 {e with outcome := f} = ((review check_97b272618250_28 e).1, f check_97b272618250_28.subject) :=
  ⟨recorded_iff check_97b272618250_28 e, outcome_independent check_97b272618250_28 e f⟩
example : tests check_97b272618250_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第六条（节选）　居民委员会、村民委员会发挥基层群众性自治组织的功能和优势，做好养老服务保障工作。
工作措施与目标分列核对
-/
def check_63739f6a5d7f_6 : Rule :=
  ⟨"居民委员会、村民委员会", ["发挥"], "基层群众性自治组织的功能和优势，做好养老服务保障工作"⟩
theorem rule_63739f6a5d7f_6 (e : Evidence) (f : String → Fact) :
    ((review check_63739f6a5d7f_6 e).1 = .recorded ↔
      check_63739f6a5d7f_6.verbs ≠ [] ∧ e.scope check_63739f6a5d7f_6.context = .yes ∧
      e.sameSubject check_63739f6a5d7f_6.subject = .yes ∧
      ∀ v ∈ check_63739f6a5d7f_6.verbs, e.measure v check_63739f6a5d7f_6.subject = .yes) ∧
    review check_63739f6a5d7f_6 {e with outcome := f} = ((review check_63739f6a5d7f_6 e).1, f check_63739f6a5d7f_6.subject) :=
  ⟨recorded_iff check_63739f6a5d7f_6 e, outcome_independent check_63739f6a5d7f_6 e f⟩
example : tests check_63739f6a5d7f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第九条（节选）　鼓励、扶持相关企业研发、生产先进适用的海绵城市新技术、新产品参与海绵城市建设。
两项措施逐项核对
-/
def check_018d9e7c0ba6_9 : Rule :=
  ⟨"", ["鼓励", "扶持"], "相关企业研发、生产先进适用的海绵城市新技术、新产品参与海绵城市建设"⟩
theorem rule_018d9e7c0ba6_9 (e : Evidence) (f : String → Fact) :
    ((review check_018d9e7c0ba6_9 e).1 = .recorded ↔
      check_018d9e7c0ba6_9.verbs ≠ [] ∧ e.scope check_018d9e7c0ba6_9.context = .yes ∧
      e.sameSubject check_018d9e7c0ba6_9.subject = .yes ∧
      ∀ v ∈ check_018d9e7c0ba6_9.verbs, e.measure v check_018d9e7c0ba6_9.subject = .yes) ∧
    review check_018d9e7c0ba6_9 {e with outcome := f} = ((review check_018d9e7c0ba6_9 e).1, f check_018d9e7c0ba6_9.subject) :=
  ⟨recorded_iff check_018d9e7c0ba6_9 e, outcome_independent check_018d9e7c0ba6_9 e f⟩
example : tests check_018d9e7c0ba6_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第二十九条（节选）　本市实行生活垃圾分类管理责任人制度。
工作措施与目标分列核对
-/
def check_f9da8cd4ec11_29 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类管理责任人制度"⟩
theorem rule_f9da8cd4ec11_29 (e : Evidence) (f : String → Fact) :
    ((review check_f9da8cd4ec11_29 e).1 = .recorded ↔
      check_f9da8cd4ec11_29.verbs ≠ [] ∧ e.scope check_f9da8cd4ec11_29.context = .yes ∧
      e.sameSubject check_f9da8cd4ec11_29.subject = .yes ∧
      ∀ v ∈ check_f9da8cd4ec11_29.verbs, e.measure v check_f9da8cd4ec11_29.subject = .yes) ∧
    review check_f9da8cd4ec11_29 {e with outcome := f} = ((review check_f9da8cd4ec11_29 e).1, f check_f9da8cd4ec11_29.subject) :=
  ⟨recorded_iff check_f9da8cd4ec11_29 e, outcome_independent check_f9da8cd4ec11_29 e f⟩
example : tests check_f9da8cd4ec11_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
