import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第十三条（节选）　省人民代表大会专门委员会、常务委员会工作委员会和办事机构根据常务委员会年度工作计划以及主任会议决定调整增加的事项，按照各自职责开展调查研究，深入了解有关情况，征求人民代表大会代表、有关方面和社会公众的意见，必要时可以邀请相关领域决策咨询专家参与，
同一记录可选事项核对
-/
def check_52d9ef2a5f71_13 : Rule :=
  ⟨"省人民代表大会专门委员会、常务委员会工作委员会和办事机构根据常务委员会年度工作计划以及主任会议决定调整增加的事项，按照各自职责开展调查研究，深入了解有关情况，征求人民代表大会代表、有关方面和社会公众的意见，必要时可以", true, .actInvite, "相关领域决策咨询专家参与"⟩
theorem rule_52d9ef2a5f71_13 (e : Evidence) :
    review check_52d9ef2a5f71_13 e = .matched ↔ backed check_52d9ef2a5f71_13 e :=
  matched_iff check_52d9ef2a5f71_13 e
example : tests check_52d9ef2a5f71_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第十五条（节选）　常务委员会会议审议议案、专项工作报告、法规案及修改情况的汇报或者审议结果的报告、执法检查报告、有关人员履职情况报告等以及审查报批法规时，常务委员会办公厅应当通知有关单位负责人到会听取意见，
同一记录办理事项核对
-/
def check_52d9ef2a5f71_15 : Rule :=
  ⟨"常务委员会会议审议议案、专项工作报告、法规案及修改情况的汇报或者审议结果的报告、执法检查报告、有关人员履职情况报告等以及审查报批法规时，常务委员会办公厅应当", false, .actNotify, "有关单位负责人到会听取意见"⟩
theorem rule_52d9ef2a5f71_15 (e : Evidence) :
    review check_52d9ef2a5f71_15 e = .matched ↔ backed check_52d9ef2a5f71_15 e :=
  matched_iff check_52d9ef2a5f71_15 e
example : tests check_52d9ef2a5f71_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第五十三条（节选）　常务委员会任命或者决定任命的国家工作人员，应当组织向宪法宣誓。
同一记录办理事项核对
-/
def check_52d9ef2a5f71_53 : Rule :=
  ⟨"常务委员会任命或者决定任命的国家工作人员，应当", false, .actOrganize, "向宪法宣誓"⟩
theorem rule_52d9ef2a5f71_53 (e : Evidence) :
    review check_52d9ef2a5f71_53 e = .matched ↔ backed check_52d9ef2a5f71_53 e :=
  matched_iff check_52d9ef2a5f71_53 e
example : tests check_52d9ef2a5f71_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第十六条（节选）　秘书处应当制定会议纪律，
同一记录办理事项核对
-/
def check_39dd36ea59f5_16 : Rule :=
  ⟨"秘书处应当", false, .actMake, "会议纪律"⟩
theorem rule_39dd36ea59f5_16 (e : Evidence) :
    review check_39dd36ea59f5_16 e = .matched ↔ backed check_39dd36ea59f5_16 e :=
  matched_iff check_39dd36ea59f5_16 e
example : tests check_39dd36ea59f5_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第二十二条（节选）　列入会议议程的议案，提案人和有关的专门委员会、常务委员会工作部门应当提供有关的资料。
同一记录办理事项核对
-/
def check_39dd36ea59f5_22 : Rule :=
  ⟨"列入会议议程的议案，提案人和有关的专门委员会、常务委员会工作部门应当", false, .actSupply, "有关的资料"⟩
theorem rule_39dd36ea59f5_22 (e : Evidence) :
    review check_39dd36ea59f5_22 e = .matched ↔ backed check_39dd36ea59f5_22 e :=
  matched_iff check_39dd36ea59f5_22 e
example : tests check_39dd36ea59f5_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第三十九条（节选）　省人民代表大会举行会议的时候，主席团、常务委员会或者十分之一以上代表书面联名，可以提出对常务委员会组成人员，
同一记录可选事项核对
-/
def check_39dd36ea59f5_39 : Rule :=
  ⟨"省人民代表大会举行会议的时候，主席团、常务委员会或者十分之一以上代表书面联名，可以", true, .actPropose, "对常务委员会组成人员"⟩
theorem rule_39dd36ea59f5_39 (e : Evidence) :
    review check_39dd36ea59f5_39 e = .matched ↔ backed check_39dd36ea59f5_39 e :=
  matched_iff check_39dd36ea59f5_39 e
example : tests check_39dd36ea59f5_39 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第二十三条（节选）　制定、调整政府指导价、政府定价，应当开展市场供求、社会承受能力调查，
同一记录办理事项核对
-/
def check_1a4f310e09fc_23 : Rule :=
  ⟨"制定、调整政府指导价、政府定价，应当", false, .actCarryOut, "市场供求、社会承受能力调查"⟩
theorem rule_1a4f310e09fc_23 (e : Evidence) :
    review check_1a4f310e09fc_23 e = .matched ↔ backed check_1a4f310e09fc_23 e :=
  matched_iff check_1a4f310e09fc_23 e
example : tests check_1a4f310e09fc_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第四十条（节选）　人力资源和社会保障行政部门做出一万元以上罚款决定的,应当告知用人单位有要求举行听证的权利。
同一记录办理事项核对
-/
def check_0abbfd823baa_40 : Rule :=
  ⟨"人力资源和社会保障行政部门做出一万元以上罚款决定的,应当", false, .actInform, "用人单位有要求举行听证的权利"⟩
theorem rule_0abbfd823baa_40 (e : Evidence) :
    review check_0abbfd823baa_40 e = .matched ↔ backed check_0abbfd823baa_40 e :=
  matched_iff check_0abbfd823baa_40 e
example : tests check_0abbfd823baa_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第四条（节选）　工资集体协商应当遵循合法、公开、平等、诚信的原则，
同一记录办理事项核对
-/
def check_99a20e2e8c05_4 : Rule :=
  ⟨"工资集体协商应当", false, .actFollow, "合法、公开、平等、诚信的原则"⟩
theorem rule_99a20e2e8c05_4 (e : Evidence) :
    review check_99a20e2e8c05_4 e = .matched ↔ backed check_99a20e2e8c05_4 e :=
  matched_iff check_99a20e2e8c05_4 e
example : tests check_99a20e2e8c05_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第四十三条（节选）　区域性行业性工资专项集体合同生效后，区域、行业内的企业可以开展本企业工资集体协商，
同一记录可选事项核对
-/
def check_99a20e2e8c05_43 : Rule :=
  ⟨"区域性行业性工资专项集体合同生效后，区域、行业内的企业可以", true, .actCarryOut, "本企业工资集体协商"⟩
theorem rule_99a20e2e8c05_43 (e : Evidence) :
    review check_99a20e2e8c05_43 e = .matched ↔ backed check_99a20e2e8c05_43 e :=
  matched_iff check_99a20e2e8c05_43 e
example : tests check_99a20e2e8c05_43 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第二十七条（节选）　〔公开主体〕企业应当建立厂务公开制度，
同一记录办理事项核对
-/
def check_e69b71c6de7d_27 : Rule :=
  ⟨"〔公开主体〕企业应当", false, .actBuild, "厂务公开制度"⟩
theorem rule_e69b71c6de7d_27 (e : Evidence) :
    review check_e69b71c6de7d_27 e = .matched ↔ backed check_e69b71c6de7d_27 e :=
  matched_iff check_e69b71c6de7d_27 e
example : tests check_e69b71c6de7d_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第七条（节选）　县级以上人民政府应当建立优化营商环境工作激励机制，
同一记录办理事项核对
-/
def check_7d5f79c19065_7 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuild, "优化营商环境工作激励机制"⟩
theorem rule_7d5f79c19065_7 (e : Evidence) :
    review check_7d5f79c19065_7 e = .matched ↔ backed check_7d5f79c19065_7 e :=
  matched_iff check_7d5f79c19065_7 e
