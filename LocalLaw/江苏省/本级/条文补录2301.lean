import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第四十条（节选）　试验区应当发挥两岸青年就业创业基地和示范点等平台作用，鼓励台湾地区青年创新创业，并提供配套服务和政策支持。
并列行为核对
-/
def check_7fc69fc23cde_40 : Rule := ⟨"试验区", "发挥两岸青年就业创业基地和示范点等平台作用，鼓励台湾地区青年创新创业", .none, "提供配套服务和政策支持"⟩
theorem rule_7fc69fc23cde_40 (e : Evidence) :
    review check_7fc69fc23cde_40 e = .met ↔ fulfilled check_7fc69fc23cde_40 e :=
  met_iff check_7fc69fc23cde_40 e
example : tests check_7fc69fc23cde_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第十五条（节选）　代表建议、批评和意见的办理情况，应当向乡镇人民代表大会报告，并通过网站、公告栏、显示屏等方式予以公开。
并列行为核对
-/
def check_b2708d2804de_15 : Rule := ⟨"代表建议、批评和意见的办理情况，", "向乡镇人民代表大会报告", .none, "通过网站、公告栏、显示屏等方式予以公开"⟩
theorem rule_b2708d2804de_15 (e : Evidence) :
    review check_b2708d2804de_15 e = .met ↔ fulfilled check_b2708d2804de_15 e :=
  met_iff check_b2708d2804de_15 e
example : tests check_b2708d2804de_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第九条（节选）　风景区详细规划应当根据景区保护的不同要求编制，确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模，并明确建设用地范围和规划设计条件。
并列行为核对
-/
def check_e5b45b057b67_9 : Rule := ⟨"风景区详细规划", "根据景区保护的不同要求编制，确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模", .none, "明确建设用地范围和规划设计条件"⟩
theorem rule_e5b45b057b67_9 (e : Evidence) :
    review check_e5b45b057b67_9 e = .met ↔ fulfilled check_e5b45b057b67_9 e :=
  met_iff check_e5b45b057b67_9 e
example : tests check_e5b45b057b67_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第十八条（节选）　施工单位以及承担分包专项工程的单位在实施项目时，项目负责人、技术负责人、质量管理人员、安全生产管理人员等主要管理人员应当为本单位工作人员，并符合相关要求和合同约定。
并列行为核对
-/
def check_9b3bd28c1598_18 : Rule := ⟨"施工单位以及承担分包专项工程的单位在实施项目时，项目负责人、技术负责人、质量管理人员、安全生产管理人员等主要管理人员", "为本单位工作人员", .none, "符合相关要求和合同约定"⟩
theorem rule_9b3bd28c1598_18 (e : Evidence) :
    review check_9b3bd28c1598_18 e = .met ↔ fulfilled check_9b3bd28c1598_18 e :=
  met_iff check_9b3bd28c1598_18 e
example : tests check_9b3bd28c1598_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第十九条（节选）　监理单位对所监理的工程承担监理责任，应当审查施工组织设计和专项施工方案、审核施工项目安全生产条件，对施工单位的专项施工方案执行情况、质量和安全生产保障措施落实情况进行检查，对危险性较大的分部分项工程编制专项监理细则并组织实施。
并列行为核对
-/
def check_9b3bd28c1598_19 : Rule := ⟨"监理单位对所监理的工程承担监理责任，", "审查施工组织设计和专项施工方案、审核施工项目安全生产条件，对施工单位的专项施工方案执行情况、质量和安全生产保障措施落实情况进行检查，对危险性较大的分部分项工程编制专项监理细则", .none, "组织实施"⟩
theorem rule_9b3bd28c1598_19 (e : Evidence) :
    review check_9b3bd28c1598_19 e = .met ↔ fulfilled check_9b3bd28c1598_19 e :=
  met_iff check_9b3bd28c1598_19 e
