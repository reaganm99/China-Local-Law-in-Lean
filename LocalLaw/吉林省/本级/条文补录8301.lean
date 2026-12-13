import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第一条（节选）　为了优化人才发展环境，集聚各方面优秀人才，激发人才创新创造创业活力，发挥人才引领驱动作用，推进人才强省和创新型省份建设，加快吉林全面振兴，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_50c38a60dc92_1 : Rule :=
  ⟨"优化人才发展环境，集聚各方面优秀人才，激发人才创新创造创业活力，发挥人才引领驱动作用，推进人才强省和创新型省份建设，加快吉林全面振兴", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_50c38a60dc92_1 (e : Point → Fact) :
    review check_50c38a60dc92_1 e = .consistent ↔
    e (.aim check_50c38a60dc92_1.purpose) = .yes ∧ e (.localFacts check_50c38a60dc92_1.locality) = .yes ∧
    (∀ s ∈ check_50c38a60dc92_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_50c38a60dc92_1.general, e (.general s) = .yes) :=
  consistent_iff check_50c38a60dc92_1 e
example : tests check_50c38a60dc92_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第一条（节选）　为了规范企业工资集体协商行为，维护劳动关系双方的合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_044effc70ce4_1 : Rule :=
  ⟨"规范企业工资集体协商行为，维护劳动关系双方的合法权益，促进劳动关系和谐稳定", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "等法律、法规", "结合本省实际"⟩
theorem rule_044effc70ce4_1 (e : Point → Fact) :
    review check_044effc70ce4_1 e = .consistent ↔
    e (.aim check_044effc70ce4_1.purpose) = .yes ∧ e (.localFacts check_044effc70ce4_1.locality) = .yes ∧
    (∀ s ∈ check_044effc70ce4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_044effc70ce4_1.general, e (.general s) = .yes) :=
  consistent_iff check_044effc70ce4_1 e
