import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第五十一条（节选）　自贸试验区应当发挥辐射带动作用，建立西部地区联合对外合作交流平台，带动西部贫困地区、民族地区开放战略实施，推动西部地区重点区域协同开放、一体发展。
明确要求的主语或事项与履行记录
-/
def check_614625c854e5_51 : Rule :=
  ⟨"自贸试验区", .subject, "应当发挥辐射带动作用，建立西部地区联合对外合作交流平台，带动西部贫困地区、民族地区开放战略实施，推动西部地区重点区域协同开放、一体发展"⟩
theorem rule_614625c854e5_51 (e : Evidence) :
    review check_614625c854e5_51 e = .supports ↔ e.scope check_614625c854e5_51.lead = .yes ∧
      e.subject check_614625c854e5_51.lead = .yes ∧ frameMatches check_614625c854e5_51 e = .yes ∧ e.excepted = .no ∧
      found check_614625c854e5_51 e true = true ∧ found check_614625c854e5_51 e false = false :=
  support_iff check_614625c854e5_51 e
example : tests check_614625c854e5_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第三条（节选）　乡村规划的编制实施和村民住宅的建设管理，应当坚持科学发展观，以人为本，遵循统一规划、合理布局，节约土地、集约发展，因地制宜、突出特色，政府引导、依靠群众，试点示范、逐步推进的原则，实现经济效益、社会效益和环境效益的统一，促进城乡协调发展。
明确要求的主语或事项与履行记录
-/
def check_8cf4d2f42fa4_3 : Rule :=
  ⟨"乡村规划的编制实施和村民住宅的建设管理，", .subject, "应当坚持科学发展观，以人为本，遵循统一规划、合理布局，节约土地、集约发展，因地制宜、突出特色，政府引导、依靠群众，试点示范、逐步推进的原则，实现经济效益、社会效益和环境效益的统一，促进城乡协调发展"⟩
theorem rule_8cf4d2f42fa4_3 (e : Evidence) :
    review check_8cf4d2f42fa4_3 e = .supports ↔ e.scope check_8cf4d2f42fa4_3.lead = .yes ∧
      e.subject check_8cf4d2f42fa4_3.lead = .yes ∧ frameMatches check_8cf4d2f42fa4_3 e = .yes ∧ e.excepted = .no ∧
      found check_8cf4d2f42fa4_3 e true = true ∧ found check_8cf4d2f42fa4_3 e false = false :=
  support_iff check_8cf4d2f42fa4_3 e
example : tests check_8cf4d2f42fa4_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第二十七条（节选）　职工大会或者职工代表大会讨论通过工资专项集体合同草案，应当由全体职工三分之二以上或者职工代表三分之二以上出席方为有效，并采取无记名投票表决方式，经全体职工过半数或者职工代表过半数同意通过。
明确要求的主语或事项与履行记录
-/
def check_99a20e2e8c05_27 : Rule :=
  ⟨"职工大会或者职工代表大会讨论通过工资专项集体合同草案，", .subject, "应当由全体职工三分之二以上或者职工代表三分之二以上出席方为有效，并采取无记名投票表决方式，经全体职工过半数或者职工代表过半数同意通过"⟩
theorem rule_99a20e2e8c05_27 (e : Evidence) :
    review check_99a20e2e8c05_27 e = .supports ↔ e.scope check_99a20e2e8c05_27.lead = .yes ∧
      e.subject check_99a20e2e8c05_27.lead = .yes ∧ frameMatches check_99a20e2e8c05_27 e = .yes ∧ e.excepted = .no ∧
      found check_99a20e2e8c05_27 e true = true ∧ found check_99a20e2e8c05_27 e false = false :=
  support_iff check_99a20e2e8c05_27 e
example : tests check_99a20e2e8c05_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第十条（节选）　企业申请保健用品注册，应当向企业所在地的设区的市食品药品监督管理部门提出申请，经设区的市食品药品监督管理部门初审，报省食品药品监督管理部门审批。
明确要求的主语或事项与履行记录
-/
def check_96f5d98f296a_10 : Rule :=
  ⟨"企业申请保健用品注册，", .subject, "应当向企业所在地的设区的市食品药品监督管理部门提出申请，经设区的市食品药品监督管理部门初审，报省食品药品监督管理部门审批"⟩
theorem rule_96f5d98f296a_10 (e : Evidence) :
    review check_96f5d98f296a_10 e = .supports ↔ e.scope check_96f5d98f296a_10.lead = .yes ∧
      e.subject check_96f5d98f296a_10.lead = .yes ∧ frameMatches check_96f5d98f296a_10 e = .yes ∧ e.excepted = .no ∧
      found check_96f5d98f296a_10 e true = true ∧ found check_96f5d98f296a_10 e false = false :=
  support_iff check_96f5d98f296a_10 e