example : tests check_7d5f79c19065_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门在招商引资工作中，应当建立全程跟踪服务机制，
同一记录办理事项核对
-/
def check_7d5f79c19065_43 : Rule :=
  ⟨"县级以上人民政府及其有关部门在招商引资工作中，应当", false, .actBuild, "全程跟踪服务机制"⟩
theorem rule_7d5f79c19065_43 (e : Evidence) :
    review check_7d5f79c19065_43 e = .matched ↔ backed check_7d5f79c19065_43 e :=
  matched_iff check_7d5f79c19065_43 e
example : tests check_7d5f79c19065_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第四条（节选）　〔遵循原则〕公共信用信息的征集、披露和使用，应当遵循合法、客观、公正、及时原则，
同一记录办理事项核对
-/
def check_dc5012fa6e24_4 : Rule :=
  ⟨"〔遵循原则〕公共信用信息的征集、披露和使用，应当", false, .actFollow, "合法、客观、公正、及时原则"⟩
theorem rule_dc5012fa6e24_4 (e : Evidence) :
    review check_dc5012fa6e24_4 e = .matched ↔ backed check_dc5012fa6e24_4 e :=
  matched_iff check_dc5012fa6e24_4 e
example : tests check_dc5012fa6e24_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第四十二条（节选）　县级人民政府对属于国务院《公路安全保护条例》第二十条规定的范围，应当设置禁止采砂区域标志，
同一记录办理事项核对
-/
def check_d932bb9df816_42 : Rule :=
  ⟨"县级人民政府对属于国务院《公路安全保护条例》第二十条规定的范围，应当", false, .actSetUp, "禁止采砂区域标志"⟩
theorem rule_d932bb9df816_42 (e : Evidence) :
    review check_d932bb9df816_42 e = .matched ↔ backed check_d932bb9df816_42 e :=
  matched_iff check_d932bb9df816_42 e
example : tests check_d932bb9df816_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第二十九条（节选）　县级以上人民政府应当安排农业机械化发展专项资金，
同一记录办理事项核对
-/
def check_711a5c838513_29 : Rule :=
  ⟨"县级以上人民政府应当", false, .actArrange, "农业机械化发展专项资金"⟩
theorem rule_711a5c838513_29 (e : Evidence) :
    review check_711a5c838513_29 e = .matched ↔ backed check_711a5c838513_29 e :=
  matched_iff check_711a5c838513_29 e
example : tests check_711a5c838513_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第四十一条（节选）　遇抢险救灾、突发事件等特殊情况时，出租汽车经营者应当执行县级以上人民政府下达的紧急运输任务，
同一记录办理事项核对
-/
def check_10a1aa0ae19d_41 : Rule :=
  ⟨"遇抢险救灾、突发事件等特殊情况时，出租汽车经营者应当", false, .actExecute, "县级以上人民政府下达的紧急运输任务"⟩
theorem rule_10a1aa0ae19d_41 (e : Evidence) :
    review check_10a1aa0ae19d_41 e = .matched ↔ backed check_10a1aa0ae19d_41 e :=
  matched_iff check_10a1aa0ae19d_41 e
example : tests check_10a1aa0ae19d_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第四条（节选）　劳动监察应当遵循公开与公正、专门监察与群众监督、教育与处罚相结合的原则。
同一记录办理事项核对
-/
def check_f5b1dab6d0c9_4 : Rule :=
  ⟨"劳动监察应当", false, .actFollow, "公开与公正、专门监察与群众监督、教育与处罚相结合的原则"⟩
theorem rule_f5b1dab6d0c9_4 (e : Evidence) :
    review check_f5b1dab6d0c9_4 e = .matched ↔ backed check_f5b1dab6d0c9_4 e :=
  matched_iff check_f5b1dab6d0c9_4 e
example : tests check_f5b1dab6d0c9_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第二十三条（节选）　劳动保障行政部门应当设置举报箱，
同一记录办理事项核对
-/
def check_f5b1dab6d0c9_23 : Rule :=
  ⟨"劳动保障行政部门应当", false, .actSetUp, "举报箱"⟩
theorem rule_f5b1dab6d0c9_23 (e : Evidence) :
    review check_f5b1dab6d0c9_23 e = .matched ↔ backed check_f5b1dab6d0c9_23 e :=
  matched_iff check_f5b1dab6d0c9_23 e
example : tests check_f5b1dab6d0c9_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第五十条（节选）　司法行政部门作出停业整顿、撤销登记、吊销《司法鉴定许可证》或者《司法鉴定人执业证》决定，应当告知当事人有要求举行听证的权利。
同一记录办理事项核对
-/
def check_081fce7e2528_50 : Rule :=
  ⟨"司法行政部门作出停业整顿、撤销登记、吊销《司法鉴定许可证》或者《司法鉴定人执业证》决定，应当", false, .actInform, "当事人有要求举行听证的权利"⟩
theorem rule_081fce7e2528_50 (e : Evidence) :
    review check_081fce7e2528_50 e = .matched ↔ backed check_081fce7e2528_50 e :=
  matched_iff check_081fce7e2528_50 e
example : tests check_081fce7e2528_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第六条（节选）　社会科学界联合会（以下简称社科联）应当组织开展哲学社会科学研究与学术交流、成果转化与决策咨询服务、传播与普及，
同一记录办理事项核对
-/
def check_e73d1826ba70_6 : Rule :=
  ⟨"社会科学界联合会（以下简称社科联）应当", false, .actOrganizeWork, "哲学社会科学研究与学术交流、成果转化与决策咨询服务、传播与普及"⟩
theorem rule_e73d1826ba70_6 (e : Evidence) :
    review check_e73d1826ba70_6 e = .matched ↔ backed check_e73d1826ba70_6 e :=
  matched_iff check_e73d1826ba70_6 e
example : tests check_e73d1826ba70_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第二十三条（节选）　哲学社会科学机构应当履行科研诚信工作主体责任，
同一记录办理事项核对
-/
def check_e73d1826ba70_23 : Rule :=
  ⟨"哲学社会科学机构应当", false, .actFulfill, "科研诚信工作主体责任"⟩
theorem rule_e73d1826ba70_23 (e : Evidence) :
    review check_e73d1826ba70_23 e = .matched ↔ backed check_e73d1826ba70_23 e :=
  matched_iff check_e73d1826ba70_23 e
example : tests check_e73d1826ba70_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第二十四条（节选）　各级人民政府应当安排必要的资金，
同一记录办理事项核对
-/
def check_6f3bf14badb0_24 : Rule :=
  ⟨"各级人民政府应当", false, .actArrange, "必要的资金"⟩
theorem rule_6f3bf14badb0_24 (e : Evidence) :
    review check_6f3bf14badb0_24 e = .matched ↔ backed check_6f3bf14badb0_24 e :=
  matched_iff check_6f3bf14badb0_24 e
example : tests check_6f3bf14badb0_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第二十九条（节选）　县级以上人民政府对有机易腐垃圾生化制肥、生活垃圾焚烧发电、建筑垃圾综合利用项目应当制定优惠扶持政策，
同一记录办理事项核对
-/
def check_6f3bf14badb0_29 : Rule :=
  ⟨"县级以上人民政府对有机易腐垃圾生化制肥、生活垃圾焚烧发电、建筑垃圾综合利用项目应当", false, .actMake, "优惠扶持政策"⟩
theorem rule_6f3bf14badb0_29 (e : Evidence) :
    review check_6f3bf14badb0_29 e = .matched ↔ backed check_6f3bf14badb0_29 e :=
  matched_iff check_6f3bf14badb0_29 e
example : tests check_6f3bf14badb0_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第十五条（节选）　国家建设项目主管部门、项目法人或者建设单位应当建立健全内部审计制度，
同一记录办理事项核对
-/
def check_17f1625481ff_15 : Rule :=
  ⟨"国家建设项目主管部门、项目法人或者建设单位应当", false, .actBuildAndImprove, "内部审计制度"⟩
theorem rule_17f1625481ff_15 (e : Evidence) :
    review check_17f1625481ff_15 e = .matched ↔ backed check_17f1625481ff_15 e :=
  matched_iff check_17f1625481ff_15 e