example : tests check_9b3bd28c1598_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第四十二条（节选）　经营性人力资源服务机构应当在规定期限内向人力资源社会保障部门提交经营情况年度报告，并对其真实性、准确性、合法性负责。
并列行为核对
-/
def check_4ca68e2d3199_42 : Rule := ⟨"经营性人力资源服务机构", "在规定期限内向人力资源社会保障部门提交经营情况年度报告", .none, "对其真实性、准确性、合法性负责"⟩
theorem rule_4ca68e2d3199_42 (e : Evidence) :
    review check_4ca68e2d3199_42 e = .met ↔ fulfilled check_4ca68e2d3199_42 e :=
  met_iff check_4ca68e2d3199_42 e
example : tests check_4ca68e2d3199_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第十九条（节选）　承办单位对代表建议、批评和意见的答复，应当由单位负责人审核、签发，并通过书面和省人民代表大会代表建议网上办理系统进行答复。
并列行为核对
-/
def check_dc69ed600c13_19 : Rule := ⟨"承办单位对代表建议、批评和意见的答复，", "由单位负责人审核、签发", .none, "通过书面和省人民代表大会代表建议网上办理系统进行答复"⟩
theorem rule_dc69ed600c13_19 (e : Evidence) :
    review check_dc69ed600c13_19 e = .met ↔ fulfilled check_dc69ed600c13_19 e :=
  met_iff check_dc69ed600c13_19 e
example : tests check_dc69ed600c13_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第二十九条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明，并提供有关资料。
并列行为核对
-/
def check_294b2a91c307_29 : Rule := ⟨"列入会议议程的议案，提案人", "向会议提出关于议案的说明", .none, "提供有关资料"⟩
theorem rule_294b2a91c307_29 (e : Evidence) :
    review check_294b2a91c307_29 e = .met ↔ fulfilled check_294b2a91c307_29 e :=
  met_iff check_294b2a91c307_29 e
example : tests check_294b2a91c307_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第十九条（节选）　因公共利益的需要，确需对台湾同胞投资者的投资进行征收的，应当按照法定程序和权限处理，并给予补偿。
并列行为核对
-/
def check_0ceedc21338d_19 : Rule := ⟨"因公共利益的需要，确需对台湾同胞投资者的投资进行征收的，", "按照法定程序和权限处理", .none, "给予补偿"⟩
theorem rule_0ceedc21338d_19 (e : Evidence) :
    review check_0ceedc21338d_19 e = .met ↔ fulfilled check_0ceedc21338d_19 e :=
  met_iff check_0ceedc21338d_19 e
example : tests check_0ceedc21338d_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第三十八条（节选）　国家机关办理意见建议类信访事项，应当分析研究，采纳科学合理的意见建议，并向信访人反馈办理结果。
并列行为核对
-/
def check_b6b5b679d27a_38 : Rule := ⟨"国家机关办理意见建议类信访事项，", "分析研究，采纳科学合理的意见建议", .none, "向信访人反馈办理结果"⟩
theorem rule_b6b5b679d27a_38 (e : Evidence) :
    review check_b6b5b679d27a_38 e = .met ↔ fulfilled check_b6b5b679d27a_38 e :=
  met_iff check_b6b5b679d27a_38 e
example : tests check_b6b5b679d27a_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第二十五条（节选）　有条件和服务人口较多的乡镇、街道综合文化站以及村、社区综合文化服务中心，应当配套建设文体广场等活动场所，并完善相关无障碍设施，
并列行为核对
-/
def check_17f09cc88a5e_25 : Rule := ⟨"有条件和服务人口较多的乡镇、街道综合文化站以及村、社区综合文化服务中心，", "配套建设文体广场等活动场所", .none, "完善相关无障碍设施"⟩
theorem rule_17f09cc88a5e_25 (e : Evidence) :
    review check_17f09cc88a5e_25 e = .met ↔ fulfilled check_17f09cc88a5e_25 e :=
  met_iff check_17f09cc88a5e_25 e
example : tests check_17f09cc88a5e_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第三十九条（节选）　对与公路连接的连片房屋，当地人民政府和交通运输主管部门应当采取必要的隔离措施，并在两端设置出入道口；
并列行为核对
-/
def check_e1ae4f51926f_39 : Rule := ⟨"对与公路连接的连片房屋，当地人民政府和交通运输主管部门", "采取必要的隔离措施", .none, "在两端设置出入道口"⟩
theorem rule_e1ae4f51926f_39 (e : Evidence) :
    review check_e1ae4f51926f_39 e = .met ↔ fulfilled check_e1ae4f51926f_39 e :=
  met_iff check_e1ae4f51926f_39 e
