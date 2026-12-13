import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第三十八条（节选）　鼓励和扶持民间组织等社会力量对扬州古城优秀传统文化、艺术、民俗等挖掘、收集、整理和研究。
两项措施逐项核对
-/
def check_234192e19514_38 : Rule :=
  ⟨"", ["鼓励", "扶持"], "民间组织等社会力量对扬州古城优秀传统文化、艺术、民俗等挖掘、收集、整理和研究"⟩
theorem rule_234192e19514_38 (e : Evidence) (f : String → Fact) :
    ((review check_234192e19514_38 e).1 = .recorded ↔
      check_234192e19514_38.verbs ≠ [] ∧ e.scope check_234192e19514_38.context = .yes ∧
      e.sameSubject check_234192e19514_38.subject = .yes ∧
      ∀ v ∈ check_234192e19514_38.verbs, e.measure v check_234192e19514_38.subject = .yes) ∧
    review check_234192e19514_38 {e with outcome := f} = ((review check_234192e19514_38 e).1, f check_234192e19514_38.subject) :=
  ⟨recorded_iff check_234192e19514_38 e, outcome_independent check_234192e19514_38 e f⟩
example : tests check_234192e19514_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第十二条（节选）　支持开展高水平产业科创开放合作，深度参与长三角一体化发展，鼓励与综合性国家科学中心和科技创新中心开展产业科创合作交流，促进产业科创资源加速集聚。
工作措施与目标分列核对
-/
def check_a3dfeb309317_12 : Rule :=
  ⟨"", ["支持"], "开展高水平产业科创开放合作，深度参与长三角一体化发展，鼓励与综合性国家科学中心和科技创新中心开展产业科创合作交流，促进产业科创资源加速集聚"⟩
theorem rule_a3dfeb309317_12 (e : Evidence) (f : String → Fact) :
    ((review check_a3dfeb309317_12 e).1 = .recorded ↔
      check_a3dfeb309317_12.verbs ≠ [] ∧ e.scope check_a3dfeb309317_12.context = .yes ∧
      e.sameSubject check_a3dfeb309317_12.subject = .yes ∧
      ∀ v ∈ check_a3dfeb309317_12.verbs, e.measure v check_a3dfeb309317_12.subject = .yes) ∧
    review check_a3dfeb309317_12 {e with outcome := f} = ((review check_a3dfeb309317_12 e).1, f check_a3dfeb309317_12.subject) :=
  ⟨recorded_iff check_a3dfeb309317_12 e, outcome_independent check_a3dfeb309317_12 e f⟩
example : tests check_a3dfeb309317_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第二十条（节选）　鼓励企业、科研机构、高等学校和其他组织探索充分体现知识、技术等创新要素价值的收益分配机制，合理确定产业科创人才薪酬，采取股权、期权、分红等方式予以激励。
工作措施与目标分列核对
-/
def check_a3dfeb309317_20 : Rule :=
  ⟨"", ["鼓励"], "企业、科研机构、高等学校和其他组织探索充分体现知识、技术等创新要素价值的收益分配机制，合理确定产业科创人才薪酬，采取股权、期权、分红等方式予以激励"⟩
theorem rule_a3dfeb309317_20 (e : Evidence) (f : String → Fact) :
    ((review check_a3dfeb309317_20 e).1 = .recorded ↔
      check_a3dfeb309317_20.verbs ≠ [] ∧ e.scope check_a3dfeb309317_20.context = .yes ∧
      e.sameSubject check_a3dfeb309317_20.subject = .yes ∧
      ∀ v ∈ check_a3dfeb309317_20.verbs, e.measure v check_a3dfeb309317_20.subject = .yes) ∧
    review check_a3dfeb309317_20 {e with outcome := f} = ((review check_a3dfeb309317_20 e).1, f check_a3dfeb309317_20.subject) :=
  ⟨recorded_iff check_a3dfeb309317_20 e, outcome_independent check_a3dfeb309317_20 e f⟩
example : tests check_a3dfeb309317_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第五十九条（节选）　市物业管理主管部门统筹指导全市住宅物业管理的培训工作，定期对县（市、区）物业管理主管部门、街道办事处（乡镇人民政府）开展业务培训。
工作措施与目标分列核对
-/
def check_e2d6534afc19_59 : Rule :=
  ⟨"市物业管理主管部门", ["统筹"], "指导全市住宅物业管理的培训工作，定期对县（市、区）物业管理主管部门、街道办事处（乡镇人民政府）开展业务培训"⟩
theorem rule_e2d6534afc19_59 (e : Evidence) (f : String → Fact) :
    ((review check_e2d6534afc19_59 e).1 = .recorded ↔
      check_e2d6534afc19_59.verbs ≠ [] ∧ e.scope check_e2d6534afc19_59.context = .yes ∧
      e.sameSubject check_e2d6534afc19_59.subject = .yes ∧
      ∀ v ∈ check_e2d6534afc19_59.verbs, e.measure v check_e2d6534afc19_59.subject = .yes) ∧
    review check_e2d6534afc19_59 {e with outcome := f} = ((review check_e2d6534afc19_59 e).1, f check_e2d6534afc19_59.subject) :=
  ⟨recorded_iff check_e2d6534afc19_59 e, outcome_independent check_e2d6534afc19_59 e f⟩