example : tests check_17f1625481ff_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第三条（节选）　土地使用者开发、利用、经营土地的活动，必须遵守国家法律、法规，
同一记录办理事项核对
-/
def check_550fe6edd2e0_3 : Rule :=
  ⟨"土地使用者开发、利用、经营土地的活动，必须", false, .actObserve, "国家法律、法规"⟩
theorem rule_550fe6edd2e0_3 (e : Evidence) :
    review check_550fe6edd2e0_3 e = .matched ↔ backed check_550fe6edd2e0_3 e :=
  matched_iff check_550fe6edd2e0_3 e
example : tests check_550fe6edd2e0_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第四条（节选）　地方立法应当遵循《中华人民共和国立法法》确立的立法基本原则，
同一记录办理事项核对
-/
def check_83bf6fcfef56_4 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》确立的立法基本原则"⟩
theorem rule_83bf6fcfef56_4 (e : Evidence) :
    review check_83bf6fcfef56_4 e = .matched ↔ backed check_83bf6fcfef56_4 e :=
  matched_iff check_83bf6fcfef56_4 e
example : tests check_83bf6fcfef56_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第十条（节选）　省人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当遵守《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定。
同一记录办理事项核对
-/
def check_83bf6fcfef56_10 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当", false, .actObserve, "《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定"⟩
theorem rule_83bf6fcfef56_10 (e : Evidence) :
    review check_83bf6fcfef56_10 e = .matched ↔ backed check_83bf6fcfef56_10 e :=
  matched_iff check_83bf6fcfef56_10 e
example : tests check_83bf6fcfef56_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第三十一条（节选）　专门委员会审议和工作委员会审查法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_83bf6fcfef56_31 : Rule :=
  ⟨"专门委员会审议和工作委员会审查法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_83bf6fcfef56_31 (e : Evidence) :
    review check_83bf6fcfef56_31 e = .matched ↔ backed check_83bf6fcfef56_31 e :=
  matched_iff check_83bf6fcfef56_31 e
example : tests check_83bf6fcfef56_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第九十二条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_83bf6fcfef56_92 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_83bf6fcfef56_92 (e : Evidence) :
    review check_83bf6fcfef56_92 e = .matched ↔ backed check_83bf6fcfef56_92 e :=
  matched_iff check_83bf6fcfef56_92 e
example : tests check_83bf6fcfef56_92 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第九条（节选）　编制国土空间详细规划，应当落实城市公共空间的用地，
同一记录办理事项核对
-/
def check_36bb073df22f_9 : Rule :=
  ⟨"编制国土空间详细规划，应当", false, .actImplement, "城市公共空间的用地"⟩
theorem rule_36bb073df22f_9 (e : Evidence) :
    review check_36bb073df22f_9 e = .matched ↔ backed check_36bb073df22f_9 e :=
  matched_iff check_36bb073df22f_9 e
example : tests check_36bb073df22f_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第十二条（节选）　城市的主要道路、公共交通换乘站、主要商业区和大型居住区的人行天桥和人行地下通道，应当配备无障碍设施，
同一记录办理事项核对
-/
def check_36bb073df22f_12 : Rule :=
  ⟨"城市的主要道路、公共交通换乘站、主要商业区和大型居住区的人行天桥和人行地下通道，应当", false, .actEquip, "无障碍设施"⟩
theorem rule_36bb073df22f_12 (e : Evidence) :
    review check_36bb073df22f_12 e = .matched ↔ backed check_36bb073df22f_12 e :=
  matched_iff check_36bb073df22f_12 e
example : tests check_36bb073df22f_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第二十九条（节选）　新建、改建、扩建和整治道路需迁移、改建地下管线的，道路建设单位应当通知有关地下管线产权、管理单位，
同一记录办理事项核对
-/
def check_9243aba48f93_29 : Rule :=
  ⟨"新建、改建、扩建和整治道路需迁移、改建地下管线的，道路建设单位应当", false, .actNotify, "有关地下管线产权、管理单位"⟩
theorem rule_9243aba48f93_29 (e : Evidence) :
    review check_9243aba48f93_29 e = .matched ↔ backed check_9243aba48f93_29 e :=
  matched_iff check_9243aba48f93_29 e
example : tests check_9243aba48f93_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第三十九条（节选）　从事环境卫生作业，应当遵守环境卫生作业规范，
同一记录办理事项核对
-/
def check_2e08932e9c88_39 : Rule :=
  ⟨"从事环境卫生作业，应当", false, .actObserve, "环境卫生作业规范"⟩
theorem rule_2e08932e9c88_39 (e : Evidence) :
    review check_2e08932e9c88_39 e = .matched ↔ backed check_2e08932e9c88_39 e :=
  matched_iff check_2e08932e9c88_39 e
example : tests check_2e08932e9c88_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第九条（节选）　城市管理综合执法主管部门应当建立多渠道的举报途径，
同一记录办理事项核对
-/
def check_472d861e4bd9_9 : Rule :=
  ⟨"城市管理综合执法主管部门应当", false, .actBuild, "多渠道的举报途径"⟩
theorem rule_472d861e4bd9_9 (e : Evidence) :
    review check_472d861e4bd9_9 e = .matched ↔ backed check_472d861e4bd9_9 e :=
  matched_iff check_472d861e4bd9_9 e
example : tests check_472d861e4bd9_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第十一条（节选）　自然人、法人和非法人组织从事与大数据相关活动，应当遵守法律、法规规定和社会公德，
同一记录办理事项核对
-/
def check_81c10b79a073_11 : Rule :=
  ⟨"自然人、法人和非法人组织从事与大数据相关活动，应当", false, .actObserve, "法律、法规规定和社会公德"⟩
theorem rule_81c10b79a073_11 (e : Evidence) :
    review check_81c10b79a073_11 e = .matched ↔ backed check_81c10b79a073_11 e :=
  matched_iff check_81c10b79a073_11 e
example : tests check_81c10b79a073_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第九条（节选）　各级人民政府及其主管部门和社会团体、学校、新闻媒体、群众性自治组织等单位，应当开展大气污染防治法律法规、科普知识宣传教育，
同一记录办理事项核对
-/
def check_580eaeaf8397_9 : Rule :=
  ⟨"各级人民政府及其主管部门和社会团体、学校、新闻媒体、群众性自治组织等单位，应当", false, .actCarryOut, "大气污染防治法律法规、科普知识宣传教育"⟩
theorem rule_580eaeaf8397_9 (e : Evidence) :
    review check_580eaeaf8397_9 e = .matched ↔ backed check_580eaeaf8397_9 e :=
  matched_iff check_580eaeaf8397_9 e
example : tests check_580eaeaf8397_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第六十一条（节选）　城市道路、广场等公共场所清扫保洁应当采取清扫车负压清洁，
同一记录办理事项核对
-/
def check_580eaeaf8397_61 : Rule :=
  ⟨"城市道路、广场等公共场所清扫保洁应当", false, .actTake, "清扫车负压清洁"⟩
theorem rule_580eaeaf8397_61 (e : Evidence) :
    review check_580eaeaf8397_61 e = .matched ↔ backed check_580eaeaf8397_61 e :=
  matched_iff check_580eaeaf8397_61 e
example : tests check_580eaeaf8397_61 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第十三条（节选）　编制天然林保护修复规划和实施方案时，起草部门应当组织专家论证，
同一记录办理事项核对
-/
def check_06f6b2a2872b_13 : Rule :=
  ⟨"编制天然林保护修复规划和实施方案时，起草部门应当", false, .actOrganize, "专家论证"⟩
theorem rule_06f6b2a2872b_13 (e : Evidence) :
    review check_06f6b2a2872b_13 e = .matched ↔ backed check_06f6b2a2872b_13 e :=
  matched_iff check_06f6b2a2872b_13 e
example : tests check_06f6b2a2872b_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第十六条（节选）　天然林的保护修复应当遵循天然林演替规律和发育阶段，
同一记录办理事项核对
-/
def check_06f6b2a2872b_16 : Rule :=
  ⟨"天然林的保护修复应当", false, .actFollow, "天然林演替规律和发育阶段"⟩