example : tests check_e1ae4f51926f_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第十三条（节选）　内河水域发生船舶堵塞时，当地交通运输主管部门、海事管理机构应当会同有关部门采取应急措施，组织船员将船舶垃圾送到指定地点，并协调有关单位及时清运。
并列行为核对
-/
def check_7881c7da7e2e_13 : Rule := ⟨"内河水域发生船舶堵塞时，当地交通运输主管部门、海事管理机构", "会同有关部门采取应急措施，组织船员将船舶垃圾送到指定地点", .none, "协调有关单位及时清运"⟩
theorem rule_7881c7da7e2e_13 (e : Evidence) :
    review check_7881c7da7e2e_13 e = .met ↔ fulfilled check_7881c7da7e2e_13 e :=
  met_iff check_7881c7da7e2e_13 e
example : tests check_7881c7da7e2e_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第九条（节选）　省农业机械管理部门应当会同省发展和改革、财政部门，根据促进农业结构调整、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则，确定、公布省人民政府支持推广的先进适用的农业机械产品目录，并定期调整。
并列时效核对
-/
def check_6b293e4f4efd_9 : Rule := ⟨"省农业机械管理部门", "会同省发展和改革、财政部门，根据促进农业结构调整、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则，确定、公布省人民政府支持推广的先进适用的农业机械产品目录", .timing "定期", "调整"⟩
theorem rule_6b293e4f4efd_9 (e : Evidence) :
    review check_6b293e4f4efd_9 e = .met ↔ fulfilled check_6b293e4f4efd_9 e :=
  met_iff check_6b293e4f4efd_9 e
example : tests check_6b293e4f4efd_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第二十五条（节选）　征收、征用农户承包地，应当依照土地管理法律、法规的规定执行，并依法给予补偿。
并列依据核对
-/
def check_39d80c234802_25 : Rule := ⟨"征收、征用农户承包地，", "依照土地管理法律、法规的规定执行", .legalBasis "依法", "给予补偿"⟩
theorem rule_39d80c234802_25 (e : Evidence) :
    review check_39d80c234802_25 e = .met ↔ fulfilled check_39d80c234802_25 e :=
  met_iff check_39d80c234802_25 e
example : tests check_39d80c234802_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第三十四条（节选）　从事动物诊疗和动物保健活动的人员应当按照国家规定取得执业兽医资格，并向县级人民政府农业农村主管部门备案。
并列行为核对
-/
def check_1328765c49c7_34 : Rule := ⟨"从事动物诊疗和动物保健活动的人员", "按照国家规定取得执业兽医资格", .none, "向县级人民政府农业农村主管部门备案"⟩
theorem rule_1328765c49c7_34 (e : Evidence) :
    review check_1328765c49c7_34 e = .met ↔ fulfilled check_1328765c49c7_34 e :=
  met_iff check_1328765c49c7_34 e
example : tests check_1328765c49c7_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第二十二条（节选）　历史文化名城、名镇和历史文化保护区保护规划一经批准，所在地市、县（市）人民政府应当予以公布，并组织实施。
并列行为核对
-/
def check_2890a8c09f0c_22 : Rule := ⟨"历史文化名城、名镇和历史文化保护区保护规划一经批准，所在地市、县（市）人民政府", "予以公布", .none, "组织实施"⟩
theorem rule_2890a8c09f0c_22 (e : Evidence) :
    review check_2890a8c09f0c_22 e = .met ↔ fulfilled check_2890a8c09f0c_22 e :=
  met_iff check_2890a8c09f0c_22 e
