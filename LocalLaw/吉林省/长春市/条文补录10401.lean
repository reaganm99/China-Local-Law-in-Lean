import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第五十条（节选）　本市建立产学研合作新模式，支持科研人员成立技术咨询公司或者科研团队到企业从事重大科技攻关、产业核心技术攻关，解决企业技术需求。
工作措施与目标分列核对
-/
def check_fd0676113048_50 : Rule :=
  ⟨"本市", ["建立"], "产学研合作新模式，支持科研人员成立技术咨询公司或者科研团队到企业从事重大科技攻关、产业核心技术攻关，解决企业技术需求"⟩
theorem rule_fd0676113048_50 (e : Evidence) (f : String → Fact) :
    ((review check_fd0676113048_50 e).1 = .recorded ↔
      check_fd0676113048_50.verbs ≠ [] ∧ e.scope check_fd0676113048_50.context = .yes ∧
      e.sameSubject check_fd0676113048_50.subject = .yes ∧
      ∀ v ∈ check_fd0676113048_50.verbs, e.measure v check_fd0676113048_50.subject = .yes) ∧
    review check_fd0676113048_50 {e with outcome := f} = ((review check_fd0676113048_50 e).1, f check_fd0676113048_50.subject) :=
  ⟨recorded_iff check_fd0676113048_50 e, outcome_independent check_fd0676113048_50 e f⟩
example : tests check_fd0676113048_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第六十条（节选）　市、县（市）区人民政府应当建立支持创新创业容错免责机制，激发人才创造活力。
工作措施与目标分列核对
-/
def check_fd0676113048_60 : Rule :=
  ⟨"市、县（市）区人民政府应当", ["建立"], "支持创新创业容错免责机制，激发人才创造活力"⟩
theorem rule_fd0676113048_60 (e : Evidence) (f : String → Fact) :
    ((review check_fd0676113048_60 e).1 = .recorded ↔
      check_fd0676113048_60.verbs ≠ [] ∧ e.scope check_fd0676113048_60.context = .yes ∧
      e.sameSubject check_fd0676113048_60.subject = .yes ∧
      ∀ v ∈ check_fd0676113048_60.verbs, e.measure v check_fd0676113048_60.subject = .yes) ∧
    review check_fd0676113048_60 {e with outcome := f} = ((review check_fd0676113048_60 e).1, f check_fd0676113048_60.subject) :=
  ⟨recorded_iff check_fd0676113048_60 e, outcome_independent check_fd0676113048_60 e f⟩
example : tests check_fd0676113048_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第四条（节选）　市人民代表大会实行民主集中制的原则。
工作措施与目标分列核对
-/
def check_ba56b5dabdff_4 : Rule :=
  ⟨"市人民代表大会", ["实行"], "民主集中制的原则"⟩
theorem rule_ba56b5dabdff_4 (e : Evidence) (f : String → Fact) :
    ((review check_ba56b5dabdff_4 e).1 = .recorded ↔
      check_ba56b5dabdff_4.verbs ≠ [] ∧ e.scope check_ba56b5dabdff_4.context = .yes ∧
      e.sameSubject check_ba56b5dabdff_4.subject = .yes ∧
      ∀ v ∈ check_ba56b5dabdff_4.verbs, e.measure v check_ba56b5dabdff_4.subject = .yes) ∧
    review check_ba56b5dabdff_4 {e with outcome := f} = ((review check_ba56b5dabdff_4 e).1, f check_ba56b5dabdff_4.subject) :=
  ⟨recorded_iff check_ba56b5dabdff_4 e, outcome_independent check_ba56b5dabdff_4 e f⟩
example : tests check_ba56b5dabdff_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第七十条（节选）　市、县（市）区司法行政部门应当加快现代公共法律服务体系建设，整合律师服务、公证、法律援助、司法鉴定、调解、仲裁等法律服务资源，在劳动争议、知识产权、生态环境保护、金融、商事等领域创新法律服务内容、形式和供给模式，提升公共法律服务质效。
工作措施与目标分列核对
-/
def check_45549668c7df_70 : Rule :=
  ⟨"市、县（市）区司法行政部门应当", ["加快"], "现代公共法律服务体系建设，整合律师服务、公证、法律援助、司法鉴定、调解、仲裁等法律服务资源，在劳动争议、知识产权、生态环境保护、金融、商事等领域创新法律服务内容、形式和供给模式，提升公共法律服务质效"⟩