example : tests check_e2d6534afc19_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第二十二条（节选）　鼓励开展儿童友好城市建设国际交流合作，支持世界运河历史文化城市合作组织、扬州市人民对外友好协会、扬州公共外交协会等加强世界儿童友好城市合作交流。
工作措施与目标分列核对
-/
def check_f52c6c48e12c_22 : Rule :=
  ⟨"", ["鼓励"], "开展儿童友好城市建设国际交流合作，支持世界运河历史文化城市合作组织、扬州市人民对外友好协会、扬州公共外交协会等加强世界儿童友好城市合作交流"⟩
theorem rule_f52c6c48e12c_22 (e : Evidence) (f : String → Fact) :
    ((review check_f52c6c48e12c_22 e).1 = .recorded ↔
      check_f52c6c48e12c_22.verbs ≠ [] ∧ e.scope check_f52c6c48e12c_22.context = .yes ∧
      e.sameSubject check_f52c6c48e12c_22.subject = .yes ∧
      ∀ v ∈ check_f52c6c48e12c_22.verbs, e.measure v check_f52c6c48e12c_22.subject = .yes) ∧
    review check_f52c6c48e12c_22 {e with outcome := f} = ((review check_f52c6c48e12c_22 e).1, f check_f52c6c48e12c_22.subject) :=
  ⟨recorded_iff check_f52c6c48e12c_22 e, outcome_independent check_f52c6c48e12c_22 e f⟩
example : tests check_f52c6c48e12c_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第十条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_3416fc61315e_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_3416fc61315e_10 (e : Evidence) (f : String → Fact) :
    ((review check_3416fc61315e_10 e).1 = .recorded ↔
      check_3416fc61315e_10.verbs ≠ [] ∧ e.scope check_3416fc61315e_10.context = .yes ∧
      e.sameSubject check_3416fc61315e_10.subject = .yes ∧
      ∀ v ∈ check_3416fc61315e_10.verbs, e.measure v check_3416fc61315e_10.subject = .yes) ∧
    review check_3416fc61315e_10 {e with outcome := f} = ((review check_3416fc61315e_10 e).1, f check_3416fc61315e_10.subject) :=
  ⟨recorded_iff check_3416fc61315e_10 e, outcome_independent check_3416fc61315e_10 e f⟩
example : tests check_3416fc61315e_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第八条（节选）　鼓励和推广应用智能化、信息化等先进技术建设和管理停车场，促进智慧交通城市建设。
两项措施逐项核对
-/
def check_0512061ac914_8 : Rule :=
  ⟨"", ["鼓励", "推广"], "应用智能化、信息化等先进技术建设和管理停车场，促进智慧交通城市建设"⟩
theorem rule_0512061ac914_8 (e : Evidence) (f : String → Fact) :
    ((review check_0512061ac914_8 e).1 = .recorded ↔
      check_0512061ac914_8.verbs ≠ [] ∧ e.scope check_0512061ac914_8.context = .yes ∧
      e.sameSubject check_0512061ac914_8.subject = .yes ∧
      ∀ v ∈ check_0512061ac914_8.verbs, e.measure v check_0512061ac914_8.subject = .yes) ∧
    review check_0512061ac914_8 {e with outcome := f} = ((review check_0512061ac914_8 e).1, f check_0512061ac914_8.subject) :=
  ⟨recorded_iff check_0512061ac914_8 e, outcome_independent check_0512061ac914_8 e f⟩
example : tests check_0512061ac914_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第三十八条（节选）　旅游主管部门应当落实旅游惠民有关政策，设立多景区（点）通用旅游年卡，鼓励各景区（点）加入旅游年卡系统。
工作措施与目标分列核对
-/
def check_b96a6069c042_38 : Rule :=
  ⟨"旅游主管部门应当", ["落实"], "旅游惠民有关政策，设立多景区（点）通用旅游年卡，鼓励各景区（点）加入旅游年卡系统"⟩
theorem rule_b96a6069c042_38 (e : Evidence) (f : String → Fact) :
    ((review check_b96a6069c042_38 e).1 = .recorded ↔
      check_b96a6069c042_38.verbs ≠ [] ∧ e.scope check_b96a6069c042_38.context = .yes ∧
      e.sameSubject check_b96a6069c042_38.subject = .yes ∧
      ∀ v ∈ check_b96a6069c042_38.verbs, e.measure v check_b96a6069c042_38.subject = .yes) ∧
    review check_b96a6069c042_38 {e with outcome := f} = ((review check_b96a6069c042_38 e).1, f check_b96a6069c042_38.subject) :=
  ⟨recorded_iff check_b96a6069c042_38 e, outcome_independent check_b96a6069c042_38 e f⟩
example : tests check_b96a6069c042_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
