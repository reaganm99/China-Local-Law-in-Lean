import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第十九条（节选）　鼓励企业培育拥有自主知识产权、核心技术和市场竞争力的产品品牌，创建工程质量品牌，培育知名服务品牌。
工作措施与目标分列核对
-/
def check_a65e1a4bdf0d_19 : Rule :=
  ⟨"", ["鼓励"], "企业培育拥有自主知识产权、核心技术和市场竞争力的产品品牌，创建工程质量品牌，培育知名服务品牌"⟩
theorem rule_a65e1a4bdf0d_19 (e : Evidence) (f : String → Fact) :
    ((review check_a65e1a4bdf0d_19 e).1 = .recorded ↔
      check_a65e1a4bdf0d_19.verbs ≠ [] ∧ e.scope check_a65e1a4bdf0d_19.context = .yes ∧
      e.sameSubject check_a65e1a4bdf0d_19.subject = .yes ∧
      ∀ v ∈ check_a65e1a4bdf0d_19.verbs, e.measure v check_a65e1a4bdf0d_19.subject = .yes) ∧
    review check_a65e1a4bdf0d_19 {e with outcome := f} = ((review check_a65e1a4bdf0d_19 e).1, f check_a65e1a4bdf0d_19.subject) :=
  ⟨recorded_iff check_a65e1a4bdf0d_19 e, outcome_independent check_a65e1a4bdf0d_19 e f⟩
example : tests check_a65e1a4bdf0d_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第二十二条（节选）　鼓励高等院校、科研机构、行业协会等加强品牌理论、价值评价研究，建立健全品牌价值评价标准，推动品牌价值评价和结果应用。
工作措施与目标分列核对
-/
def check_a65e1a4bdf0d_22 : Rule :=
  ⟨"", ["鼓励"], "高等院校、科研机构、行业协会等加强品牌理论、价值评价研究，建立健全品牌价值评价标准，推动品牌价值评价和结果应用"⟩
theorem rule_a65e1a4bdf0d_22 (e : Evidence) (f : String → Fact) :
    ((review check_a65e1a4bdf0d_22 e).1 = .recorded ↔
      check_a65e1a4bdf0d_22.verbs ≠ [] ∧ e.scope check_a65e1a4bdf0d_22.context = .yes ∧
      e.sameSubject check_a65e1a4bdf0d_22.subject = .yes ∧
      ∀ v ∈ check_a65e1a4bdf0d_22.verbs, e.measure v check_a65e1a4bdf0d_22.subject = .yes) ∧
    review check_a65e1a4bdf0d_22 {e with outcome := f} = ((review check_a65e1a4bdf0d_22 e).1, f check_a65e1a4bdf0d_22.subject) :=
  ⟨recorded_iff check_a65e1a4bdf0d_22 e, outcome_independent check_a65e1a4bdf0d_22 e f⟩
example : tests check_a65e1a4bdf0d_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第七条（节选）　鼓励道路运输以及道路运输相关业务经营者实行规模化、集约化、公司化经营。
工作措施与目标分列核对
-/
def check_cf90d061170f_7 : Rule :=
  ⟨"", ["鼓励"], "道路运输以及道路运输相关业务经营者实行规模化、集约化、公司化经营"⟩
theorem rule_cf90d061170f_7 (e : Evidence) (f : String → Fact) :
    ((review check_cf90d061170f_7 e).1 = .recorded ↔
      check_cf90d061170f_7.verbs ≠ [] ∧ e.scope check_cf90d061170f_7.context = .yes ∧
      e.sameSubject check_cf90d061170f_7.subject = .yes ∧
      ∀ v ∈ check_cf90d061170f_7.verbs, e.measure v check_cf90d061170f_7.subject = .yes) ∧
    review check_cf90d061170f_7 {e with outcome := f} = ((review check_cf90d061170f_7 e).1, f check_cf90d061170f_7.subject) :=
  ⟨recorded_iff check_cf90d061170f_7 e, outcome_independent check_cf90d061170f_7 e f⟩
example : tests check_cf90d061170f_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第七条（节选）　鼓励铁路安全领域开展科学技术研究，加快新技术、新工艺、新材料、新设备的研发和推广应用。
工作措施与目标分列核对
-/
def check_4dbc59060259_7 : Rule :=
  ⟨"", ["鼓励"], "铁路安全领域开展科学技术研究，加快新技术、新工艺、新材料、新设备的研发和推广应用"⟩