theorem rule_06f6b2a2872b_16 (e : Evidence) :
    review check_06f6b2a2872b_16 e = .matched ↔ backed check_06f6b2a2872b_16 e :=
  matched_iff check_06f6b2a2872b_16 e
example : tests check_06f6b2a2872b_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第八条（节选）　各级人民政府及有关部门、生产经营单位应当采取多种形式普及安全生产法律、法规和安全生产知识，
同一记录办理事项核对
-/
def check_a97f9804cb12_8 : Rule :=
  ⟨"各级人民政府及有关部门、生产经营单位应当", false, .actTake, "多种形式普及安全生产法律、法规和安全生产知识"⟩
theorem rule_a97f9804cb12_8 (e : Evidence) :
    review check_a97f9804cb12_8 e = .matched ↔ backed check_a97f9804cb12_8 e :=
  matched_iff check_a97f9804cb12_8 e
example : tests check_a97f9804cb12_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第十条（节选）　生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当听取工会的意见。
同一记录办理事项核对
-/
def check_a97f9804cb12_10 : Rule :=
  ⟨"生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当", false, .actHear, "工会的意见"⟩
theorem rule_a97f9804cb12_10 (e : Evidence) :
    review check_a97f9804cb12_10 e = .matched ↔ backed check_a97f9804cb12_10 e :=
  matched_iff check_a97f9804cb12_10 e
example : tests check_a97f9804cb12_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第十条（节选）　适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当提出申请并附有关证明，
同一记录办理事项核对
-/
def check_d267e6151080_10 : Rule :=
  ⟨"适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当", false, .actPropose, "申请并附有关证明"⟩
theorem rule_d267e6151080_10 (e : Evidence) :
    review check_d267e6151080_10 e = .matched ↔ backed check_d267e6151080_10 e :=
  matched_iff check_d267e6151080_10 e
example : tests check_d267e6151080_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第十四条（节选）　禁止用人单位招用应当接受义务教育的适龄儿童、少年。
同一记录办理事项核对
-/
def check_d267e6151080_14 : Rule :=
  ⟨"禁止用人单位招用应当", false, .actUndergo, "义务教育的适龄儿童、少年"⟩
theorem rule_d267e6151080_14 (e : Evidence) :
    review check_d267e6151080_14 e = .matched ↔ backed check_d267e6151080_14 e :=
  matched_iff check_d267e6151080_14 e
example : tests check_d267e6151080_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第三十二条（节选）　教师应当遵守教师职业道德规范，
同一记录办理事项核对
-/
def check_d267e6151080_32 : Rule :=
  ⟨"教师应当", false, .actObserve, "教师职业道德规范"⟩
theorem rule_d267e6151080_32 (e : Evidence) :
    review check_d267e6151080_32 e = .matched ↔ backed check_d267e6151080_32 e :=
  matched_iff check_d267e6151080_32 e
example : tests check_d267e6151080_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第十八条（节选）　任何单位和个人在农村推广农业技术，应当接受推广地区县级以上农业技术推广行政部门的监督管理。
同一记录办理事项核对
-/
def check_62363bf19671_18 : Rule :=
  ⟨"任何单位和个人在农村推广农业技术，应当", false, .actUndergo, "推广地区县级以上农业技术推广行政部门的监督管理"⟩
theorem rule_62363bf19671_18 (e : Evidence) :
    review check_62363bf19671_18 e = .matched ↔ backed check_62363bf19671_18 e :=
  matched_iff check_62363bf19671_18 e
example : tests check_62363bf19671_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第三十一条（节选）　设区的市、县（市、区）人民政府应当组织有关部门，
同一记录办理事项核对
-/
def check_1882bff3fd14_31 : Rule :=
  ⟨"设区的市、县（市、区）人民政府应当", false, .actOrganize, "有关部门"⟩
theorem rule_1882bff3fd14_31 (e : Evidence) :
    review check_1882bff3fd14_31 e = .matched ↔ backed check_1882bff3fd14_31 e :=
  matched_iff check_1882bff3fd14_31 e
example : tests check_1882bff3fd14_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第九条（节选）　有关机关制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_14f4b20b85f3_9 : Rule :=
  ⟨"有关机关制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_14f4b20b85f3_9 (e : Evidence) :
    review check_14f4b20b85f3_9 e = .matched ↔ backed check_14f4b20b85f3_9 e :=
  matched_iff check_14f4b20b85f3_9 e
example : tests check_14f4b20b85f3_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第十六条（节选）　行业组织应当建立健全行业规范，
同一记录办理事项核对
-/
def check_ede803ddb212_16 : Rule :=
  ⟨"行业组织应当", false, .actBuildAndImprove, "行业规范"⟩
theorem rule_ede803ddb212_16 (e : Evidence) :
    review check_ede803ddb212_16 e = .matched ↔ backed check_ede803ddb212_16 e :=
  matched_iff check_ede803ddb212_16 e
example : tests check_ede803ddb212_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第二十三条（节选）　学校、幼儿园和托育机构应当开展家庭教育指导，
同一记录办理事项核对
-/
def check_22c5cd8c48b6_23 : Rule :=
  ⟨"学校、幼儿园和托育机构应当", false, .actCarryOut, "家庭教育指导"⟩
theorem rule_22c5cd8c48b6_23 (e : Evidence) :
    review check_22c5cd8c48b6_23 e = .matched ↔ backed check_22c5cd8c48b6_23 e :=
  matched_iff check_22c5cd8c48b6_23 e
example : tests check_22c5cd8c48b6_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第四十五条（节选）　符合法律援助条件的残疾人申请法律援助、办理公证时，法律援助机构应当提供法律援助服务，
同一记录办理事项核对
-/
def check_bed25dc007e5_45 : Rule :=
  ⟨"符合法律援助条件的残疾人申请法律援助、办理公证时，法律援助机构应当", false, .actSupply, "法律援助服务"⟩
theorem rule_bed25dc007e5_45 (e : Evidence) :
    review check_bed25dc007e5_45 e = .matched ↔ backed check_bed25dc007e5_45 e :=
  matched_iff check_bed25dc007e5_45 e
example : tests check_bed25dc007e5_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第五十条（节选）　县级以上人民政府对符合规定条件的残疾人家庭住宅的无障碍环境改造应当提供资助，
同一记录办理事项核对
-/
def check_bed25dc007e5_50 : Rule :=
  ⟨"县级以上人民政府对符合规定条件的残疾人家庭住宅的无障碍环境改造应当", false, .actSupply, "资助"⟩
theorem rule_bed25dc007e5_50 (e : Evidence) :
    review check_bed25dc007e5_50 e = .matched ↔ backed check_bed25dc007e5_50 e :=
  matched_iff check_bed25dc007e5_50 e
example : tests check_bed25dc007e5_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第十六条（节选）　国家机关、事业单位、国有企业与民营经济组织开展合作的，应当遵循平等、自愿、公平、诚信的原则，
同一记录办理事项核对
-/
def check_5824505e4a11_16 : Rule :=
  ⟨"国家机关、事业单位、国有企业与民营经济组织开展合作的，应当", false, .actFollow, "平等、自愿、公平、诚信的原则"⟩
theorem rule_5824505e4a11_16 (e : Evidence) :
    review check_5824505e4a11_16 e = .matched ↔ backed check_5824505e4a11_16 e :=
  matched_iff check_5824505e4a11_16 e
example : tests check_5824505e4a11_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第十八条（节选）　水力发电站的建设单位和个人或者经营单位和个人应当执行经批准的防御洪水方案，
同一记录办理事项核对
-/
def check_c8ac1cd755d4_18 : Rule :=
  ⟨"水力发电站的建设单位和个人或者经营单位和个人应当", false, .actExecute, "经批准的防御洪水方案"⟩
theorem rule_c8ac1cd755d4_18 (e : Evidence) :
    review check_c8ac1cd755d4_18 e = .matched ↔ backed check_c8ac1cd755d4_18 e :=
  matched_iff check_c8ac1cd755d4_18 e