example : tests check_96f5d98f296a_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第六十一条（节选）　新建、改建农村公路根据需要同步建设安全设施，已建成的农村公路应当按照安全、有效、经济、实用的原则，逐步完善安全设施。
明确要求的主语或事项与履行记录
-/
def check_d932bb9df816_61 : Rule :=
  ⟨"新建、改建农村公路根据需要同步建设安全设施，已建成的农村公路", .subject, "应当按照安全、有效、经济、实用的原则，逐步完善安全设施"⟩
theorem rule_d932bb9df816_61 (e : Evidence) :
    review check_d932bb9df816_61 e = .supports ↔ e.scope check_d932bb9df816_61.lead = .yes ∧
      e.subject check_d932bb9df816_61.lead = .yes ∧ frameMatches check_d932bb9df816_61 e = .yes ∧ e.excepted = .no ∧
      found check_d932bb9df816_61 e true = true ∧ found check_d932bb9df816_61 e false = false :=
  support_iff check_d932bb9df816_61 e
example : tests check_d932bb9df816_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第三十条（节选）　县级古树名木主管部门应当及时组织专家和技术人员现场调查、查明原因，采取措施救治和复壮，并录入档案。
明确要求的主语或事项与履行记录
-/
def check_b81869629ec6_30 : Rule :=
  ⟨"县级古树名木主管部门", .subject, "应当及时组织专家和技术人员现场调查、查明原因，采取措施救治和复壮，并录入档案"⟩
theorem rule_b81869629ec6_30 (e : Evidence) :
    review check_b81869629ec6_30 e = .supports ↔ e.scope check_b81869629ec6_30.lead = .yes ∧
      e.subject check_b81869629ec6_30.lead = .yes ∧ frameMatches check_b81869629ec6_30 e = .yes ∧ e.excepted = .no ∧
      found check_b81869629ec6_30 e true = true ∧ found check_b81869629ec6_30 e false = false :=
  support_iff check_b81869629ec6_30 e
example : tests check_b81869629ec6_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第十五条（节选）　西安市的总体规划、详细规划应当统筹考虑省级国家机关、国防建设的用地布局、空间安排和安全保密的需要。
明确要求的主语或事项与履行记录
-/
def check_ec7ce2025d74_15 : Rule :=
  ⟨"西安市的总体规划、详细规划", .subject, "应当统筹考虑省级国家机关、国防建设的用地布局、空间安排和安全保密的需要"⟩
theorem rule_ec7ce2025d74_15 (e : Evidence) :
    review check_ec7ce2025d74_15 e = .supports ↔ e.scope check_ec7ce2025d74_15.lead = .yes ∧
      e.subject check_ec7ce2025d74_15.lead = .yes ∧ frameMatches check_ec7ce2025d74_15 e = .yes ∧ e.excepted = .no ∧
      found check_ec7ce2025d74_15 e true = true ∧ found check_ec7ce2025d74_15 e false = false :=
  support_iff check_ec7ce2025d74_15 e
example : tests check_ec7ce2025d74_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第二十条（节选）　在天然林保护重点区域实施国防、能源、交通、水利等重大基础设施建设和战略性矿产资源勘查项目，应当依法进行环境影响评价，报省人民政府审定。
明确要求的主语或事项与履行记录
-/
def check_06f6b2a2872b_20 : Rule :=
  ⟨"在天然林保护重点区域实施国防、能源、交通、水利等重大基础设施建设和战略性矿产资源勘查项目，", .subject, "应当依法进行环境影响评价，报省人民政府审定"⟩
theorem rule_06f6b2a2872b_20 (e : Evidence) :
    review check_06f6b2a2872b_20 e = .supports ↔ e.scope check_06f6b2a2872b_20.lead = .yes ∧
      e.subject check_06f6b2a2872b_20.lead = .yes ∧ frameMatches check_06f6b2a2872b_20 e = .yes ∧ e.excepted = .no ∧
      found check_06f6b2a2872b_20 e true = true ∧ found check_06f6b2a2872b_20 e false = false :=
  support_iff check_06f6b2a2872b_20 e
example : tests check_06f6b2a2872b_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第七条（节选）　开展婚前医学检查的母婴保健服务机构应当分别设置男、女婚前医学检查室，配备常规检查和专科检查设备以及合格的男、女专职医师。
明确要求的主语或事项与履行记录
-/
def check_9bcc500c60e1_7 : Rule :=
  ⟨"开展婚前医学检查的母婴保健服务机构", .subject, "应当分别设置男、女婚前医学检查室，配备常规检查和专科检查设备以及合格的男、女专职医师"⟩
