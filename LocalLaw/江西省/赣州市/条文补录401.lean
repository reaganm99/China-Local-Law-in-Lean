import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第十三条（节选）　市人民政府文物主管部门发现有保护价值的赣南客家围屋未申报的，应当告知县级人民政府进行申报。
条件义务
-/
def check_c6344acd3aa4_13 : Clause := .duty "市人民政府文物主管部门发现有保护价值的赣南客家围屋未申报的" "" "告知县级人民政府进行申报"
theorem rule_c6344acd3aa4_13 (f : Key → Fact) :
    evaluate check_c6344acd3aa4_13 f = .opposed ↔ Opposed check_c6344acd3aa4_13 f :=
  opposed_iff _ _
example : probes check_c6344acd3aa4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第九条（节选）　未履行相应审批程序的，不得擅自开发脐橙果园。
条件禁止
-/
def check_b5b0f644db03_9 : Clause := .ban "未履行相应审批程序的" "" "擅自开发脐橙果园"
theorem rule_b5b0f644db03_9 (f : Key → Fact) :
    evaluate check_b5b0f644db03_9 f = .opposed ↔ Opposed check_b5b0f644db03_9 f :=
  opposed_iff _ _
example : probes check_b5b0f644db03_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第十七条（节选）　销售脐橙苗木的，应当与购买者订立合同。
条件义务
-/
def check_b5b0f644db03_17 : Clause := .duty "销售脐橙苗木的" "" "与购买者订立合同"
theorem rule_b5b0f644db03_17 (f : Key → Fact) :
    evaluate check_b5b0f644db03_17 f = .opposed ↔ Opposed check_b5b0f644db03_17 f :=
  opposed_iff _ _
example : probes check_b5b0f644db03_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第十七条（节选）　代表因病或者其他特殊原因不能出席的，应当向秘书处书面请假。
条件义务
-/
def check_f0f6c9e5c15a_17 : Clause := .duty "代表因病或者其他特殊原因不能出席的" "" "向秘书处书面请假"
theorem rule_f0f6c9e5c15a_17 (f : Key → Fact) :
    evaluate check_f0f6c9e5c15a_17 f = .opposed ↔ Opposed check_f0f6c9e5c15a_17 f :=
  opposed_iff _ _
example : probes check_f0f6c9e5c15a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第十九条（节选）　需要向会议和代表发送材料的，应当由秘书处统一办理。
条件义务
-/
def check_f0f6c9e5c15a_19 : Clause := .duty "需要向会议和代表发送材料的" "" "由秘书处统一办理"
theorem rule_f0f6c9e5c15a_19 (f : Key → Fact) :
    evaluate check_f0f6c9e5c15a_19 f = .opposed ↔ Opposed check_f0f6c9e5c15a_19 f :=
  opposed_iff _ _
example : probes check_f0f6c9e5c15a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第三十六条（节选）　市人民政府发展改革、财政主管部门应当就市人民代表大会财政经济委员会所提出的意见进行研究，并就采纳情况作出说明。
并列义务
-/
def check_f0f6c9e5c15a_36 : Clause := .both "市人民政府发展改革、财政主管部门" "就市人民代表大会财政经济委员会所提出的意见进行研究" "就采纳情况作出说明"
theorem rule_f0f6c9e5c15a_36 (f : Key → Fact) :
    evaluate check_f0f6c9e5c15a_36 f = .opposed ↔ Opposed check_f0f6c9e5c15a_36 f :=
  opposed_iff _ _
example : probes check_f0f6c9e5c15a_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第六十条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_f0f6c9e5c15a_60 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_f0f6c9e5c15a_60 (f : Key → Fact) :
    evaluate check_f0f6c9e5c15a_60 f = .opposed ↔ Opposed check_f0f6c9e5c15a_60 f :=
  opposed_iff _ _