example : tests check_2890a8c09f0c_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第十五条（节选）　中小学校、幼儿园应当结合未成年人身心特点开展家庭美德、反家庭暴力教育，增强未成年人反家庭暴力意识，提高其自我保护能力，并通过家校共建活动引导未成年人的监护人采取文明、科学的方式进行家庭教育。
并列行为核对
-/
def check_dd8c7fba045f_15 : Rule := ⟨"中小学校、幼儿园", "结合未成年人身心特点开展家庭美德、反家庭暴力教育，增强未成年人反家庭暴力意识，提高其自我保护能力", .none, "通过家校共建活动引导未成年人的监护人采取文明、科学的方式进行家庭教育"⟩
theorem rule_dd8c7fba045f_15 (e : Evidence) :
    review check_dd8c7fba045f_15 e = .met ↔ fulfilled check_dd8c7fba045f_15 e :=
  met_iff check_dd8c7fba045f_15 e
example : tests check_dd8c7fba045f_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第十四条（节选）　科技行政部门、国有资产管理部门和其他有关主管部门，应当支持高新技术成果转化和无形资产的开发、评估，并加强管理和监督。
并列行为核对
-/
def check_84326c0042c0_14 : Rule := ⟨"科技行政部门、国有资产管理部门和其他有关主管部门，", "支持高新技术成果转化和无形资产的开发、评估", .none, "加强管理和监督"⟩
theorem rule_84326c0042c0_14 (e : Evidence) :
    review check_84326c0042c0_14 e = .met ↔ fulfilled check_84326c0042c0_14 e :=
  met_iff check_84326c0042c0_14 e
example : tests check_84326c0042c0_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第六十六条（节选）　补选县、乡两级人民代表大会代表时，应当重新核对原选区的选民名单，对选民变动情况进行补正，并予以公布。
并列行为核对
-/
def check_85a0262c198f_66 : Rule := ⟨"补选县、乡两级人民代表大会代表时，", "重新核对原选区的选民名单，对选民变动情况进行补正", .none, "予以公布"⟩
theorem rule_85a0262c198f_66 (e : Evidence) :
    review check_85a0262c198f_66 e = .met ↔ fulfilled check_85a0262c198f_66 e :=
  met_iff check_85a0262c198f_66 e
example : tests check_85a0262c198f_66 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第五十六条（节选）　县（市、区）人民政府应当落实国家乡村振兴战略，依法保障乡村产业发展、乡（镇）村公共设施、公益事业建设用地需求，并按照国家规定探索预留相关建设用地指标。
并列行为核对
-/
def check_9ab3ca9b6267_56 : Rule := ⟨"县（市、区）人民政府", "落实国家乡村振兴战略，依法保障乡村产业发展、乡（镇）村公共设施、公益事业建设用地需求", .none, "按照国家规定探索预留相关建设用地指标"⟩
theorem rule_9ab3ca9b6267_56 (e : Evidence) :
    review check_9ab3ca9b6267_56 e = .met ↔ fulfilled check_9ab3ca9b6267_56 e :=
  met_iff check_9ab3ca9b6267_56 e
example : tests check_9ab3ca9b6267_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第三十二条（节选）　施工单位转运污染土壤应当依照法律、法规和相关标准的要求进行，并建立管理台账。
并列行为核对
-/
def check_0a2b1f5bf235_32 : Rule := ⟨"施工单位转运污染土壤", "依照法律、法规和相关标准的要求进行", .none, "建立管理台账"⟩
theorem rule_0a2b1f5bf235_32 (e : Evidence) :
    review check_0a2b1f5bf235_32 e = .met ↔ fulfilled check_0a2b1f5bf235_32 e :=
  met_iff check_0a2b1f5bf235_32 e
example : tests check_0a2b1f5bf235_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第四十五条（节选）　对土壤污染状况调查报告评审表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人应当依法进行土壤污染风险评估，并将土壤污染风险评估报告报省生态环境主管部门。
并列行为核对
-/
def check_0a2b1f5bf235_45 : Rule := ⟨"对土壤污染状况调查报告评审表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人", "依法进行土壤污染风险评估", .none, "将土壤污染风险评估报告报省生态环境主管部门"⟩
theorem rule_0a2b1f5bf235_45 (e : Evidence) :
    review check_0a2b1f5bf235_45 e = .met ↔ fulfilled check_0a2b1f5bf235_45 e :=
  met_iff check_0a2b1f5bf235_45 e