theorem rule_45549668c7df_70 (e : Evidence) (f : String → Fact) :
    ((review check_45549668c7df_70 e).1 = .recorded ↔
      check_45549668c7df_70.verbs ≠ [] ∧ e.scope check_45549668c7df_70.context = .yes ∧
      e.sameSubject check_45549668c7df_70.subject = .yes ∧
      ∀ v ∈ check_45549668c7df_70.verbs, e.measure v check_45549668c7df_70.subject = .yes) ∧
    review check_45549668c7df_70 {e with outcome := f} = ((review check_45549668c7df_70 e).1, f check_45549668c7df_70.subject) :=
  ⟨recorded_iff check_45549668c7df_70 e, outcome_independent check_45549668c7df_70 e f⟩
example : tests check_45549668c7df_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第八条（节选）　鼓励和扶持供热经营企业进行供热科学技术研究，推广先进供热用热节能环保技术，推进供热计量，提高供热科学技术和管理水平。
两项措施逐项核对
-/
def check_50454684dd2d_8 : Rule :=
  ⟨"", ["鼓励", "扶持"], "供热经营企业进行供热科学技术研究，推广先进供热用热节能环保技术，推进供热计量，提高供热科学技术和管理水平"⟩
theorem rule_50454684dd2d_8 (e : Evidence) (f : String → Fact) :
    ((review check_50454684dd2d_8 e).1 = .recorded ↔
      check_50454684dd2d_8.verbs ≠ [] ∧ e.scope check_50454684dd2d_8.context = .yes ∧
      e.sameSubject check_50454684dd2d_8.subject = .yes ∧
      ∀ v ∈ check_50454684dd2d_8.verbs, e.measure v check_50454684dd2d_8.subject = .yes) ∧
    review check_50454684dd2d_8 {e with outcome := f} = ((review check_50454684dd2d_8 e).1, f check_50454684dd2d_8.subject) :=
  ⟨recorded_iff check_50454684dd2d_8 e, outcome_independent check_50454684dd2d_8 e f⟩
example : tests check_50454684dd2d_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第十一条（节选）　住房保障和房屋管理部门推行房地产交易合同网签备案。
工作措施与目标分列核对
-/
def check_264a0976f5e9_11 : Rule :=
  ⟨"住房保障和房屋管理部门", ["推行"], "房地产交易合同网签备案"⟩
theorem rule_264a0976f5e9_11 (e : Evidence) (f : String → Fact) :
    ((review check_264a0976f5e9_11 e).1 = .recorded ↔
      check_264a0976f5e9_11.verbs ≠ [] ∧ e.scope check_264a0976f5e9_11.context = .yes ∧
      e.sameSubject check_264a0976f5e9_11.subject = .yes ∧
      ∀ v ∈ check_264a0976f5e9_11.verbs, e.measure v check_264a0976f5e9_11.subject = .yes) ∧
    review check_264a0976f5e9_11 {e with outcome := f} = ((review check_264a0976f5e9_11 e).1, f check_264a0976f5e9_11.subject) :=
  ⟨recorded_iff check_264a0976f5e9_11 e, outcome_independent check_264a0976f5e9_11 e f⟩
example : tests check_264a0976f5e9_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第二十四条（节选）　本市实行生活垃圾分类投放管理责任人制度。
工作措施与目标分列核对
-/
def check_37a5d2476fb6_24 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人制度"⟩
theorem rule_37a5d2476fb6_24 (e : Evidence) (f : String → Fact) :
    ((review check_37a5d2476fb6_24 e).1 = .recorded ↔
      check_37a5d2476fb6_24.verbs ≠ [] ∧ e.scope check_37a5d2476fb6_24.context = .yes ∧
      e.sameSubject check_37a5d2476fb6_24.subject = .yes ∧
      ∀ v ∈ check_37a5d2476fb6_24.verbs, e.measure v check_37a5d2476fb6_24.subject = .yes) ∧
    review check_37a5d2476fb6_24 {e with outcome := f} = ((review check_37a5d2476fb6_24 e).1, f check_37a5d2476fb6_24.subject) :=
  ⟨recorded_iff check_37a5d2476fb6_24 e, outcome_independent check_37a5d2476fb6_24 e f⟩