theorem rule_9bcc500c60e1_7 (e : Evidence) :
    review check_9bcc500c60e1_7 e = .supports ↔ e.scope check_9bcc500c60e1_7.lead = .yes ∧
      e.subject check_9bcc500c60e1_7.lead = .yes ∧ frameMatches check_9bcc500c60e1_7 e = .yes ∧ e.excepted = .no ∧
      found check_9bcc500c60e1_7 e true = true ∧ found check_9bcc500c60e1_7 e false = false :=
  support_iff check_9bcc500c60e1_7 e
example : tests check_9bcc500c60e1_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第八条（节选）　县级以上人民政府需要设置强制隔离戒毒场所、戒毒康复场所的，应当合理布局，报省人民政府批准，按照国家相关标准和规定建设。
明确要求的前件与履行记录
-/
def check_22c99d627fbe_8 : Rule :=
  ⟨"县级以上人民政府需要设置强制隔离戒毒场所、戒毒康复场所的，", .condition, "应当合理布局，报省人民政府批准，按照国家相关标准和规定建设"⟩
theorem rule_22c99d627fbe_8 (e : Evidence) :
    review check_22c99d627fbe_8 e = .supports ↔ e.scope check_22c99d627fbe_8.lead = .yes ∧
      e.subject check_22c99d627fbe_8.lead = .yes ∧ frameMatches check_22c99d627fbe_8 e = .yes ∧ e.excepted = .no ∧
      found check_22c99d627fbe_8 e true = true ∧ found check_22c99d627fbe_8 e false = false :=
  support_iff check_22c99d627fbe_8 e
example : tests check_22c99d627fbe_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第四十二条（节选）　对于强制隔离戒毒场所不具备收治条件的病残吸毒人员，公安机关应当送至开辟有病残吸毒人员收治专门区域的医疗机构收治。
明确要求的主语或事项与履行记录
-/
def check_22c99d627fbe_42 : Rule :=
  ⟨"对于强制隔离戒毒场所不具备收治条件的病残吸毒人员，公安机关", .subject, "应当送至开辟有病残吸毒人员收治专门区域的医疗机构收治"⟩
theorem rule_22c99d627fbe_42 (e : Evidence) :
    review check_22c99d627fbe_42 e = .supports ↔ e.scope check_22c99d627fbe_42.lead = .yes ∧
      e.subject check_22c99d627fbe_42.lead = .yes ∧ frameMatches check_22c99d627fbe_42 e = .yes ∧ e.excepted = .no ∧
      found check_22c99d627fbe_42 e true = true ∧ found check_22c99d627fbe_42 e false = false :=
  support_iff check_22c99d627fbe_42 e
example : tests check_22c99d627fbe_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第四十四条（节选）　公安机关、司法行政主管部门应当会同卫生健康行政主管部门，通过政府购买服务、鼓励强制隔离戒毒场所与医疗机构合作、指定医疗机构、派驻医护人员等形式，做好戒毒治疗工作。
明确要求的主语或事项与履行记录
-/
def check_22c99d627fbe_44 : Rule :=
  ⟨"公安机关、司法行政主管部门", .subject, "应当会同卫生健康行政主管部门，通过政府购买服务、鼓励强制隔离戒毒场所与医疗机构合作、指定医疗机构、派驻医护人员等形式，做好戒毒治疗工作"⟩
theorem rule_22c99d627fbe_44 (e : Evidence) :
    review check_22c99d627fbe_44 e = .supports ↔ e.scope check_22c99d627fbe_44.lead = .yes ∧
      e.subject check_22c99d627fbe_44.lead = .yes ∧ frameMatches check_22c99d627fbe_44 e = .yes ∧ e.excepted = .no ∧
      found check_22c99d627fbe_44 e true = true ∧ found check_22c99d627fbe_44 e false = false :=
  support_iff check_22c99d627fbe_44 e
example : tests check_22c99d627fbe_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第十四条（节选）　主要农作物品种和林木品种审定应当经过品种试验。
明确要求的主语或事项与履行记录
-/
def check_ca61f025824a_14 : Rule :=
  ⟨"主要农作物品种和林木品种审定", .subject, "应当经过品种试验"⟩
theorem rule_ca61f025824a_14 (e : Evidence) :
    review check_ca61f025824a_14 e = .supports ↔ e.scope check_ca61f025824a_14.lead = .yes ∧
      e.subject check_ca61f025824a_14.lead = .yes ∧ frameMatches check_ca61f025824a_14 e = .yes ∧ e.excepted = .no ∧
      found check_ca61f025824a_14 e true = true ∧ found check_ca61f025824a_14 e false = false :=
  support_iff check_ca61f025824a_14 e