example : tests check_0a2b1f5bf235_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第五十三条（节选）　土壤污染状况调查报告应当作为不动产登记资料送交所在地不动产登记机构，并报所在地生态环境主管部门备案。
并列行为核对
-/
def check_0a2b1f5bf235_53 : Rule := ⟨"土壤污染状况调查报告", "作为不动产登记资料送交所在地不动产登记机构", .none, "报所在地生态环境主管部门备案"⟩
theorem rule_0a2b1f5bf235_53 (e : Evidence) :
    review check_0a2b1f5bf235_53 e = .met ↔ fulfilled check_0a2b1f5bf235_53 e :=
  met_iff check_0a2b1f5bf235_53 e
example : tests check_0a2b1f5bf235_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第十条（节选）　编纂方案确定的承担地方志工作任务的机关、社会团体、企业事业单位和其他组织（以下统称承编单位），应当明确工作机构和人员，保障工作条件，按照编纂方案的要求完成编纂、供稿等工作，并对所提供资料的真实性和准确性负责。
并列行为核对
-/
def check_d1b8ff1eb0d5_10 : Rule := ⟨"编纂方案确定的承担地方志工作任务的机关、社会团体、企业事业单位和其他组织（以下统称承编单位），", "明确工作机构和人员，保障工作条件，按照编纂方案的要求完成编纂、供稿等工作", .none, "对所提供资料的真实性和准确性负责"⟩
theorem rule_d1b8ff1eb0d5_10 (e : Evidence) :
    review check_d1b8ff1eb0d5_10 e = .met ↔ fulfilled check_d1b8ff1eb0d5_10 e :=
  met_iff check_d1b8ff1eb0d5_10 e
example : tests check_d1b8ff1eb0d5_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第二十一条（节选）　方志馆、地方志资源共享平台应当完善服务功能，公示服务范围和方式，免费向社会公众开放，并提供查阅、摘抄、下载、复制、检索等服务。
并列行为核对
-/
def check_d1b8ff1eb0d5_21 : Rule := ⟨"方志馆、地方志资源共享平台", "完善服务功能，公示服务范围和方式，免费向社会公众开放", .none, "提供查阅、摘抄、下载、复制、检索等服务"⟩
theorem rule_d1b8ff1eb0d5_21 (e : Evidence) :
    review check_d1b8ff1eb0d5_21 e = .met ↔ fulfilled check_d1b8ff1eb0d5_21 e :=
  met_iff check_d1b8ff1eb0d5_21 e
example : tests check_d1b8ff1eb0d5_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第五十条（节选）　省、设区的市人民政府应当支持金融对外开放与跨境金融合作，推动区域金融协调发展，增强金融资源集聚和辐射能力，并在国务院金融稳定发展委员会和国务院金融管理部门的指导下，
并列行为核对
-/
def check_76758f2bcbd7_50 : Rule := ⟨"省、设区的市人民政府", "支持金融对外开放与跨境金融合作，推动区域金融协调发展，增强金融资源集聚和辐射能力", .none, "在国务院金融稳定发展委员会和国务院金融管理部门的指导下"⟩
theorem rule_76758f2bcbd7_50 (e : Evidence) :
    review check_76758f2bcbd7_50 e = .met ↔ fulfilled check_76758f2bcbd7_50 e :=
  met_iff check_76758f2bcbd7_50 e
example : tests check_76758f2bcbd7_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第十三条（节选）　在城乡一体化供水管网覆盖区域内，设区的市、县（市、区）人民政府应当限期关闭乡（镇）村水厂，制定处置计划并组织实施。
并列行为核对
-/
def check_447d787a3cf1_13 : Rule := ⟨"在城乡一体化供水管网覆盖区域内，设区的市、县（市、区）人民政府", "限期关闭乡（镇）村水厂，制定处置计划", .none, "组织实施"⟩
theorem rule_447d787a3cf1_13 (e : Evidence) :
    review check_447d787a3cf1_13 e = .met ↔ fulfilled check_447d787a3cf1_13 e :=
  met_iff check_447d787a3cf1_13 e