example : tests check_37a5d2476fb6_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第三十八条（节选）　本市推行净菜上市，提倡销售洁净农副产品。
工作措施与目标分列核对
-/
def check_37a5d2476fb6_38 : Rule :=
  ⟨"本市", ["推行"], "净菜上市，提倡销售洁净农副产品"⟩
theorem rule_37a5d2476fb6_38 (e : Evidence) (f : String → Fact) :
    ((review check_37a5d2476fb6_38 e).1 = .recorded ↔
      check_37a5d2476fb6_38.verbs ≠ [] ∧ e.scope check_37a5d2476fb6_38.context = .yes ∧
      e.sameSubject check_37a5d2476fb6_38.subject = .yes ∧
      ∀ v ∈ check_37a5d2476fb6_38.verbs, e.measure v check_37a5d2476fb6_38.subject = .yes) ∧
    review check_37a5d2476fb6_38 {e with outcome := f} = ((review check_37a5d2476fb6_38 e).1, f check_37a5d2476fb6_38.subject) :=
  ⟨recorded_iff check_37a5d2476fb6_38 e, outcome_independent check_37a5d2476fb6_38 e f⟩
example : tests check_37a5d2476fb6_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第十六条（节选）　鼓励仲裁机构加强知识产权专业化建设，吸纳知识产权保护专业人才参与仲裁，发挥仲裁专业、快速解决知识产权纠纷的优势，鼓励当事人运用仲裁方式解决知识产权纠纷。
工作措施与目标分列核对
-/
def check_1aab154be14b_16 : Rule :=
  ⟨"", ["鼓励"], "仲裁机构加强知识产权专业化建设，吸纳知识产权保护专业人才参与仲裁，发挥仲裁专业、快速解决知识产权纠纷的优势，鼓励当事人运用仲裁方式解决知识产权纠纷"⟩
theorem rule_1aab154be14b_16 (e : Evidence) (f : String → Fact) :
    ((review check_1aab154be14b_16 e).1 = .recorded ↔
      check_1aab154be14b_16.verbs ≠ [] ∧ e.scope check_1aab154be14b_16.context = .yes ∧
      e.sameSubject check_1aab154be14b_16.subject = .yes ∧
      ∀ v ∈ check_1aab154be14b_16.verbs, e.measure v check_1aab154be14b_16.subject = .yes) ∧
    review check_1aab154be14b_16 {e with outcome := f} = ((review check_1aab154be14b_16 e).1, f check_1aab154be14b_16.subject) :=
  ⟨recorded_iff check_1aab154be14b_16 e, outcome_independent check_1aab154be14b_16 e f⟩
example : tests check_1aab154be14b_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第十七条（节选）　市、县（市）区人民政府鼓励企业、高等学校、研究开发机构、科技创新服务机构及其他组织合作建立投资主体多元化、运行机制市场化、管理机制现代化、用人机制灵活的新型研发机构。
工作措施与目标分列核对
-/
def check_61cff7ee9619_17 : Rule :=
  ⟨"市、县（市）区人民政府", ["鼓励"], "企业、高等学校、研究开发机构、科技创新服务机构及其他组织合作建立投资主体多元化、运行机制市场化、管理机制现代化、用人机制灵活的新型研发机构"⟩
theorem rule_61cff7ee9619_17 (e : Evidence) (f : String → Fact) :
    ((review check_61cff7ee9619_17 e).1 = .recorded ↔
      check_61cff7ee9619_17.verbs ≠ [] ∧ e.scope check_61cff7ee9619_17.context = .yes ∧
      e.sameSubject check_61cff7ee9619_17.subject = .yes ∧
      ∀ v ∈ check_61cff7ee9619_17.verbs, e.measure v check_61cff7ee9619_17.subject = .yes) ∧
    review check_61cff7ee9619_17 {e with outcome := f} = ((review check_61cff7ee9619_17 e).1, f check_61cff7ee9619_17.subject) :=
  ⟨recorded_iff check_61cff7ee9619_17 e, outcome_independent check_61cff7ee9619_17 e f⟩