example : probes check_f0f6c9e5c15a_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第六十三条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_f0f6c9e5c15a_63 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_f0f6c9e5c15a_63 (f : Key → Fact) :
    evaluate check_f0f6c9e5c15a_63 f = .opposed ↔ Opposed check_f0f6c9e5c15a_63 f :=
  opposed_iff _ _
example : probes check_f0f6c9e5c15a_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第四条（节选）　确需调整重点管理区范围的，县级以上人民政府应当征求公众意见后确定并向社会公布。
条件义务
-/
def check_49e04f2055dd_4 : Clause := .duty "确需调整重点管理区范围的" "县级以上人民政府" "征求公众意见后确定并向社会公布"
theorem rule_49e04f2055dd_4 (f : Key → Fact) :
    evaluate check_49e04f2055dd_4 f = .opposed ↔ Opposed check_49e04f2055dd_4 f :=
  opposed_iff _ _
example : probes check_49e04f2055dd_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文节选
第八条（节选）　公共停车场、专用停车场等设置新能源汽车充电设施的，应当符合相关强制性标准。
条件义务
-/
def check_c3134cfab60c_8 : Clause := .duty "公共停车场、专用停车场等设置新能源汽车充电设施的" "" "符合相关强制性标准"
theorem rule_c3134cfab60c_8 (f : Key → Fact) :
    evaluate check_c3134cfab60c_8 f = .opposed ↔ Opposed check_c3134cfab60c_8 f :=
  opposed_iff _ _
example : probes check_c3134cfab60c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第十三条（节选）　信息发生变化的，应当及时向公安机关交通管理部门备案。
条件义务
-/
def check_ea365291c51e_13 : Clause := .duty "信息发生变化的" "" "及时向公安机关交通管理部门备案"
theorem rule_ea365291c51e_13 (f : Key → Fact) :
    evaluate check_ea365291c51e_13 f = .opposed ↔ Opposed check_ea365291c51e_13 f :=
  opposed_iff _ _
example : probes check_ea365291c51e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第十八条（节选）　需要在限制通行道路上临时通行的，车辆所有人或者管理人应当向公安机关交通管理部门申请办理临时通行手续。
条件义务
-/
def check_ea365291c51e_18 : Clause := .duty "需要在限制通行道路上临时通行的" "车辆所有人或者管理人" "向公安机关交通管理部门申请办理临时通行手续"
theorem rule_ea365291c51e_18 (f : Key → Fact) :
    evaluate check_ea365291c51e_18 f = .opposed ↔ Opposed check_ea365291c51e_18 f :=
  opposed_iff _ _
example : probes check_ea365291c51e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第三十二条（节选）　见义勇为人员因见义勇为导致诉讼或者仲裁需要法律援助的，法律援助机构应当提供法律援助。
条件义务
-/
def check_f0eecf66679a_32 : Clause := .duty "见义勇为人员因见义勇为导致诉讼或者仲裁需要法律援助的" "法律援助机构" "提供法律援助"
theorem rule_f0eecf66679a_32 (f : Key → Fact) :
    evaluate check_f0eecf66679a_32 f = .opposed ↔ Opposed check_f0eecf66679a_32 f :=
  opposed_iff _ _
example : probes check_f0eecf66679a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第十九条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当采取水土保持措施进行治理。
条件义务
-/
def check_184970c0b804_19 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "采取水土保持措施进行治理"
theorem rule_184970c0b804_19 (f : Key → Fact) :
    evaluate check_184970c0b804_19 f = .opposed ↔ Opposed check_184970c0b804_19 f :=
  opposed_iff _ _
example : probes check_184970c0b804_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第二十一条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当进行治理。
条件义务
-/
def check_184970c0b804_21 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "进行治理"
theorem rule_184970c0b804_21 (f : Key → Fact) :
    evaluate check_184970c0b804_21 f = .opposed ↔ Opposed check_184970c0b804_21 f :=
  opposed_iff _ _