example : tests check_447d787a3cf1_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第二十八条（节选）　基层医疗卫生人员签署医学证明文件，应当亲自诊查、调查，并按照规定及时填写病历等医学文书。
并列行为核对
-/
def check_cbe0ac9e59a3_28 : Rule := ⟨"基层医疗卫生人员签署医学证明文件，", "亲自诊查、调查", .none, "按照规定及时填写病历等医学文书"⟩
theorem rule_cbe0ac9e59a3_28 (e : Evidence) :
    review check_cbe0ac9e59a3_28 e = .met ↔ fulfilled check_cbe0ac9e59a3_28 e :=
  met_iff check_cbe0ac9e59a3_28 e
example : tests check_cbe0ac9e59a3_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第五十四条（节选）　施工便道应当进行硬化并做到无明显积尘。
并列行为核对
-/
def check_30fd59594ff7_54 : Rule := ⟨"施工便道", "进行硬化", .none, "做到无明显积尘"⟩
theorem rule_30fd59594ff7_54 (e : Evidence) :
    review check_30fd59594ff7_54 e = .met ↔ fulfilled check_30fd59594ff7_54 e :=
  met_iff check_30fd59594ff7_54 e
example : tests check_30fd59594ff7_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第十一条（节选）　省人民政府和太湖流域市、县（市、区）人民政府及其有关部门组织编制工业、城市建设、能源、水利、交通、农业、渔业、畜牧业、林业、旅游、自然资源开发的有关专项规划，应当在该专项规划草案上报审批前，组织进行环境影响评价，并向审批该专项规划的机关提出环境影响报告书。
并列行为核对
-/
def check_f5c26ac4078e_11 : Rule := ⟨"省人民政府和太湖流域市、县（市、区）人民政府及其有关部门组织编制工业、城市建设、能源、水利、交通、农业、渔业、畜牧业、林业、旅游、自然资源开发的有关专项规划，", "在该专项规划草案上报审批前，组织进行环境影响评价", .none, "向审批该专项规划的机关提出环境影响报告书"⟩
theorem rule_f5c26ac4078e_11 (e : Evidence) :
    review check_f5c26ac4078e_11 e = .met ↔ fulfilled check_f5c26ac4078e_11 e :=
  met_iff check_f5c26ac4078e_11 e
example : tests check_f5c26ac4078e_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第六条（节选）　对涉及妇女权益的地方性法规、规章和其他规范性文件的实施情况，有关机关应当进行检查、评估，并听取妇女联合会等妇女组织的意见。
并列行为核对
-/
def check_d09616cdb5f5_6 : Rule := ⟨"对涉及妇女权益的地方性法规、规章和其他规范性文件的实施情况，有关机关", "进行检查、评估", .none, "听取妇女联合会等妇女组织的意见"⟩
theorem rule_d09616cdb5f5_6 (e : Evidence) :
    review check_d09616cdb5f5_6 e = .met ↔ fulfilled check_d09616cdb5f5_6 e :=
  met_iff check_d09616cdb5f5_6 e
example : tests check_d09616cdb5f5_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第二十八条（节选）　取得宗教教职人员资格，应当经本宗教团体认定并报宗教事务部门备案。
并列行为核对
-/
def check_35d9f85b351c_28 : Rule := ⟨"取得宗教教职人员资格，", "经本宗教团体认定", .none, "报宗教事务部门备案"⟩
theorem rule_35d9f85b351c_28 (e : Evidence) :
    review check_35d9f85b351c_28 e = .met ↔ fulfilled check_35d9f85b351c_28 e :=
  met_iff check_35d9f85b351c_28 e
example : tests check_35d9f85b351c_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第二十二条（节选）　设区的市、县（市、区）人民政府应当根据本行政区域适龄儿童、少年的数量、分布状况，按照国家和省有关规定，制定、调整学校设置规划，并将教育设施布局纳入城乡规划，
并列行为核对
-/
def check_d8eb20f487d2_22 : Rule := ⟨"设区的市、县（市、区）人民政府", "根据本行政区域适龄儿童、少年的数量、分布状况，按照国家和省有关规定，制定、调整学校设置规划", .none, "将教育设施布局纳入城乡规划"⟩
theorem rule_d8eb20f487d2_22 (e : Evidence) :
    review check_d8eb20f487d2_22 e = .met ↔ fulfilled check_d8eb20f487d2_22 e :=
  met_iff check_d8eb20f487d2_22 e