theorem rule_4dbc59060259_7 (e : Evidence) (f : String → Fact) :
    ((review check_4dbc59060259_7 e).1 = .recorded ↔
      check_4dbc59060259_7.verbs ≠ [] ∧ e.scope check_4dbc59060259_7.context = .yes ∧
      e.sameSubject check_4dbc59060259_7.subject = .yes ∧
      ∀ v ∈ check_4dbc59060259_7.verbs, e.measure v check_4dbc59060259_7.subject = .yes) ∧
    review check_4dbc59060259_7 {e with outcome := f} = ((review check_4dbc59060259_7 e).1, f check_4dbc59060259_7.subject) :=
  ⟨recorded_iff check_4dbc59060259_7 e, outcome_independent check_4dbc59060259_7 e f⟩
example : tests check_4dbc59060259_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第十条（节选）　自治区建立铁路护路联防工作机制，组织开展平安铁路建设，统筹推动铁路护路联防工作，协调解决影响铁路沿线安全的重点风险问题。
工作措施与目标分列核对
-/
def check_4dbc59060259_10 : Rule :=
  ⟨"自治区", ["建立"], "铁路护路联防工作机制，组织开展平安铁路建设，统筹推动铁路护路联防工作，协调解决影响铁路沿线安全的重点风险问题"⟩
theorem rule_4dbc59060259_10 (e : Evidence) (f : String → Fact) :
    ((review check_4dbc59060259_10 e).1 = .recorded ↔
      check_4dbc59060259_10.verbs ≠ [] ∧ e.scope check_4dbc59060259_10.context = .yes ∧
      e.sameSubject check_4dbc59060259_10.subject = .yes ∧
      ∀ v ∈ check_4dbc59060259_10.verbs, e.measure v check_4dbc59060259_10.subject = .yes) ∧
    review check_4dbc59060259_10 {e with outcome := f} = ((review check_4dbc59060259_10 e).1, f check_4dbc59060259_10.subject) :=
  ⟨recorded_iff check_4dbc59060259_10 e, outcome_independent check_4dbc59060259_10 e f⟩
example : tests check_4dbc59060259_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第二十四条（节选）　鼓励中小学校、职业学校聘任校外法治辅导员。
工作措施与目标分列核对
-/
def check_6ebf0ceac28a_24 : Rule :=
  ⟨"", ["鼓励"], "中小学校、职业学校聘任校外法治辅导员"⟩
theorem rule_6ebf0ceac28a_24 (e : Evidence) (f : String → Fact) :
    ((review check_6ebf0ceac28a_24 e).1 = .recorded ↔
      check_6ebf0ceac28a_24.verbs ≠ [] ∧ e.scope check_6ebf0ceac28a_24.context = .yes ∧
      e.sameSubject check_6ebf0ceac28a_24.subject = .yes ∧
      ∀ v ∈ check_6ebf0ceac28a_24.verbs, e.measure v check_6ebf0ceac28a_24.subject = .yes) ∧
    review check_6ebf0ceac28a_24 {e with outcome := f} = ((review check_6ebf0ceac28a_24 e).1, f check_6ebf0ceac28a_24.subject) :=
  ⟨recorded_iff check_6ebf0ceac28a_24 e, outcome_independent check_6ebf0ceac28a_24 e f⟩
example : tests check_6ebf0ceac28a_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第七条（节选）　县级以上人民政府采取奖励、资金资助等激励措施，提供技术培训、完善公共服务，扶持具有本地特色、传统特色的食品小作坊、小餐饮店、小食杂店和食品摊贩健康发展。
工作措施与目标分列核对
-/
def check_60dd0b435128_7 : Rule :=
  ⟨"县级以上人民政府", ["采取"], "奖励、资金资助等激励措施，提供技术培训、完善公共服务，扶持具有本地特色、传统特色的食品小作坊、小餐饮店、小食杂店和食品摊贩健康发展"⟩