example : tests check_c8ac1cd755d4_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第五十条（节选）　水行政主管部门对个人处以五千元以上罚款，对单位处以五万元以上罚款，以及吊销取水许可证的，实施处罚的机关应当告知当事人有要求举行听证的权利。
同一记录办理事项核对
-/
def check_c8ac1cd755d4_50 : Rule :=
  ⟨"水行政主管部门对个人处以五千元以上罚款，对单位处以五万元以上罚款，以及吊销取水许可证的，实施处罚的机关应当", false, .actInform, "当事人有要求举行听证的权利"⟩
theorem rule_c8ac1cd755d4_50 (e : Evidence) :
    review check_c8ac1cd755d4_50 e = .matched ↔ backed check_c8ac1cd755d4_50 e :=
  matched_iff check_c8ac1cd755d4_50 e
example : tests check_c8ac1cd755d4_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第十七条（节选）　广播电视、新闻出版、互联网信息服务提供者等应当开展常态化禁毒宣传教育，
同一记录办理事项核对
-/
def check_22c99d627fbe_17 : Rule :=
  ⟨"广播电视、新闻出版、互联网信息服务提供者等应当", false, .actCarryOut, "常态化禁毒宣传教育"⟩
theorem rule_22c99d627fbe_17 (e : Evidence) :
    review check_22c99d627fbe_17 e = .matched ↔ backed check_22c99d627fbe_17 e :=
  matched_iff check_22c99d627fbe_17 e
example : tests check_22c99d627fbe_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第三十六条（节选）　县级以上农业农村、林业行政主管部门依照《中华人民共和国种子法》及本办法的规定，对当事人作出三万元以上罚款或者吊销种子生产经营许可证的行政处罚决定，应当告知当事人有要求举行听证的权利。
同一记录办理事项核对
-/
def check_ca61f025824a_36 : Rule :=
  ⟨"县级以上农业农村、林业行政主管部门依照《中华人民共和国种子法》及本办法的规定，对当事人作出三万元以上罚款或者吊销种子生产经营许可证的行政处罚决定，应当", false, .actInform, "当事人有要求举行听证的权利"⟩
theorem rule_ca61f025824a_36 (e : Evidence) :
    review check_ca61f025824a_36 e = .matched ↔ backed check_ca61f025824a_36 e :=
  matched_iff check_ca61f025824a_36 e
example : tests check_ca61f025824a_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第四十五条（节选）　〔应急信息发布〕履行统一领导职责或者组织处置突发事件的人民政府应当组织相关部门和专家，
同一记录办理事项核对
-/
def check_8aee92e0b832_45 : Rule :=
  ⟨"〔应急信息发布〕履行统一领导职责或者组织处置突发事件的人民政府应当", false, .actOrganize, "相关部门和专家"⟩
theorem rule_8aee92e0b832_45 (e : Evidence) :
    review check_8aee92e0b832_45 e = .matched ↔ backed check_8aee92e0b832_45 e :=
  matched_iff check_8aee92e0b832_45 e
example : tests check_8aee92e0b832_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第二十一条（节选）　承储政府粮食储备的企业或者其他组织应当建立健全内部管理制度，
同一记录办理事项核对
-/
def check_835ba899f1a9_21 : Rule :=
  ⟨"承储政府粮食储备的企业或者其他组织应当", false, .actBuildAndImprove, "内部管理制度"⟩
theorem rule_835ba899f1a9_21 (e : Evidence) :
    review check_835ba899f1a9_21 e = .matched ↔ backed check_835ba899f1a9_21 e :=
  matched_iff check_835ba899f1a9_21 e
example : tests check_835ba899f1a9_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第二十八条（节选）　县级以上红十字会应当开展多种形式的群众性宣传活动，
同一记录办理事项核对
-/
def check_16098ed68b90_28 : Rule :=
  ⟨"县级以上红十字会应当", false, .actCarryOut, "多种形式的群众性宣传活动"⟩
theorem rule_16098ed68b90_28 (e : Evidence) :
    review check_16098ed68b90_28 e = .matched ↔ backed check_16098ed68b90_28 e :=
  matched_iff check_16098ed68b90_28 e
example : tests check_16098ed68b90_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第三十条（节选）　农村集体经济组织的其他收益，应当安排一定比例资金用于本村老龄事业。
同一记录办理事项核对
-/
def check_d8db80da7842_30 : Rule :=
  ⟨"农村集体经济组织的其他收益，应当", false, .actArrange, "一定比例资金用于本村老龄事业"⟩
theorem rule_d8db80da7842_30 (e : Evidence) :
    review check_d8db80da7842_30 e = .matched ↔ backed check_d8db80da7842_30 e :=
  matched_iff check_d8db80da7842_30 e
example : tests check_d8db80da7842_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第二十条（节选）　当地人民政府及其林业、农业农村、水利等有关部门应当提供技术指导。
同一记录办理事项核对
-/
def check_b330a62c6896_20 : Rule :=
  ⟨"当地人民政府及其林业、农业农村、水利等有关部门应当", false, .actSupply, "技术指导"⟩
theorem rule_b330a62c6896_20 (e : Evidence) :
    review check_b330a62c6896_20 e = .matched ↔ backed check_b330a62c6896_20 e :=
  matched_iff check_b330a62c6896_20 e
example : tests check_b330a62c6896_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第二十八条（节选）　黄河、汉江、渭河、三门峡库区等沿岸设区的市、县（市、区）水行政主管部门应当设立洪水监测断面，
同一记录办理事项核对
-/
def check_0fe6b905fee2_28 : Rule :=
  ⟨"黄河、汉江、渭河、三门峡库区等沿岸设区的市、县（市、区）水行政主管部门应当", false, .actCreate, "洪水监测断面"⟩
theorem rule_0fe6b905fee2_28 (e : Evidence) :
    review check_0fe6b905fee2_28 e = .matched ↔ backed check_0fe6b905fee2_28 e :=
  matched_iff check_0fe6b905fee2_28 e
example : tests check_0fe6b905fee2_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第三十七条（节选）　工程建设、监理、设计和施工单位必须接受质量监督机构的监督。
同一记录办理事项核对
-/
def check_0fe6b905fee2_37 : Rule :=
  ⟨"工程建设、监理、设计和施工单位必须", false, .actUndergo, "质量监督机构的监督"⟩
theorem rule_0fe6b905fee2_37 (e : Evidence) :
    review check_0fe6b905fee2_37 e = .matched ↔ backed check_0fe6b905fee2_37 e :=
  matched_iff check_0fe6b905fee2_37 e
example : tests check_0fe6b905fee2_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第四条（节选）　公民在行使集会、游行、示威的权利的时候，必须遵守宪法和法律，
同一记录办理事项核对
-/
def check_a67d45cffd37_4 : Rule :=
  ⟨"公民在行使集会、游行、示威的权利的时候，必须", false, .actObserve, "宪法和法律"⟩
theorem rule_a67d45cffd37_4 (e : Evidence) :
    review check_a67d45cffd37_4 e = .matched ↔ backed check_a67d45cffd37_4 e :=
  matched_iff check_a67d45cffd37_4 e
example : tests check_a67d45cffd37_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第二条（节选）　开展预防未成年人犯罪工作，应当遵循未成年人身心发展规律，
同一记录办理事项核对
-/
def check_77f92a76a749_2 : Rule :=
  ⟨"开展预防未成年人犯罪工作，应当", false, .actFollow, "未成年人身心发展规律"⟩
theorem rule_77f92a76a749_2 (e : Evidence) :
    review check_77f92a76a749_2 e = .matched ↔ backed check_77f92a76a749_2 e :=
  matched_iff check_77f92a76a749_2 e
example : tests check_77f92a76a749_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第十一条（节选）　建设单位在与勘察、设计、施工、监理、检测等单位签订的合同中，应当明确约定双方的工程质量和安全生产责任。
同一记录办理事项核对
-/
def check_942a65b11222_11 : Rule :=
  ⟨"建设单位在与勘察、设计、施工、监理、检测等单位签订的合同中，应当", false, .actSpecify, "约定双方的工程质量和安全生产责任"⟩