example : tests check_ca61f025824a_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第二十条（节选）　〔应急预案制定要求〕制定应急预案应当进行风险隐患排查、风险源安全分析，明确具体的防范措施、处置程序和责任范围，进行必要的推演、专家评审，增强应急预案的科学性、针对性、实用性和操作性。
明确要求的主语或事项与履行记录
-/
def check_8aee92e0b832_20 : Rule :=
  ⟨"〔应急预案制定要求〕制定应急预案", .subject, "应当进行风险隐患排查、风险源安全分析，明确具体的防范措施、处置程序和责任范围，进行必要的推演、专家评审，增强应急预案的科学性、针对性、实用性和操作性"⟩
theorem rule_8aee92e0b832_20 (e : Evidence) :
    review check_8aee92e0b832_20 e = .supports ↔ e.scope check_8aee92e0b832_20.lead = .yes ∧
      e.subject check_8aee92e0b832_20.lead = .yes ∧ frameMatches check_8aee92e0b832_20 e = .yes ∧ e.excepted = .no ∧
      found check_8aee92e0b832_20 e true = true ∧ found check_8aee92e0b832_20 e false = false :=
  support_iff check_8aee92e0b832_20 e
example : tests check_8aee92e0b832_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第四十七条（节选）　〔救援管理〕参加应急救援工作的组织和个人应当服从履行统一领导职责或者组织处置突发事件的人民政府的统一指挥和安排，有序参加应急救援工作。
明确要求的主语或事项与履行记录
-/
def check_8aee92e0b832_47 : Rule :=
  ⟨"〔救援管理〕参加应急救援工作的组织和个人", .subject, "应当服从履行统一领导职责或者组织处置突发事件的人民政府的统一指挥和安排，有序参加应急救援工作"⟩
theorem rule_8aee92e0b832_47 (e : Evidence) :
    review check_8aee92e0b832_47 e = .supports ↔ e.scope check_8aee92e0b832_47.lead = .yes ∧
      e.subject check_8aee92e0b832_47.lead = .yes ∧ frameMatches check_8aee92e0b832_47 e = .yes ∧ e.excepted = .no ∧
      found check_8aee92e0b832_47 e true = true ∧ found check_8aee92e0b832_47 e false = false :=
  support_iff check_8aee92e0b832_47 e
example : tests check_8aee92e0b832_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第八十条（节选）　公安机关交通管理部门在交通事故处理和执法过程中，依法扣留的车辆应当妥善保管，因扣留车辆发生的保管费用由作出扣留决定的公安机关交通管理部门承担，并纳入政府财政预算予以保障。
明确要求的办理场合与履行记录
-/
def check_d4eb0b0ee6bd_80 : Rule :=
  ⟨"公安机关交通管理部门在交通事故处理和执法过程中，依法扣留的车辆", .event, "应当妥善保管，因扣留车辆发生的保管费用由作出扣留决定的公安机关交通管理部门承担，并纳入政府财政预算予以保障"⟩
theorem rule_d4eb0b0ee6bd_80 (e : Evidence) :
    review check_d4eb0b0ee6bd_80 e = .supports ↔ e.scope check_d4eb0b0ee6bd_80.lead = .yes ∧
      e.subject check_d4eb0b0ee6bd_80.lead = .yes ∧ frameMatches check_d4eb0b0ee6bd_80 e = .yes ∧ e.excepted = .no ∧
      found check_d4eb0b0ee6bd_80 e true = true ∧ found check_d4eb0b0ee6bd_80 e false = false :=
  support_iff check_d4eb0b0ee6bd_80 e
example : tests check_d4eb0b0ee6bd_80 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第二十四条（节选）　鼠药、灭鼠毒饵的包装上必须有明显警示标志。
明确要求的主语或事项与履行记录
-/
def check_ac633ebc2004_24 : Rule :=
  ⟨"鼠药、灭鼠毒饵的包装上", .subject, "必须有明显警示标志"⟩
theorem rule_ac633ebc2004_24 (e : Evidence) :
    review check_ac633ebc2004_24 e = .supports ↔ e.scope check_ac633ebc2004_24.lead = .yes ∧
      e.subject check_ac633ebc2004_24.lead = .yes ∧ frameMatches check_ac633ebc2004_24 e = .yes ∧ e.excepted = .no ∧
      found check_ac633ebc2004_24 e true = true ∧ found check_ac633ebc2004_24 e false = false :=
  support_iff check_ac633ebc2004_24 e
example : tests check_ac633ebc2004_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