example : tests check_d8eb20f487d2_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第三十条（节选）　代表出席人民代表大会会议和参加闭会期间的活动，代表所在单位必须给予时间保障，并按照正常出勤对待，
并列行为核对
-/
def check_082aca1a2496_30 : Rule := ⟨"代表出席人民代表大会会议和参加闭会期间的活动，代表所在单位", "给予时间保障", .none, "按照正常出勤对待"⟩
theorem rule_082aca1a2496_30 (e : Evidence) :
    review check_082aca1a2496_30 e = .met ↔ fulfilled check_082aca1a2496_30 e :=
  met_iff check_082aca1a2496_30 e
example : tests check_082aca1a2496_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第十九条（节选）　因特殊情况和紧急任务确需延长职工工作时间的，用人单位应当事先征求职工和工会意见，并依法支付职工相应的工资报酬。
并列依据核对
-/
def check_7c677d2a6b44_19 : Rule := ⟨"因特殊情况和紧急任务确需延长职工工作时间的，用人单位", "事先征求职工和工会意见", .legalBasis "依法", "支付职工相应的工资报酬"⟩
theorem rule_7c677d2a6b44_19 (e : Evidence) :
    review check_7c677d2a6b44_19 e = .met ↔ fulfilled check_7c677d2a6b44_19 e :=
  met_iff check_7c677d2a6b44_19 e
example : tests check_7c677d2a6b44_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第三十八条（节选）　从事母婴保健服务的执业医师、执业护士及其他专业技术人员，应当具备与从事母婴保健服务相适应的技能，取得相应的法定资格，并按照国家和省有关规定参加职业培训和考核。
并列行为核对
-/
def check_74545fd0383b_38 : Rule := ⟨"从事母婴保健服务的执业医师、执业护士及其他专业技术人员，", "具备与从事母婴保健服务相适应的技能，取得相应的法定资格", .none, "按照国家和省有关规定参加职业培训和考核"⟩
theorem rule_74545fd0383b_38 (e : Evidence) :
    review check_74545fd0383b_38 e = .met ↔ fulfilled check_74545fd0383b_38 e :=
  met_iff check_74545fd0383b_38 e
example : tests check_74545fd0383b_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第十一条（节选）　利用有线、无线、微波、卫星等方式从事广播电视节目传送业务，应当按照国家有关规定取得广播电视节目传送业务经营许可，并按照许可证载明的事项从事广播电视节目传送业务。
并列行为核对
-/
def check_5d84512d94fc_11 : Rule := ⟨"利用有线、无线、微波、卫星等方式从事广播电视节目传送业务，", "按照国家有关规定取得广播电视节目传送业务经营许可", .none, "按照许可证载明的事项从事广播电视节目传送业务"⟩
theorem rule_5d84512d94fc_11 (e : Evidence) :
    review check_5d84512d94fc_11 e = .met ↔ fulfilled check_5d84512d94fc_11 e :=
  met_iff check_5d84512d94fc_11 e
example : tests check_5d84512d94fc_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第二十三条（节选）　信息网络传播视听节目服务单位应当配合所在地广播电视行政部门的管理，为节目监控、预警应急等公共管理系统提供必要的信号接入条件，保障相关设备设施的正常运行，并提供相关数据资料；
并列行为核对
-/
def check_5d84512d94fc_23 : Rule := ⟨"信息网络传播视听节目服务单位", "配合所在地广播电视行政部门的管理，为节目监控、预警应急等公共管理系统提供必要的信号接入条件，保障相关设备设施的正常运行", .none, "提供相关数据资料"⟩
theorem rule_5d84512d94fc_23 (e : Evidence) :
    review check_5d84512d94fc_23 e = .met ↔ fulfilled check_5d84512d94fc_23 e :=
  met_iff check_5d84512d94fc_23 e
example : tests check_5d84512d94fc_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第八条（节选）　县级以上地方人民政府征兵办公室应当适时调整充实工作人员参加征兵宣传、体格检查、政治考核等相关工作，并对其开展征兵业务培训；
并列行为核对
-/
def check_53d5586fa099_8 : Rule := ⟨"县级以上地方人民政府征兵办公室", "适时调整充实工作人员参加征兵宣传、体格检查、政治考核等相关工作", .none, "对其开展征兵业务培训"⟩
theorem rule_53d5586fa099_8 (e : Evidence) :
    review check_53d5586fa099_8 e = .met ↔ fulfilled check_53d5586fa099_8 e :=
  met_iff check_53d5586fa099_8 e