example : tests check_044effc70ce4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第一条（节选）　为了改善中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，推动中小企业创业创新发展，扩大就业，充分发挥中小企业在本省经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_29f2b5dcb97a_1 : Rule :=
  ⟨"改善中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，推动中小企业创业创新发展，扩大就业，充分发挥中小企业在本省经济和社会发展中的重要作用", ["中华人民共和国中小企业促进法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_29f2b5dcb97a_1 (e : Point → Fact) :
    review check_29f2b5dcb97a_1 e = .consistent ↔
    e (.aim check_29f2b5dcb97a_1.purpose) = .yes ∧ e (.localFacts check_29f2b5dcb97a_1.locality) = .yes ∧
    (∀ s ∈ check_29f2b5dcb97a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_29f2b5dcb97a_1.general, e (.general s) = .yes) :=
  consistent_iff check_29f2b5dcb97a_1 e
example : tests check_29f2b5dcb97a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第一条（节选）　为了促进我省科技企业发展，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_8abb7fa66e9d_1 : Rule :=
  ⟨"促进我省科技企业发展", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_8abb7fa66e9d_1 (e : Point → Fact) :
    review check_8abb7fa66e9d_1 e = .consistent ↔
    e (.aim check_8abb7fa66e9d_1.purpose) = .yes ∧ e (.localFacts check_8abb7fa66e9d_1.locality) = .yes ∧
    (∀ s ∈ check_8abb7fa66e9d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8abb7fa66e9d_1.general, e (.general s) = .yes) :=
  consistent_iff check_8abb7fa66e9d_1 e
example : tests check_8abb7fa66e9d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第一条（节选）　为了满足老年人多样化、多层次养老服务需求，规范养老服务行为，健全养老服务体系，促进养老服务高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_7b8e5a0b6768_1 : Rule :=
  ⟨"满足老年人多样化、多层次养老服务需求，规范养老服务行为，健全养老服务体系，促进养老服务高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_7b8e5a0b6768_1 (e : Point → Fact) :
    review check_7b8e5a0b6768_1 e = .consistent ↔
    e (.aim check_7b8e5a0b6768_1.purpose) = .yes ∧ e (.localFacts check_7b8e5a0b6768_1.locality) = .yes ∧
    (∀ s ∈ check_7b8e5a0b6768_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7b8e5a0b6768_1.general, e (.general s) = .yes) :=
  consistent_iff check_7b8e5a0b6768_1 e
example : tests check_7b8e5a0b6768_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第一条（节选）　为了稳定和完善以农村家庭联产承包为主的责任制，加强对农村集体经济组织承包合同的管理，保护承包合同当事人的合法权益，促进农村经济的发展，根据国家有关法律、法规，结合我省实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_4d9ebb1a4ac5_1 : Rule :=
  ⟨"稳定和完善以农村家庭联产承包为主的责任制，加强对农村集体经济组织承包合同的管理，保护承包合同当事人的合法权益，促进农村经济的发展", [], some "国家有关法律、法规", "结合我省实际情况"⟩
theorem rule_4d9ebb1a4ac5_1 (e : Point → Fact) :
    review check_4d9ebb1a4ac5_1 e = .consistent ↔
    e (.aim check_4d9ebb1a4ac5_1.purpose) = .yes ∧ e (.localFacts check_4d9ebb1a4ac5_1.locality) = .yes ∧
    (∀ s ∈ check_4d9ebb1a4ac5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4d9ebb1a4ac5_1.general, e (.general s) = .yes) :=
  consistent_iff check_4d9ebb1a4ac5_1 e
example : tests check_4d9ebb1a4ac5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第一条（节选）　为了规范农民专业合作社的组织和行为，支持、引导、促进农民专业合作社高质量发展，保护农民专业合作社及其成员的合法权益，推进农业农村现代化，根据《中华人民共和国农民专业合作社法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_9b3e29d2d188_1 : Rule :=
  ⟨"规范农民专业合作社的组织和行为，支持、引导、促进农民专业合作社高质量发展，保护农民专业合作社及其成员的合法权益，推进农业农村现代化", ["中华人民共和国农民专业合作社法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_9b3e29d2d188_1 (e : Point → Fact) :
    review check_9b3e29d2d188_1 e = .consistent ↔
    e (.aim check_9b3e29d2d188_1.purpose) = .yes ∧ e (.localFacts check_9b3e29d2d188_1.locality) = .yes ∧
    (∀ s ∈ check_9b3e29d2d188_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9b3e29d2d188_1.general, e (.general s) = .yes) :=
  consistent_iff check_9b3e29d2d188_1 e
example : tests check_9b3e29d2d188_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第一条（节选）　为了规范劳动保障监察行为，维护劳动者的合法权益，促进经济发展和维护社会稳定，根据《中华人民共和国劳动法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_83574a9fca6b_1 : Rule :=
  ⟨"规范劳动保障监察行为，维护劳动者的合法权益，促进经济发展和维护社会稳定", ["中华人民共和国劳动法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_83574a9fca6b_1 (e : Point → Fact) :
    review check_83574a9fca6b_1 e = .consistent ↔
    e (.aim check_83574a9fca6b_1.purpose) = .yes ∧ e (.localFacts check_83574a9fca6b_1.locality) = .yes ∧
    (∀ s ∈ check_83574a9fca6b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_83574a9fca6b_1.general, e (.general s) = .yes) :=
  consistent_iff check_83574a9fca6b_1 e
example : tests check_83574a9fca6b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第一条（节选）　为了鼓励和保护公平竞争，预防和制止不正当竞争行为，维护市场竞争秩序，保护经营者和消费者的合法权益，优化营商环境，根据《中华人民共和国反不正当竞争法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_308f8be9c30e_1 : Rule :=
  ⟨"鼓励和保护公平竞争，预防和制止不正当竞争行为，维护市场竞争秩序，保护经营者和消费者的合法权益，优化营商环境", ["中华人民共和国反不正当竞争法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_308f8be9c30e_1 (e : Point → Fact) :
    review check_308f8be9c30e_1 e = .consistent ↔
    e (.aim check_308f8be9c30e_1.purpose) = .yes ∧ e (.localFacts check_308f8be9c30e_1.locality) = .yes ∧
    (∀ s ∈ check_308f8be9c30e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_308f8be9c30e_1.general, e (.general s) = .yes) :=
  consistent_iff check_308f8be9c30e_1 e
example : tests check_308f8be9c30e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第一条（节选）　为了预防和查处窃电行为，保护供、用电双方的合法权益，维护电网安全和供、用电秩序，根据《中华人民共和国电力法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_43d2f3050348_1 : Rule :=
  ⟨"预防和查处窃电行为，保护供、用电双方的合法权益，维护电网安全和供、用电秩序", ["中华人民共和国电力法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_43d2f3050348_1 (e : Point → Fact) :
    review check_43d2f3050348_1 e = .consistent ↔
    e (.aim check_43d2f3050348_1.purpose) = .yes ∧ e (.localFacts check_43d2f3050348_1.locality) = .yes ∧
    (∀ s ∈ check_43d2f3050348_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_43d2f3050348_1.general, e (.general s) = .yes) :=
  consistent_iff check_43d2f3050348_1 e
example : tests check_43d2f3050348_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第一条（节选）　为了加强国家通用语言文字使用管理，根据《中华人民共和国国家通用语言文字法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_df63dd0f45c9_1 : Rule :=
  ⟨"加强国家通用语言文字使用管理", ["中华人民共和国国家通用语言文字法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_df63dd0f45c9_1 (e : Point → Fact) :
    review check_df63dd0f45c9_1 e = .consistent ↔
    e (.aim check_df63dd0f45c9_1.purpose) = .yes ∧ e (.localFacts check_df63dd0f45c9_1.locality) = .yes ∧
    (∀ s ∈ check_df63dd0f45c9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_df63dd0f45c9_1.general, e (.general s) = .yes) :=
  consistent_iff check_df63dd0f45c9_1 e
example : tests check_df63dd0f45c9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第一条（节选）　为了保障土地法律、法规的实施，维护土地管理秩序，规范土地行政主管部门的土地监察行为，保护公民、法人和其他组织的合法权益，根据《中华人民共和国土地管理法》等法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_f912aa76fab2_1 : Rule :=
  ⟨"保障土地法律、法规的实施，维护土地管理秩序，规范土地行政主管部门的土地监察行为，保护公民、法人和其他组织的合法权益", ["中华人民共和国土地管理法"], some "等法律、法规的规定", "结合本省实际"⟩
theorem rule_f912aa76fab2_1 (e : Point → Fact) :
    review check_f912aa76fab2_1 e = .consistent ↔
    e (.aim check_f912aa76fab2_1.purpose) = .yes ∧ e (.localFacts check_f912aa76fab2_1.locality) = .yes ∧
    (∀ s ∈ check_f912aa76fab2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f912aa76fab2_1.general, e (.general s) = .yes) :=
  consistent_iff check_f912aa76fab2_1 e
example : tests check_f912aa76fab2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第一条（节选）　为了促进多元化解纠纷工作，畅通纠纷解决渠道，完善多元化解纠纷机制，维护社会和谐稳定，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_7e9aa5386f95_1 : Rule :=
  ⟨"促进多元化解纠纷工作，畅通纠纷解决渠道，完善多元化解纠纷机制，维护社会和谐稳定", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_7e9aa5386f95_1 (e : Point → Fact) :
    review check_7e9aa5386f95_1 e = .consistent ↔
    e (.aim check_7e9aa5386f95_1.purpose) = .yes ∧ e (.localFacts check_7e9aa5386f95_1.locality) = .yes ∧
    (∀ s ∈ check_7e9aa5386f95_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7e9aa5386f95_1.general, e (.general s) = .yes) :=
  consistent_iff check_7e9aa5386f95_1 e
example : tests check_7e9aa5386f95_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第一条（节选）　为了规范数据处理活动，加强数据资源管理，保障数据安全，保护自然人、法人和其他组织的合法权益，发挥数据要素作用，促进大数据发展应用，加快推进数字吉林建设，形成新质生产力，增强发展新动能，根据有关法律法规规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_d64efb7df639_1 : Rule :=
  ⟨"规范数据处理活动，加强数据资源管理，保障数据安全，保护自然人、法人和其他组织的合法权益，发挥数据要素作用，促进大数据发展应用，加快推进数字吉林建设，形成新质生产力，增强发展新动能", [], some "有关法律法规规定", "结合本省实际"⟩
theorem rule_d64efb7df639_1 (e : Point → Fact) :
    review check_d64efb7df639_1 e = .consistent ↔
    e (.aim check_d64efb7df639_1.purpose) = .yes ∧ e (.localFacts check_d64efb7df639_1.locality) = .yes ∧
    (∀ s ∈ check_d64efb7df639_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d64efb7df639_1.general, e (.general s) = .yes) :=
  consistent_iff check_d64efb7df639_1 e
example : tests check_d64efb7df639_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第一条（节选）　为促进和保障学前教育事业的发展，规范学前教育行为，维护学龄前儿童的合法权益，依据《中华人民共和国教育法》、《中华人民共和国民办教育促进法》等法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_fa9cb7ce2361_1 : Rule :=
  ⟨"促进和保障学前教育事业的发展，规范学前教育行为，维护学龄前儿童的合法权益", ["中华人民共和国教育法", "中华人民共和国民办教育促进法"], some "等法律、法规", "结合本省实际"⟩
theorem rule_fa9cb7ce2361_1 (e : Point → Fact) :
    review check_fa9cb7ce2361_1 e = .consistent ↔
    e (.aim check_fa9cb7ce2361_1.purpose) = .yes ∧ e (.localFacts check_fa9cb7ce2361_1.locality) = .yes ∧
    (∀ s ∈ check_fa9cb7ce2361_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fa9cb7ce2361_1.general, e (.general s) = .yes) :=
  consistent_iff check_fa9cb7ce2361_1 e
example : tests check_fa9cb7ce2361_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第一条（节选）　为了保证本省各级人民代表大会代表依法行使代表职权、履行代表义务、发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律的规定，结合本省实际情况，制定本办法。
制定目的与混合依据核对
-/
def check_1ff4c66268bc_1 : Rule :=
  ⟨"保证本省各级人民代表大会代表依法行使代表职权、履行代表义务、发挥代表作用", ["中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "和有关法律的规定", "结合本省实际情况"⟩
theorem rule_1ff4c66268bc_1 (e : Point → Fact) :
    review check_1ff4c66268bc_1 e = .consistent ↔
    e (.aim check_1ff4c66268bc_1.purpose) = .yes ∧ e (.localFacts check_1ff4c66268bc_1.locality) = .yes ∧
    (∀ s ∈ check_1ff4c66268bc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1ff4c66268bc_1.general, e (.general s) = .yes) :=
  consistent_iff check_1ff4c66268bc_1 e
example : tests check_1ff4c66268bc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第一条（节选）　为保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》的规定，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_76896c41a232_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法"], none, "结合本省实际"⟩
theorem rule_76896c41a232_1 (e : Point → Fact) :
    review check_76896c41a232_1 e = .consistent ↔
    e (.aim check_76896c41a232_1.purpose) = .yes ∧ e (.localFacts check_76896c41a232_1.locality) = .yes ∧
    (∀ s ∈ check_76896c41a232_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_76896c41a232_1.general, e (.general s) = .yes) :=
  consistent_iff check_76896c41a232_1 e
example : tests check_76896c41a232_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第一条（节选）　为了保障农村村民实行自治，由村民依法办理自己的事情，发展农村基层民主，维护村民的合法权益，促进社会主义新农村建设，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_0b03233960e6_1 : Rule :=
  ⟨"保障农村村民实行自治，由村民依法办理自己的事情，发展农村基层民主，维护村民的合法权益，促进社会主义新农村建设", ["中华人民共和国村民委员会组织法"], none, "结合本省实际"⟩
theorem rule_0b03233960e6_1 (e : Point → Fact) :
    review check_0b03233960e6_1 e = .consistent ↔
    e (.aim check_0b03233960e6_1.purpose) = .yes ∧ e (.localFacts check_0b03233960e6_1.locality) = .yes ∧
    (∀ s ∈ check_0b03233960e6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0b03233960e6_1.general, e (.general s) = .yes) :=
  consistent_iff check_0b03233960e6_1 e
example : tests check_0b03233960e6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第一条（节选）　为了推动民族自治地方经济和社会发展，增进民族团结，促进各民族共同繁荣，根据《中华人民共和国民族区域自治法》和有关法律、法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_a412bed22c86_1 : Rule :=
  ⟨"推动民族自治地方经济和社会发展，增进民族团结，促进各民族共同繁荣", ["中华人民共和国民族区域自治法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_a412bed22c86_1 (e : Point → Fact) :
    review check_a412bed22c86_1 e = .consistent ↔
    e (.aim check_a412bed22c86_1.purpose) = .yes ∧ e (.localFacts check_a412bed22c86_1.locality) = .yes ∧
    (∀ s ∈ check_a412bed22c86_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a412bed22c86_1.general, e (.general s) = .yes) :=
  consistent_iff check_a412bed22c86_1 e
example : tests check_a412bed22c86_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第一条（节选）　为了科学管理、合理开发、利用、节约和保护水资源，防治水害，发挥水资源的综合效益，实现水资源的可持续利用，根据《中华人民共和国水法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_417957edae3a_1 : Rule :=
  ⟨"科学管理、合理开发、利用、节约和保护水资源，防治水害，发挥水资源的综合效益，实现水资源的可持续利用", ["中华人民共和国水法"], none, "结合本省实际"⟩
theorem rule_417957edae3a_1 (e : Point → Fact) :
    review check_417957edae3a_1 e = .consistent ↔
    e (.aim check_417957edae3a_1.purpose) = .yes ∧ e (.localFacts check_417957edae3a_1.locality) = .yes ∧
    (∀ s ∈ check_417957edae3a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_417957edae3a_1.general, e (.general s) = .yes) :=
  consistent_iff check_417957edae3a_1 e
example : tests check_417957edae3a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第一条（节选）　为了发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人，依据《中华人民共和国家庭教育促进法》等法律法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2c2c9f7ed72f_1 : Rule :=
  ⟨"发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人", ["中华人民共和国家庭教育促进法"], some "等法律法规", "结合本省实际"⟩
theorem rule_2c2c9f7ed72f_1 (e : Point → Fact) :
    review check_2c2c9f7ed72f_1 e = .consistent ↔
    e (.aim check_2c2c9f7ed72f_1.purpose) = .yes ∧ e (.localFacts check_2c2c9f7ed72f_1.locality) = .yes ∧
    (∀ s ∈ check_2c2c9f7ed72f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2c2c9f7ed72f_1.general, e (.general s) = .yes) :=
  consistent_iff check_2c2c9f7ed72f_1 e
example : tests check_2c2c9f7ed72f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第一条（节选）　为了促进就业，实现经济发展与扩大就业相协调，保持社会和谐稳定，根据《中华人民共和国就业促进法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_e90f7417c287_1 : Rule :=
  ⟨"促进就业，实现经济发展与扩大就业相协调，保持社会和谐稳定", ["中华人民共和国就业促进法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_e90f7417c287_1 (e : Point → Fact) :
    review check_e90f7417c287_1 e = .consistent ↔
    e (.aim check_e90f7417c287_1.purpose) = .yes ∧ e (.localFacts check_e90f7417c287_1.locality) = .yes ∧
    (∀ s ∈ check_e90f7417c287_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e90f7417c287_1.general, e (.general s) = .yes) :=
  consistent_iff check_e90f7417c287_1 e
example : tests check_e90f7417c287_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第一条（节选）　为了发展慈善事业，弘扬慈善文化，规范慈善活动，保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益，促进社会进步，共享发展成果，根据《中华人民共和国慈善法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_5fa4f7e55716_1 : Rule :=
  ⟨"发展慈善事业，弘扬慈善文化，规范慈善活动，保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益，促进社会进步，共享发展成果", ["中华人民共和国慈善法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_5fa4f7e55716_1 (e : Point → Fact) :
    review check_5fa4f7e55716_1 e = .consistent ↔
    e (.aim check_5fa4f7e55716_1.purpose) = .yes ∧ e (.localFacts check_5fa4f7e55716_1.locality) = .yes ∧
    (∀ s ∈ check_5fa4f7e55716_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5fa4f7e55716_1.general, e (.general s) = .yes) :=
  consistent_iff check_5fa4f7e55716_1 e
example : tests check_5fa4f7e55716_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第一条（节选）　为了加强对文物的保护，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》，结合本省实际，制定本条例。
制定目的与具名依据核对
-/
def check_79b0a8d5c013_1 : Rule :=
  ⟨"加强对文物的保护", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例"], none, "结合本省实际"⟩
theorem rule_79b0a8d5c013_1 (e : Point → Fact) :
    review check_79b0a8d5c013_1 e = .consistent ↔
    e (.aim check_79b0a8d5c013_1.purpose) = .yes ∧ e (.localFacts check_79b0a8d5c013_1.locality) = .yes ∧
    (∀ s ∈ check_79b0a8d5c013_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_79b0a8d5c013_1.general, e (.general s) = .yes) :=
  consistent_iff check_79b0a8d5c013_1 e
example : tests check_79b0a8d5c013_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b606c4ec4455_1 : Rule :=
  ⟨"保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人", ["中华人民共和国未成年人保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_b606c4ec4455_1 (e : Point → Fact) :
    review check_b606c4ec4455_1 e = .consistent ↔
    e (.aim check_b606c4ec4455_1.purpose) = .yes ∧ e (.localFacts check_b606c4ec4455_1.locality) = .yes ∧
    (∀ s ∈ check_b606c4ec4455_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b606c4ec4455_1.general, e (.general s) = .yes) :=
  consistent_iff check_b606c4ec4455_1 e
example : tests check_b606c4ec4455_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第一条（节选）　为了加强松花江流域水生态环境保护，强化水资源节约集约利用，保障生态安全，推进生态文明建设，促进高质量发展，实现人与自然和谐共生，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_d30df981da4e_1 : Rule :=
  ⟨"加强松花江流域水生态环境保护，强化水资源节约集约利用，保障生态安全，推进生态文明建设，促进高质量发展，实现人与自然和谐共生", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_d30df981da4e_1 (e : Point → Fact) :
    review check_d30df981da4e_1 e = .consistent ↔
    e (.aim check_d30df981da4e_1.purpose) = .yes ∧ e (.localFacts check_d30df981da4e_1.locality) = .yes ∧
    (∀ s ∈ check_d30df981da4e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d30df981da4e_1.general, e (.general s) = .yes) :=
  consistent_iff check_d30df981da4e_1 e
example : tests check_d30df981da4e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第一条（节选）　为了保护和合理利用林木种质资源，规范林木品种选育、种子生产经营和管理行为，促进林木种业发展，根据《中华人民共和国种子法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_5ef15016643f_1 : Rule :=
  ⟨"保护和合理利用林木种质资源，规范林木品种选育、种子生产经营和管理行为，促进林木种业发展", ["中华人民共和国种子法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_5ef15016643f_1 (e : Point → Fact) :
    review check_5ef15016643f_1 e = .consistent ↔
    e (.aim check_5ef15016643f_1.purpose) = .yes ∧ e (.localFacts check_5ef15016643f_1.locality) = .yes ∧
    (∀ s ∈ check_5ef15016643f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5ef15016643f_1.general, e (.general s) = .yes) :=
  consistent_iff check_5ef15016643f_1 e
example : tests check_5ef15016643f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第一条（节选）　为了降低民用建筑能源消耗，发展新型墙体材料，节约土地和保护生态环境，根据有关法律法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_c31abd5f85ef_1 : Rule :=
  ⟨"降低民用建筑能源消耗，发展新型墙体材料，节约土地和保护生态环境", [], some "有关法律法规的规定", "结合本省实际"⟩
theorem rule_c31abd5f85ef_1 (e : Point → Fact) :
    review check_c31abd5f85ef_1 e = .consistent ↔
    e (.aim check_c31abd5f85ef_1.purpose) = .yes ∧ e (.localFacts check_c31abd5f85ef_1.locality) = .yes ∧
    (∀ s ∈ check_c31abd5f85ef_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c31abd5f85ef_1.general, e (.general s) = .yes) :=
  consistent_iff check_c31abd5f85ef_1 e
example : tests check_c31abd5f85ef_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第一条（节选）　为加强清真食品管理，尊重少数民族风俗习惯，维护少数民族合法权益，促进民族团结，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_218f4dce1bfa_1 : Rule :=
  ⟨"加强清真食品管理，尊重少数民族风俗习惯，维护少数民族合法权益，促进民族团结", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_218f4dce1bfa_1 (e : Point → Fact) :
    review check_218f4dce1bfa_1 e = .consistent ↔
    e (.aim check_218f4dce1bfa_1.purpose) = .yes ∧ e (.localFacts check_218f4dce1bfa_1.locality) = .yes ∧
    (∀ s ∈ check_218f4dce1bfa_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_218f4dce1bfa_1.general, e (.general s) = .yes) :=
  consistent_iff check_218f4dce1bfa_1 e
example : tests check_218f4dce1bfa_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016395966bbd4206
原文节选
第一条（节选）　为彰显宪法权威，激励和教育全省地方各级国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_8510047262ae_1 : Rule :=
  ⟨"彰显宪法权威，激励和教育全省地方各级国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], none, "结合本省实际"⟩
theorem rule_8510047262ae_1 (e : Point → Fact) :
    review check_8510047262ae_1 e = .consistent ↔
    e (.aim check_8510047262ae_1.purpose) = .yes ∧ e (.localFacts check_8510047262ae_1.locality) = .yes ∧
    (∀ s ∈ check_8510047262ae_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8510047262ae_1.general, e (.general s) = .yes) :=
  consistent_iff check_8510047262ae_1 e
example : tests check_8510047262ae_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第一条（节选）　为了科学有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在掌握省情省力、服务经济社会发展中的重要作用，根据《中华人民共和国统计法》《中华人民共和国统计法实施条例》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b0296096f321_1 : Rule :=
  ⟨"科学有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在掌握省情省力、服务经济社会发展中的重要作用", ["中华人民共和国统计法", "中华人民共和国统计法实施条例"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_b0296096f321_1 (e : Point → Fact) :
    review check_b0296096f321_1 e = .consistent ↔
    e (.aim check_b0296096f321_1.purpose) = .yes ∧ e (.localFacts check_b0296096f321_1.locality) = .yes ∧
    (∀ s ∈ check_b0296096f321_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b0296096f321_1.general, e (.general s) = .yes) :=
  consistent_iff check_b0296096f321_1 e
example : tests check_b0296096f321_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第一条（节选）　为促进职业教育学校与企业合作，推动产教融合，培养适应市场需求的高素质劳动者和技术技能人才，增强职业教育服务经济和社会发展能力，根据《中华人民共和国职业教育法》等有关法律法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0cf2fb8e93ea_1 : Rule :=
  ⟨"促进职业教育学校与企业合作，推动产教融合，培养适应市场需求的高素质劳动者和技术技能人才，增强职业教育服务经济和社会发展能力", ["中华人民共和国职业教育法"], some "等有关法律法规", "结合本省实际"⟩
theorem rule_0cf2fb8e93ea_1 (e : Point → Fact) :
    review check_0cf2fb8e93ea_1 e = .consistent ↔
    e (.aim check_0cf2fb8e93ea_1.purpose) = .yes ∧ e (.localFacts check_0cf2fb8e93ea_1.locality) = .yes ∧
    (∀ s ∈ check_0cf2fb8e93ea_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0cf2fb8e93ea_1.general, e (.general s) = .yes) :=
  consistent_iff check_0cf2fb8e93ea_1 e
example : tests check_0cf2fb8e93ea_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第一条（节选）　为了鼓励见义勇为行为，奖励和保护见义勇为人员，弘扬社会正气，促进社会主义精神文明建设，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_3fee857051a3_1 : Rule :=
  ⟨"鼓励见义勇为行为，奖励和保护见义勇为人员，弘扬社会正气，促进社会主义精神文明建设", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_3fee857051a3_1 (e : Point → Fact) :
    review check_3fee857051a3_1 e = .consistent ↔
    e (.aim check_3fee857051a3_1.purpose) = .yes ∧ e (.localFacts check_3fee857051a3_1.locality) = .yes ∧
    (∀ s ∈ check_3fee857051a3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3fee857051a3_1.general, e (.general s) = .yes) :=
  consistent_iff check_3fee857051a3_1 e
example : tests check_3fee857051a3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第一条（节选）　为了保护和改善辽河流域水环境，恢复辽河流域生态功能，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国水法》等法律法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_219ff7648ca9_1 : Rule :=
  ⟨"保护和改善辽河流域水环境，恢复辽河流域生态功能，推进生态文明建设，促进经济社会可持续发展", ["中华人民共和国环境保护法", "中华人民共和国水污染防治法", "中华人民共和国水法"], some "等法律法规", "结合本省实际"⟩
theorem rule_219ff7648ca9_1 (e : Point → Fact) :
    review check_219ff7648ca9_1 e = .consistent ↔
    e (.aim check_219ff7648ca9_1.purpose) = .yes ∧ e (.localFacts check_219ff7648ca9_1.locality) = .yes ∧
    (∀ s ∈ check_219ff7648ca9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_219ff7648ca9_1.general, e (.general s) = .yes) :=
  consistent_iff check_219ff7648ca9_1 e
example : tests check_219ff7648ca9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第一条（节选）　为了规范食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营行为，促进行业健康发展，保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》《中华人民共和国食品安全法实施条例》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_3ca79ad0afe8_1 : Rule :=
  ⟨"规范食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营行为，促进行业健康发展，保证食品安全，保障公众身体健康和生命安全", ["中华人民共和国食品安全法", "中华人民共和国食品安全法实施条例"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_3ca79ad0afe8_1 (e : Point → Fact) :
    review check_3ca79ad0afe8_1 e = .consistent ↔
    e (.aim check_3ca79ad0afe8_1.purpose) = .yes ∧ e (.localFacts check_3ca79ad0afe8_1.locality) = .yes ∧
    (∀ s ∈ check_3ca79ad0afe8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3ca79ad0afe8_1.general, e (.general s) = .yes) :=
  consistent_iff check_3ca79ad0afe8_1 e
example : tests check_3ca79ad0afe8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第一条（节选）　为了加强省内被列为世界文化遗产的高句丽王城、王陵及贵族墓葬的保护和管理，保持其历史风貌和真实性、完整性，根据《中华人民共和国文物保护法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_37f9f0266aea_1 : Rule :=
  ⟨"加强省内被列为世界文化遗产的高句丽王城、王陵及贵族墓葬的保护和管理，保持其历史风貌和真实性、完整性", ["中华人民共和国文物保护法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_37f9f0266aea_1 (e : Point → Fact) :
    review check_37f9f0266aea_1 e = .consistent ↔
    e (.aim check_37f9f0266aea_1.purpose) = .yes ∧ e (.localFacts check_37f9f0266aea_1.locality) = .yes ∧
    (∀ s ∈ check_37f9f0266aea_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_37f9f0266aea_1.general, e (.general s) = .yes) :=
  consistent_iff check_37f9f0266aea_1 e
example : tests check_37f9f0266aea_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第一条（节选）　为了保护好、利用好黑土地资源，防止黑土地数量减少、质量下降，稳步恢复提升黑土地基础地力，促进资源可持续利用，维护生态平衡，保障国家粮食安全和生态安全，根据《中华人民共和国黑土地保护法》等有关法律法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_39b7b0810824_1 : Rule :=
  ⟨"保护好、利用好黑土地资源，防止黑土地数量减少、质量下降，稳步恢复提升黑土地基础地力，促进资源可持续利用，维护生态平衡，保障国家粮食安全和生态安全", ["中华人民共和国黑土地保护法"], some "等有关法律法规", "结合本省实际"⟩
theorem rule_39b7b0810824_1 (e : Point → Fact) :
    review check_39b7b0810824_1 e = .consistent ↔
    e (.aim check_39b7b0810824_1.purpose) = .yes ∧ e (.localFacts check_39b7b0810824_1.locality) = .yes ∧
    (∀ s ∈ check_39b7b0810824_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_39b7b0810824_1.general, e (.general s) = .yes) :=
  consistent_iff check_39b7b0810824_1 e
example : tests check_39b7b0810824_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第一条（节选）　为加强长春经济技术开发区的劳动管理，根据《中华人民共和国劳动法》等有关法律、法规的规定，结合开发区实际，制定本规定。
制定目的与混合依据核对
-/
def check_c55ebd8bb030_1 : Rule :=
  ⟨"加强长春经济技术开发区的劳动管理", ["中华人民共和国劳动法"], some "等有关法律、法规的规定", "结合开发区实际"⟩
theorem rule_c55ebd8bb030_1 (e : Point → Fact) :
    review check_c55ebd8bb030_1 e = .consistent ↔
    e (.aim check_c55ebd8bb030_1.purpose) = .yes ∧ e (.localFacts check_c55ebd8bb030_1.locality) = .yes ∧
    (∀ s ∈ check_c55ebd8bb030_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c55ebd8bb030_1.general, e (.general s) = .yes) :=
  consistent_iff check_c55ebd8bb030_1 e
example : tests check_c55ebd8bb030_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