theorem rule_942a65b11222_11 (e : Evidence) :
    review check_942a65b11222_11 e = .matched ↔ backed check_942a65b11222_11 e :=
  matched_iff check_942a65b11222_11 e
example : tests check_942a65b11222_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第四十二条（节选）　省无线电主管部门或者其派出机构作出吊销许可证，以及对个人作出两万元以上、对单位作出五万元以上罚款或者没收与罚款数额相当的违法所得、非法财物的行政处罚决定之前，应当告知当事人有要求举行听证的权利。
同一记录办理事项核对
-/
def check_7b73e7fdc556_42 : Rule :=
  ⟨"省无线电主管部门或者其派出机构作出吊销许可证，以及对个人作出两万元以上、对单位作出五万元以上罚款或者没收与罚款数额相当的违法所得、非法财物的行政处罚决定之前，应当", false, .actInform, "当事人有要求举行听证的权利"⟩
theorem rule_7b73e7fdc556_42 (e : Evidence) :
    review check_7b73e7fdc556_42 e = .matched ↔ backed check_7b73e7fdc556_42 e :=
  matched_iff check_7b73e7fdc556_42 e
example : tests check_7b73e7fdc556_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第十七条（节选）　各级机关应当落实节约优先的方针，
同一记录办理事项核对
-/
def check_c400b3f14503_17 : Rule :=
  ⟨"各级机关应当", false, .actImplement, "节约优先的方针"⟩
theorem rule_c400b3f14503_17 (e : Evidence) :
    review check_c400b3f14503_17 e = .matched ↔ backed check_c400b3f14503_17 e :=
  matched_iff check_c400b3f14503_17 e
example : tests check_c400b3f14503_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第十一条（节选）　对不依法履行职责的村民选举委员会成员，乡镇村民委员会换届选举工作指导小组或者本村五分之一以上有选举权的村民可以提出免职建议。
同一记录可选事项核对
-/
def check_9aa1d2537adf_11 : Rule :=
  ⟨"对不依法履行职责的村民选举委员会成员，乡镇村民委员会换届选举工作指导小组或者本村五分之一以上有选举权的村民可以", true, .actPropose, "免职建议"⟩
theorem rule_9aa1d2537adf_11 (e : Evidence) :
    review check_9aa1d2537adf_11 e = .matched ↔ backed check_9aa1d2537adf_11 e :=
  matched_iff check_9aa1d2537adf_11 e
example : tests check_9aa1d2537adf_11 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第二十四条（节选）　〔无记名投票〕选举实行无记名投票，选举会场应当设立秘密写票处和代写处。
同一记录办理事项核对
-/
def check_9aa1d2537adf_24 : Rule :=
  ⟨"〔无记名投票〕选举实行无记名投票，选举会场应当", false, .actCreate, "秘密写票处和代写处"⟩
theorem rule_9aa1d2537adf_24 (e : Evidence) :
    review check_9aa1d2537adf_24 e = .matched ↔ backed check_9aa1d2537adf_24 e :=
  matched_iff check_9aa1d2537adf_24 e
example : tests check_9aa1d2537adf_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第四十一条（节选）　县级以上标准化行政主管部门、有关主管部门应当建立投诉举报制度，
同一记录办理事项核对
-/
def check_68fd06760ad0_41 : Rule :=
  ⟨"县级以上标准化行政主管部门、有关主管部门应当", false, .actBuild, "投诉举报制度"⟩
theorem rule_68fd06760ad0_41 (e : Evidence) :
    review check_68fd06760ad0_41 e = .matched ↔ backed check_68fd06760ad0_41 e :=
  matched_iff check_68fd06760ad0_41 e
example : tests check_68fd06760ad0_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第二十条（节选）　该协议、合同终止时，档案原件归中方所有，外方可以保存复制件。
同一记录可选事项核对
-/
def check_39788490fa08_20 : Rule :=
  ⟨"该协议、合同终止时，档案原件归中方所有，外方可以", true, .actSave, "复制件"⟩
theorem rule_39788490fa08_20 (e : Evidence) :
    review check_39788490fa08_20 e = .matched ↔ backed check_39788490fa08_20 e :=
  matched_iff check_39788490fa08_20 e
example : tests check_39788490fa08_20 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第三十九条（节选）　县级以上人民政府应当安排建筑节能资金，
同一记录办理事项核对
-/
def check_60dc079f50f2_39 : Rule :=
  ⟨"县级以上人民政府应当", false, .actArrange, "建筑节能资金"⟩
theorem rule_60dc079f50f2_39 (e : Evidence) :
    review check_60dc079f50f2_39 e = .matched ↔ backed check_60dc079f50f2_39 e :=
  matched_iff check_60dc079f50f2_39 e
example : tests check_60dc079f50f2_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第二十八条（节选）　从事气象探测、预报、服务和气象灾害防御、气候资源开发利用、气象科学技术研究及其相关活动的组织和个人，应当接受气象主管机构的指导、监督和行业管理。
同一记录办理事项核对
-/
def check_b8f78d49542e_28 : Rule :=
  ⟨"从事气象探测、预报、服务和气象灾害防御、气候资源开发利用、气象科学技术研究及其相关活动的组织和个人，应当", false, .actUndergo, "气象主管机构的指导、监督和行业管理"⟩
theorem rule_b8f78d49542e_28 (e : Evidence) :
    review check_b8f78d49542e_28 e = .matched ↔ backed check_b8f78d49542e_28 e :=
  matched_iff check_b8f78d49542e_28 e
example : tests check_b8f78d49542e_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第十九条（节选）　县级以上气象主管机构应当建立气象通信和数据传输通道，
同一记录办理事项核对
-/
def check_12e4d23439a2_19 : Rule :=
  ⟨"县级以上气象主管机构应当", false, .actBuild, "气象通信和数据传输通道"⟩
theorem rule_12e4d23439a2_19 (e : Evidence) :
    review check_12e4d23439a2_19 e = .matched ↔ backed check_12e4d23439a2_19 e :=
  matched_iff check_12e4d23439a2_19 e
example : tests check_12e4d23439a2_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第三十三条（节选）　县级人民政府应当建立气象灾害预警队伍，
同一记录办理事项核对
-/
def check_12e4d23439a2_33 : Rule :=
  ⟨"县级人民政府应当", false, .actBuild, "气象灾害预警队伍"⟩
theorem rule_12e4d23439a2_33 (e : Evidence) :
    review check_12e4d23439a2_33 e = .matched ↔ backed check_12e4d23439a2_33 e :=
  matched_iff check_12e4d23439a2_33 e
example : tests check_12e4d23439a2_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第二十三条（节选）　依法应当编制水土保持方案的生产建设项目，
同一记录办理事项核对
-/
def check_882d21ad74e2_23 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目"⟩
theorem rule_882d21ad74e2_23 (e : Evidence) :
    review check_882d21ad74e2_23 e = .matched ↔ backed check_882d21ad74e2_23 e :=
  matched_iff check_882d21ad74e2_23 e
example : tests check_882d21ad74e2_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第十二条（节选）　专用水文测站和其他从事水文活动的单位，应当接受水文机构的业务指导和行业管理。
同一记录办理事项核对
-/
def check_8b6c80f213af_12 : Rule :=
  ⟨"专用水文测站和其他从事水文活动的单位，应当", false, .actUndergo, "水文机构的业务指导和行业管理"⟩
theorem rule_8b6c80f213af_12 (e : Evidence) :
    review check_8b6c80f213af_12 e = .matched ↔ backed check_8b6c80f213af_12 e :=
  matched_iff check_8b6c80f213af_12 e
example : tests check_8b6c80f213af_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第三条（节选）　水路交通事业的发展应当遵循统筹规划、科学利用、协调发展、保护环境，
同一记录办理事项核对
-/
def check_6a6d80b280cc_3 : Rule :=
  ⟨"水路交通事业的发展应当", false, .actFollow, "统筹规划、科学利用、协调发展、保护环境"⟩