example : probes check_184970c0b804_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第十一条（节选）　从事燃气经营活动的，应当依法取得燃气经营许可证。
条件义务
-/
def check_0193af348d4b_11 : Clause := .duty "从事燃气经营活动的" "" "依法取得燃气经营许可证"
theorem rule_0193af348d4b_11 (f : Key → Fact) :
    evaluate check_0193af348d4b_11 f = .opposed ↔ Opposed check_0193af348d4b_11 f :=
  opposed_iff _ _
example : probes check_0193af348d4b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第三十一条（节选）　建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营者共同制定燃气设施保护方案。
条件义务
-/
def check_0193af348d4b_31 : Clause := .duty "建设工程施工范围内有地下燃气管线等重要燃气设施的" "建设单位" "会同施工单位与管道燃气经营者共同制定燃气设施保护方案"
theorem rule_0193af348d4b_31 (f : Key → Fact) :
    evaluate check_0193af348d4b_31 f = .opposed ↔ Opposed check_0193af348d4b_31 f :=
  opposed_iff _ _
example : probes check_0193af348d4b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第三十二条（节选）　瓶装燃气经营者应当建立气瓶充装信息追溯系统、视频监控系统，并接入市、县（市、区）人民政府燃气主管部门、市场监管部门建立的瓶装燃气信息监管平台。
并列义务
-/
def check_0193af348d4b_32 : Clause := .both "瓶装燃气经营者" "建立气瓶充装信息追溯系统、视频监控系统" "接入市、县（市、区）人民政府燃气主管部门、市场监管部门建立的瓶装燃气信息监管平台"
theorem rule_0193af348d4b_32 (f : Key → Fact) :
    evaluate check_0193af348d4b_32 f = .opposed ↔ Opposed check_0193af348d4b_32 f :=
  opposed_iff _ _
example : probes check_0193af348d4b_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第三十三条（节选）　市、县（市、区）人民政府燃气主管部门应当会同有关部门制定燃气安全事故应急预案，并报本级人民政府批准。
并列义务
-/
def check_0193af348d4b_33 : Clause := .both "市、县（市、区）人民政府燃气主管部门" "会同有关部门制定燃气安全事故应急预案" "报本级人民政府批准"
theorem rule_0193af348d4b_33 (f : Key → Fact) :
    evaluate check_0193af348d4b_33 f = .opposed ↔ Opposed check_0193af348d4b_33 f :=
  opposed_iff _ _
example : probes check_0193af348d4b_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第二十八条（节选）　经调解达成协议的，行政复议机关应当制作行政复议调解书。
条件义务
-/
def check_12aaa2da370d_28 : Clause := .duty "经调解达成协议的" "行政复议机关" "制作行政复议调解书"
theorem rule_12aaa2da370d_28 (f : Key → Fact) :
    evaluate check_12aaa2da370d_28 f = .opposed ↔ Opposed check_12aaa2da370d_28 f :=
  opposed_iff _ _
example : probes check_12aaa2da370d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第二十九条（节选）　当事人拒绝调解或者调解不成的，行政机关应当及时作出裁决。
条件义务
-/
def check_12aaa2da370d_29 : Clause := .duty "当事人拒绝调解或者调解不成的" "行政机关" "及时作出裁决"
theorem rule_12aaa2da370d_29 (f : Key → Fact) :
    evaluate check_12aaa2da370d_29 f = .opposed ↔ Opposed check_12aaa2da370d_29 f :=
  opposed_iff _ _
example : probes check_12aaa2da370d_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第三十一条（节选）　调解不成的，应当及时作出裁决。
条件义务
-/
def check_12aaa2da370d_31 : Clause := .duty "调解不成的" "" "及时作出裁决"
theorem rule_12aaa2da370d_31 (f : Key → Fact) :
    evaluate check_12aaa2da370d_31 f = .opposed ↔ Opposed check_12aaa2da370d_31 f :=
  opposed_iff _ _