theorem rule_60dd0b435128_7 (e : Evidence) (f : String → Fact) :
    ((review check_60dd0b435128_7 e).1 = .recorded ↔
      check_60dd0b435128_7.verbs ≠ [] ∧ e.scope check_60dd0b435128_7.context = .yes ∧
      e.sameSubject check_60dd0b435128_7.subject = .yes ∧
      ∀ v ∈ check_60dd0b435128_7.verbs, e.measure v check_60dd0b435128_7.subject = .yes) ∧
    review check_60dd0b435128_7 {e with outcome := f} = ((review check_60dd0b435128_7 e).1, f check_60dd0b435128_7.subject) :=
  ⟨recorded_iff check_60dd0b435128_7 e, outcome_independent check_60dd0b435128_7 e f⟩
example : tests check_60dd0b435128_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第九条（节选）　鼓励开展高速公路建设、养护、运营、使用、管理和服务的科技创新研究，推进高速公路一体化融合、安全化提升、数智化升级和绿色化转型。
工作措施与目标分列核对
-/
def check_da3c012ad40b_9 : Rule :=
  ⟨"", ["鼓励"], "开展高速公路建设、养护、运营、使用、管理和服务的科技创新研究，推进高速公路一体化融合、安全化提升、数智化升级和绿色化转型"⟩
theorem rule_da3c012ad40b_9 (e : Evidence) (f : String → Fact) :
    ((review check_da3c012ad40b_9 e).1 = .recorded ↔
      check_da3c012ad40b_9.verbs ≠ [] ∧ e.scope check_da3c012ad40b_9.context = .yes ∧
      e.sameSubject check_da3c012ad40b_9.subject = .yes ∧
      ∀ v ∈ check_da3c012ad40b_9.verbs, e.measure v check_da3c012ad40b_9.subject = .yes) ∧
    review check_da3c012ad40b_9 {e with outcome := f} = ((review check_da3c012ad40b_9 e).1, f check_da3c012ad40b_9.subject) :=
  ⟨recorded_iff check_da3c012ad40b_9 e, outcome_independent check_da3c012ad40b_9 e f⟩
example : tests check_da3c012ad40b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第二十七条（节选）　鼓励各类科技人员、高级管理人员。
工作措施与目标分列核对
-/
def check_a07bc7351f03_27 : Rule :=
  ⟨"", ["鼓励"], "各类科技人员、高级管理人员"⟩
theorem rule_a07bc7351f03_27 (e : Evidence) (f : String → Fact) :
    ((review check_a07bc7351f03_27 e).1 = .recorded ↔
      check_a07bc7351f03_27.verbs ≠ [] ∧ e.scope check_a07bc7351f03_27.context = .yes ∧
      e.sameSubject check_a07bc7351f03_27.subject = .yes ∧
      ∀ v ∈ check_a07bc7351f03_27.verbs, e.measure v check_a07bc7351f03_27.subject = .yes) ∧
    review check_a07bc7351f03_27 {e with outcome := f} = ((review check_a07bc7351f03_27 e).1, f check_a07bc7351f03_27.subject) :=
  ⟨recorded_iff check_a07bc7351f03_27 e, outcome_independent check_a07bc7351f03_27 e f⟩
example : tests check_a07bc7351f03_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第二十条（节选）　鼓励在开发区内设立金融、保险、法律、会计、评估、咨询、知识产权交易、人力资源等中介服务机构。
工作措施与目标分列核对
-/
def check_5e04ada246c0_20 : Rule :=
  ⟨"", ["鼓励"], "在开发区内设立金融、保险、法律、会计、评估、咨询、知识产权交易、人力资源等中介服务机构"⟩
theorem rule_5e04ada246c0_20 (e : Evidence) (f : String → Fact) :
    ((review check_5e04ada246c0_20 e).1 = .recorded ↔
      check_5e04ada246c0_20.verbs ≠ [] ∧ e.scope check_5e04ada246c0_20.context = .yes ∧
      e.sameSubject check_5e04ada246c0_20.subject = .yes ∧
      ∀ v ∈ check_5e04ada246c0_20.verbs, e.measure v check_5e04ada246c0_20.subject = .yes) ∧
    review check_5e04ada246c0_20 {e with outcome := f} = ((review check_5e04ada246c0_20 e).1, f check_5e04ada246c0_20.subject) :=
  ⟨recorded_iff check_5e04ada246c0_20 e, outcome_independent check_5e04ada246c0_20 e f⟩
example : tests check_5e04ada246c0_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