theorem rule_6a6d80b280cc_3 (e : Evidence) :
    review check_6a6d80b280cc_3 e = .matched ↔ backed check_6a6d80b280cc_3 e :=
  matched_iff check_6a6d80b280cc_3 e
example : tests check_6a6d80b280cc_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第七条（节选）　一切有接受法制教育能力的公民，都应当接受法制宣传教育，
同一记录办理事项核对
-/
def check_c5a4f7aee71e_7 : Rule :=
  ⟨"一切有接受法制教育能力的公民，都应当", false, .actUndergo, "法制宣传教育"⟩
theorem rule_c5a4f7aee71e_7 (e : Evidence) :
    review check_c5a4f7aee71e_7 e = .matched ↔ backed check_c5a4f7aee71e_7 e :=
  matched_iff check_c5a4f7aee71e_7 e
example : tests check_c5a4f7aee71e_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第二十五条（节选）　县级以上测绘地理信息主管部门建设基础地理信息公共服务平台应当执行国家和省统一的技术标准和数据格式，
同一记录办理事项核对
-/
def check_089c427b2d2f_25 : Rule :=
  ⟨"县级以上测绘地理信息主管部门建设基础地理信息公共服务平台应当", false, .actExecute, "国家和省统一的技术标准和数据格式"⟩
theorem rule_089c427b2d2f_25 (e : Evidence) :
    review check_089c427b2d2f_25 e = .matched ↔ backed check_089c427b2d2f_25 e :=
  matched_iff check_089c427b2d2f_25 e
example : tests check_089c427b2d2f_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第三条（节选）　渭河流域生态保护和高质量发展应当遵循黄河流域生态保护和高质量发展的要求，
同一记录办理事项核对
-/
def check_872bf1468634_3 : Rule :=
  ⟨"渭河流域生态保护和高质量发展应当", false, .actFollow, "黄河流域生态保护和高质量发展的要求"⟩
theorem rule_872bf1468634_3 (e : Evidence) :
    review check_872bf1468634_3 e = .matched ↔ backed check_872bf1468634_3 e :=
  matched_iff check_872bf1468634_3 e
example : tests check_872bf1468634_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第三十七条（节选）　在渭河流域与取用水相关的水利规划、水利工程项目，需开展水资源论证的相关规划，办理取水许可的非水利建设项目应当开展节水评价，
同一记录办理事项核对
-/
def check_872bf1468634_37 : Rule :=
  ⟨"在渭河流域与取用水相关的水利规划、水利工程项目，需开展水资源论证的相关规划，办理取水许可的非水利建设项目应当", false, .actCarryOut, "节水评价"⟩
theorem rule_872bf1468634_37 (e : Evidence) :
    review check_872bf1468634_37 e = .matched ↔ backed check_872bf1468634_37 e :=
  matched_iff check_872bf1468634_37 e
example : tests check_872bf1468634_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第四十四条（节选）　渭河流域地下水开发利用应当落实地下水取水总量控制和水位控制制度。
同一记录办理事项核对
-/
def check_872bf1468634_44 : Rule :=
  ⟨"渭河流域地下水开发利用应当", false, .actImplement, "地下水取水总量控制和水位控制制度"⟩
theorem rule_872bf1468634_44 (e : Evidence) :
    review check_872bf1468634_44 e = .matched ↔ backed check_872bf1468634_44 e :=
  matched_iff check_872bf1468634_44 e
example : tests check_872bf1468634_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第二十一条（节选）　一切单位和个人都应当执行爱国卫生制度，
同一记录办理事项核对
-/
def check_ac633ebc2004_21 : Rule :=
  ⟨"一切单位和个人都应当", false, .actExecute, "爱国卫生制度"⟩
theorem rule_ac633ebc2004_21 (e : Evidence) :
    review check_ac633ebc2004_21 e = .matched ↔ backed check_ac633ebc2004_21 e :=
  matched_iff check_ac633ebc2004_21 e
example : tests check_ac633ebc2004_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第十九条（节选）　建设单位在申请商品房预售许可证和办理所有权初始登记时，应当提供物业服务用房面积和位置，
同一记录办理事项核对
-/
def check_8fbd45f5ed53_19 : Rule :=
  ⟨"建设单位在申请商品房预售许可证和办理所有权初始登记时，应当", false, .actSupply, "物业服务用房面积和位置"⟩
theorem rule_8fbd45f5ed53_19 (e : Evidence) :
    review check_8fbd45f5ed53_19 e = .matched ↔ backed check_8fbd45f5ed53_19 e :=
  matched_iff check_8fbd45f5ed53_19 e
example : tests check_8fbd45f5ed53_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第二十九条（节选）　利用石峁遗址拍摄电影、电视、广告和其他音像资料或者举办大型活动的，拍摄单位或者举办者应当制定符合石峁遗址管理机构要求的文物和环境保护方案。
同一记录办理事项核对
-/
def check_e26d9d33de57_29 : Rule :=
  ⟨"利用石峁遗址拍摄电影、电视、广告和其他音像资料或者举办大型活动的，拍摄单位或者举办者应当", false, .actMake, "符合石峁遗址管理机构要求的文物和环境保护方案"⟩
theorem rule_e26d9d33de57_29 (e : Evidence) :
    review check_e26d9d33de57_29 e = .matched ↔ backed check_e26d9d33de57_29 e :=
  matched_iff check_e26d9d33de57_29 e
example : tests check_e26d9d33de57_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第三十一条（节选）　失信惩戒措施清单，应当明确失信惩戒的具体事项、实施依据、实施对象、实施手段、实施主体、实施期限等内容，
同一记录办理事项核对
-/
def check_4f2315f8572f_31 : Rule :=
  ⟨"失信惩戒措施清单，应当", false, .actSpecify, "失信惩戒的具体事项、实施依据、实施对象、实施手段、实施主体、实施期限等内容"⟩
theorem rule_4f2315f8572f_31 (e : Evidence) :
    review check_4f2315f8572f_31 e = .matched ↔ backed check_4f2315f8572f_31 e :=
  matched_iff check_4f2315f8572f_31 e
example : tests check_4f2315f8572f_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第十五条（节选）　省人民政府应当设置保护标志和界碑，
同一记录办理事项核对
-/
def check_b8971c3d0208_15 : Rule :=
  ⟨"省人民政府应当", false, .actSetUp, "保护标志和界碑"⟩
theorem rule_b8971c3d0208_15 (e : Evidence) :
    review check_b8971c3d0208_15 e = .matched ↔ backed check_b8971c3d0208_15 e :=
  matched_iff check_b8971c3d0208_15 e
example : tests check_b8971c3d0208_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第三十一条（节选）　司法机关或者行政执法部门，在查处违法犯罪案件过程中依法查获、没收的与秦始皇陵有关的文物，应当登记造册，
同一记录办理事项核对
-/
def check_b8971c3d0208_31 : Rule :=
  ⟨"司法机关或者行政执法部门，在查处违法犯罪案件过程中依法查获、没收的与秦始皇陵有关的文物，应当", false, .actRegister, "造册"⟩
theorem rule_b8971c3d0208_31 (e : Evidence) :
    review check_b8971c3d0208_31 e = .matched ↔ backed check_b8971c3d0208_31 e :=
  matched_iff check_b8971c3d0208_31 e
example : tests check_b8971c3d0208_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第七条（节选）　广播电台、电视台、报刊、网络等媒体应当开展秦腔艺术宣传报道，
同一记录办理事项核对
-/
def check_e4bf013a2fbe_7 : Rule :=
  ⟨"广播电台、电视台、报刊、网络等媒体应当", false, .actCarryOut, "秦腔艺术宣传报道"⟩
theorem rule_e4bf013a2fbe_7 (e : Evidence) :
    review check_e4bf013a2fbe_7 e = .matched ↔ backed check_e4bf013a2fbe_7 e :=
  matched_iff check_e4bf013a2fbe_7 e