example : probes check_12aaa2da370d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第三十五条（节选）　当事人申请更换调解员的，调解组织应当及时予以更换。
条件义务
-/
def check_12aaa2da370d_35 : Clause := .duty "当事人申请更换调解员的" "调解组织" "及时予以更换"
theorem rule_12aaa2da370d_35 (f : Key → Fact) :
    evaluate check_12aaa2da370d_35 f = .opposed ↔ Opposed check_12aaa2da370d_35 f :=
  opposed_iff _ _
example : probes check_12aaa2da370d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第十六条（节选）　单位与其签订科技成果转化协议的，应当依法公示。
条件义务
-/
def check_ebc53005dcdc_16 : Clause := .duty "单位与其签订科技成果转化协议的" "" "依法公示"
theorem rule_ebc53005dcdc_16 (f : Key → Fact) :
    evaluate check_ebc53005dcdc_16 f = .opposed ↔ Opposed check_ebc53005dcdc_16 f :=
  opposed_iff _ _
example : probes check_ebc53005dcdc_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第十七条（节选）　未规定、也未约定的，应当按照国家和省有关规定给予完成、转化职务科技成果做出重要贡献的人员奖励和报酬。
条件义务
-/
def check_ebc53005dcdc_17 : Clause := .duty "未规定、也未约定的" "" "按照国家和省有关规定给予完成、转化职务科技成果做出重要贡献的人员奖励和报酬"
theorem rule_ebc53005dcdc_17 (f : Key → Fact) :
    evaluate check_ebc53005dcdc_17 f = .opposed ↔ Opposed check_ebc53005dcdc_17 f :=
  opposed_iff _ _
example : probes check_ebc53005dcdc_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第十四条（节选）　不能按时完成的，应当向常务委员会主任会议作出书面报告。
条件义务
-/
def check_b2672f70f034_14 : Clause := .duty "不能按时完成的" "" "向常务委员会主任会议作出书面报告"
theorem rule_b2672f70f034_14 (f : Key → Fact) :
    evaluate check_b2672f70f034_14 f = .opposed ↔ Opposed check_b2672f70f034_14 f :=
  opposed_iff _ _
example : probes check_b2672f70f034_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第三十一条（节选）　常务委员会主任会议决定不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_b2672f70f034_31 : Clause := .duty "常务委员会主任会议决定不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_b2672f70f034_31 (f : Key → Fact) :
    evaluate check_b2672f70f034_31 f = .opposed ↔ Opposed check_b2672f70f034_31 f :=
  opposed_iff _ _
example : probes check_b2672f70f034_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第三十八条（节选）　对有关专门委员会或者常务委员会有关工作机构的审议或者审查意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_b2672f70f034_38 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的审议或者审查意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_b2672f70f034_38 (f : Key → Fact) :
    evaluate check_b2672f70f034_38 f = .opposed ↔ Opposed check_b2672f70f034_38 f :=
  opposed_iff _ _
example : probes check_b2672f70f034_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第六十二条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_b2672f70f034_62 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_b2672f70f034_62 (f : Key → Fact) :
    evaluate check_b2672f70f034_62 f = .opposed ↔ Opposed check_b2672f70f034_62 f :=
  opposed_iff _ _
example : probes check_b2672f70f034_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第十三条（节选）　市、县级人民政府应当在饮用水水源保护区、准保护区的边界设立明确的地理界标和明显的警示标志，并在一级保护区周边人员活动频繁地段设置隔离防护设施、安装视频监控设备。
并列义务
-/
def check_a65a7667c67c_13 : Clause := .both "市、县级人民政府" "在饮用水水源保护区、准保护区的边界设立明确的地理界标和明显的警示标志" "在一级保护区周边人员活动频繁地段设置隔离防护设施、安装视频监控设备"
theorem rule_a65a7667c67c_13 (f : Key → Fact) :
    evaluate check_a65a7667c67c_13 f = .opposed ↔ Opposed check_a65a7667c67c_13 f :=
  opposed_iff _ _
example : probes check_a65a7667c67c_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