example : tests check_53d5586fa099_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第四十三条（节选）　区域性、行业性集体合同草案应当征得区域、行业内半数以上用人单位同意，并提交区域、行业职工代表大会审议通过；
并列行为核对
-/
def check_7456336c1af2_43 : Rule := ⟨"区域性、行业性集体合同草案", "征得区域、行业内半数以上用人单位同意", .none, "提交区域、行业职工代表大会审议通过"⟩
theorem rule_7456336c1af2_43 (e : Evidence) :
    review check_7456336c1af2_43 e = .met ↔ fulfilled check_7456336c1af2_43 e :=
  met_iff check_7456336c1af2_43 e
example : tests check_7456336c1af2_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第二十一条（节选）　跨境电商食品线下展示（体验）店应当核验境内服务商的运营资质证明文件并保存相关凭证。
并列行为核对
-/
def check_62d68ff1a1b0_21 : Rule := ⟨"跨境电商食品线下展示（体验）店", "核验境内服务商的运营资质证明文件", .none, "保存相关凭证"⟩
theorem rule_62d68ff1a1b0_21 (e : Evidence) :
    review check_62d68ff1a1b0_21 e = .met ↔ fulfilled check_62d68ff1a1b0_21 e :=
  met_iff check_62d68ff1a1b0_21 e
example : tests check_62d68ff1a1b0_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第六十七条（节选）　特殊食品生产企业在食品生产许可证有效期内连续停止生产三个月以上，应当在恢复生产前按照所生产的特殊食品良好生产规范要求进行自查，确认具备特殊食品生产条件，并在恢复生产前七个工作日内将自查情况向所在地县（市、区）食品安全监督管理部门报告。
并列行为核对
-/
def check_62d68ff1a1b0_67 : Rule := ⟨"特殊食品生产企业在食品生产许可证有效期内连续停止生产三个月以上，", "在恢复生产前按照所生产的特殊食品良好生产规范要求进行自查，确认具备特殊食品生产条件", .none, "在恢复生产前七个工作日内将自查情况向所在地县（市、区）食品安全监督管理部门报告"⟩
theorem rule_62d68ff1a1b0_67 (e : Evidence) :
    review check_62d68ff1a1b0_67 e = .met ↔ fulfilled check_62d68ff1a1b0_67 e :=
  met_iff check_62d68ff1a1b0_67 e
example : tests check_62d68ff1a1b0_67 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第二十六条（节选）　食品摊贩应当在划定区域和确定时段内从事食品经营活动，并在其摊位明显位置张挂食品摊贩信息公示卡和从业人员健康证明。
并列行为核对
-/
def check_2a254412145f_26 : Rule := ⟨"食品摊贩", "在划定区域和确定时段内从事食品经营活动", .none, "在其摊位明显位置张挂食品摊贩信息公示卡和从业人员健康证明"⟩
theorem rule_2a254412145f_26 (e : Evidence) :
    review check_2a254412145f_26 e = .met ↔ fulfilled check_2a254412145f_26 e :=
  met_iff check_2a254412145f_26 e
example : tests check_2a254412145f_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第三十八条（节选）　车辆遇障碍、发生故障等原因停车的，驾驶人应当立即开启危险报警闪光灯，并在行驶方向的后方一百五十米以外设置故障车警告标志，
并列行为核对
-/
def check_c88e4faede7c_38 : Rule := ⟨"车辆遇障碍、发生故障等原因停车的，驾驶人", "立即开启危险报警闪光灯", .none, "在行驶方向的后方一百五十米以外设置故障车警告标志"⟩
theorem rule_c88e4faede7c_38 (e : Evidence) :
    review check_c88e4faede7c_38 e = .met ↔ fulfilled check_c88e4faede7c_38 e :=
  met_iff check_c88e4faede7c_38 e
example : tests check_c88e4faede7c_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