example : tests check_e4bf013a2fbe_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第二十三条（节选）　秦腔院团、戏曲职业院校、研究机构应当遵循秦腔艺术发展规律，
同一记录办理事项核对
-/
def check_e4bf013a2fbe_23 : Rule :=
  ⟨"秦腔院团、戏曲职业院校、研究机构应当", false, .actFollow, "秦腔艺术发展规律"⟩
theorem rule_e4bf013a2fbe_23 (e : Evidence) :
    review check_e4bf013a2fbe_23 e = .matched ↔ backed check_e4bf013a2fbe_23 e :=
  matched_iff check_e4bf013a2fbe_23 e
example : tests check_e4bf013a2fbe_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第六十八条（节选）　对单位做出一万元以上罚款，对个人做出一千元以上罚款或者做出停业整顿、吊销有关许可证行政处罚决定的，应当告知当事人有要求举行听证的权利。
同一记录办理事项核对
-/
def check_cd25b39cb4e5_68 : Rule :=
  ⟨"对单位做出一万元以上罚款，对个人做出一千元以上罚款或者做出停业整顿、吊销有关许可证行政处罚决定的，应当", false, .actInform, "当事人有要求举行听证的权利"⟩
theorem rule_cd25b39cb4e5_68 (e : Evidence) :
    review check_cd25b39cb4e5_68 e = .matched ↔ backed check_cd25b39cb4e5_68 e :=
  matched_iff check_cd25b39cb4e5_68 e
example : tests check_cd25b39cb4e5_68 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第十六条（节选）　其他有关单位和人员应当配合行政执法监督工作。
同一记录办理事项核对
-/
def check_7a14496b584e_16 : Rule :=
  ⟨"其他有关单位和人员应当", false, .actAssist, "行政执法监督工作"⟩
theorem rule_7a14496b584e_16 (e : Evidence) :
    review check_7a14496b584e_16 e = .matched ↔ backed check_7a14496b584e_16 e :=
  matched_iff check_7a14496b584e_16 e
example : tests check_7a14496b584e_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第八条（节选）　辅警招聘应当遵循公开、平等、竞争、择优的原则，
同一记录办理事项核对
-/
def check_e4fbd3fe73ca_8 : Rule :=
  ⟨"辅警招聘应当", false, .actFollow, "公开、平等、竞争、择优的原则"⟩
theorem rule_e4fbd3fe73ca_8 (e : Evidence) :
    review check_e4fbd3fe73ca_8 e = .matched ↔ backed check_e4fbd3fe73ca_8 e :=
  matched_iff check_e4fbd3fe73ca_8 e
example : tests check_e4fbd3fe73ca_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第十四条（节选）　质量检验机构可以设立代表处、办事处等形式的分支机构，
同一记录可选事项核对
-/
def check_de5a51cdc7f9_14 : Rule :=
  ⟨"质量检验机构可以", true, .actCreate, "代表处、办事处等形式的分支机构"⟩
theorem rule_de5a51cdc7f9_14 (e : Evidence) :
    review check_de5a51cdc7f9_14 e = .matched ↔ backed check_de5a51cdc7f9_14 e :=
  matched_iff check_de5a51cdc7f9_14 e
example : tests check_de5a51cdc7f9_14 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第四十五条（节选）　特定时期经国务院邮政管理部门批准，省邮政管理部门可以公布国家禁止寄递物品之外的禁寄物品名录。
同一记录可选事项核对
-/
def check_1dd78c77459d_45 : Rule :=
  ⟨"特定时期经国务院邮政管理部门批准，省邮政管理部门可以", true, .actPublish, "国家禁止寄递物品之外的禁寄物品名录"⟩
theorem rule_1dd78c77459d_45 (e : Evidence) :
    review check_1dd78c77459d_45 e = .matched ↔ backed check_1dd78c77459d_45 e :=
  matched_iff check_1dd78c77459d_45 e
example : tests check_1dd78c77459d_45 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .matched, .unused] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第四十五条（节选）　建设工程产权人、使用人也可以申请对建设工程抗震性能进行鉴定。
同一记录可选事项核对
-/
def check_0e4ea36d8450_45 : Rule :=
  ⟨"建设工程产权人、使用人也可以", true, .actApplyFor, "对建设工程抗震性能进行鉴定"⟩
theorem rule_0e4ea36d8450_45 (e : Evidence) :
    review check_0e4ea36d8450_45 e = .matched ↔ backed check_0e4ea36d8450_45 e :=
  matched_iff check_0e4ea36d8450_45 e
example : tests check_0e4ea36d8450_45 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第七十五条（节选）　单位和个人对防震减灾活动中的违法行为，提出控告、检举和举报，受理控告、检举和举报的人民政府或者有关部门应当调查核实，
同一记录办理事项核对
-/
def check_0e4ea36d8450_75 : Rule :=
  ⟨"单位和个人对防震减灾活动中的违法行为，提出控告、检举和举报，受理控告、检举和举报的人民政府或者有关部门应当", false, .actInvestigate, "核实"⟩
theorem rule_0e4ea36d8450_75 (e : Evidence) :
    review check_0e4ea36d8450_75 e = .matched ↔ backed check_0e4ea36d8450_75 e :=
  matched_iff check_0e4ea36d8450_75 e
example : tests check_0e4ea36d8450_75 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第五十五条（节选）　县级以上人民代表大会常务委员会应当监督本级人民政府及其有关部门，
同一记录办理事项核对
-/
def check_6fa6cdae210a_55 : Rule :=
  ⟨"县级以上人民代表大会常务委员会应当", false, .actOversee, "本级人民政府及其有关部门"⟩
theorem rule_6fa6cdae210a_55 (e : Evidence) :
    review check_6fa6cdae210a_55 e = .matched ↔ backed check_6fa6cdae210a_55 e :=
  matched_iff check_6fa6cdae210a_55 e
example : tests check_6fa6cdae210a_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第二十九条（节选）　风景名胜区管理机构依据国务院《风景名胜区条例》规定，对个人处以五千元以上，对单位处以五万元以上罚款的，应当告知当事人有要求举行听证的权利。
同一记录办理事项核对
-/
def check_d47ff023e80b_29 : Rule :=
  ⟨"风景名胜区管理机构依据国务院《风景名胜区条例》规定，对个人处以五千元以上，对单位处以五万元以上罚款的，应当", false, .actInform, "当事人有要求举行听证的权利"⟩
theorem rule_d47ff023e80b_29 (e : Evidence) :
    review check_d47ff023e80b_29 e = .matched ↔ backed check_d47ff023e80b_29 e :=
  matched_iff check_d47ff023e80b_29 e
example : tests check_d47ff023e80b_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第二十三条（节选）　县级以上人民政府对偏远山区、相对贫困地区，可以采取运费补贴、直接补贴等措施，
同一记录可选事项核对
-/
def check_3dbf31db2e1d_23 : Rule :=
  ⟨"县级以上人民政府对偏远山区、相对贫困地区，可以", true, .actTake, "运费补贴、直接补贴等措施"⟩
theorem rule_3dbf31db2e1d_23 (e : Evidence) :
    review check_3dbf31db2e1d_23 e = .matched ↔ backed check_3dbf31db2e1d_23 e :=
  matched_iff check_3dbf31db2e1d_23 e
example : tests check_3dbf31db2e1d_23 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第二十条（节选）　经认定的高新技术产业发展项目和高新技术企业，自认定之日起享受国家和本省的优惠政策，并可以申请国家和本省专项资金。
同一记录可选事项核对
-/
def check_28b65dc24aef_20 : Rule :=
  ⟨"经认定的高新技术产业发展项目和高新技术企业，自认定之日起享受国家和本省的优惠政策，并可以", true, .actApplyFor, "国家和本省专项资金"⟩
theorem rule_28b65dc24aef_20 (e : Evidence) :
    review check_28b65dc24aef_20 e = .matched ↔ backed check_28b65dc24aef_20 e :=
  matched_iff check_28b65dc24aef_20 e
example : tests check_28b65dc24aef_20 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