example : tests check_61cff7ee9619_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第二十五条（节选）　市、县（市）区人民政府鼓励企业加大科技成果转化投入力度，支持企业承接高等学校、研究开发机构的科技成果并实施转化。
工作措施与目标分列核对
-/
def check_61cff7ee9619_25 : Rule :=
  ⟨"市、县（市）区人民政府", ["鼓励"], "企业加大科技成果转化投入力度，支持企业承接高等学校、研究开发机构的科技成果并实施转化"⟩
theorem rule_61cff7ee9619_25 (e : Evidence) (f : String → Fact) :
    ((review check_61cff7ee9619_25 e).1 = .recorded ↔
      check_61cff7ee9619_25.verbs ≠ [] ∧ e.scope check_61cff7ee9619_25.context = .yes ∧
      e.sameSubject check_61cff7ee9619_25.subject = .yes ∧
      ∀ v ∈ check_61cff7ee9619_25.verbs, e.measure v check_61cff7ee9619_25.subject = .yes) ∧
    review check_61cff7ee9619_25 {e with outcome := f} = ((review check_61cff7ee9619_25 e).1, f check_61cff7ee9619_25.subject) :=
  ⟨recorded_iff check_61cff7ee9619_25 e, outcome_independent check_61cff7ee9619_25 e f⟩
example : tests check_61cff7ee9619_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第四十七条（节选）　市、县（市）区人民政府鼓励和支持高等学校对学科专业实行动态调整，推动与产业需求相适应的人才培养，建立健全创新创业教育课程、实践平台和校外实践教育基地，加强创新创业实训和培训。
两项措施逐项核对
-/
def check_61cff7ee9619_47 : Rule :=
  ⟨"市、县（市）区人民政府", ["鼓励", "支持"], "高等学校对学科专业实行动态调整，推动与产业需求相适应的人才培养，建立健全创新创业教育课程、实践平台和校外实践教育基地，加强创新创业实训和培训"⟩
theorem rule_61cff7ee9619_47 (e : Evidence) (f : String → Fact) :
    ((review check_61cff7ee9619_47 e).1 = .recorded ↔
      check_61cff7ee9619_47.verbs ≠ [] ∧ e.scope check_61cff7ee9619_47.context = .yes ∧
      e.sameSubject check_61cff7ee9619_47.subject = .yes ∧
      ∀ v ∈ check_61cff7ee9619_47.verbs, e.measure v check_61cff7ee9619_47.subject = .yes) ∧
    review check_61cff7ee9619_47 {e with outcome := f} = ((review check_61cff7ee9619_47 e).1, f check_61cff7ee9619_47.subject) :=
  ⟨recorded_iff check_61cff7ee9619_47 e, outcome_independent check_61cff7ee9619_47 e f⟩
example : tests check_61cff7ee9619_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第二十八条（节选）　鼓励旅游业经营者根据度假区旅游资源和市场需求，研发具有度假区特色的旅游产品，并在技术创新、新产品研制、市场营销等方面给予支持。
工作措施与目标分列核对
-/
def check_1be11c7ab170_28 : Rule :=
  ⟨"", ["鼓励"], "旅游业经营者根据度假区旅游资源和市场需求，研发具有度假区特色的旅游产品，并在技术创新、新产品研制、市场营销等方面给予支持"⟩
theorem rule_1be11c7ab170_28 (e : Evidence) (f : String → Fact) :
    ((review check_1be11c7ab170_28 e).1 = .recorded ↔
      check_1be11c7ab170_28.verbs ≠ [] ∧ e.scope check_1be11c7ab170_28.context = .yes ∧
      e.sameSubject check_1be11c7ab170_28.subject = .yes ∧
      ∀ v ∈ check_1be11c7ab170_28.verbs, e.measure v check_1be11c7ab170_28.subject = .yes) ∧
    review check_1be11c7ab170_28 {e with outcome := f} = ((review check_1be11c7ab170_28 e).1, f check_1be11c7ab170_28.subject) :=
  ⟨recorded_iff check_1be11c7ab170_28 e, outcome_independent check_1be11c7ab170_28 e f⟩
example : tests check_1be11c7ab170_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
