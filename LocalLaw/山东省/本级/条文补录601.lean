import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第十二条（节选）　确因工作需要不能参加脱产、半脱产学习的，应当完成规定的学分。
分句条件义务
-/
def check_b2caf5d37421_12 : Branch := ⟨.d, "确因工作需要不能参加脱产、半脱产学习的", "", "完成规定的学分", ""⟩
theorem rule_b2caf5d37421_12 (e) :
    evaluate check_b2caf5d37421_12 e = .opposed ↔ Violated check_b2caf5d37421_12 e :=
  conflict_iff _ _
example : tests check_b2caf5d37421_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第二十一条（节选）　给当事人造成经济损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_b2caf5d37421_21 : Branch := ⟨.d, "给当事人造成经济损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_b2caf5d37421_21 (e) :
    evaluate check_b2caf5d37421_21 e = .opposed ↔ Violated check_b2caf5d37421_21 e :=
  conflict_iff _ _
example : tests check_b2caf5d37421_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第十五条（节选）　任何单位或者个人不得侵犯他人专利权，不得假冒专利。
两项禁止
-/
def check_e0c05f06098e_15 : Branch := ⟨.bb, "", "任何单位或者个人", "侵犯他人专利权", "假冒专利"⟩
theorem rule_e0c05f06098e_15 (e) :
    evaluate check_e0c05f06098e_15 e = .opposed ↔ Violated check_e0c05f06098e_15 e :=
  conflict_iff _ _
example : tests check_e0c05f06098e_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第五十二条（节选）　涉及企业搬迁的，当地人民政府及其有关部门应当协调解决资金、建设用地、生产经营配套设施等问题。
分句条件义务
-/
def check_6e5a65df1ffb_52 : Branch := ⟨.d, "涉及企业搬迁的", "当地人民政府及其有关部门", "协调解决资金、建设用地、生产经营配套设施等问题", ""⟩
theorem rule_6e5a65df1ffb_52 (e) :
    evaluate check_6e5a65df1ffb_52 e = .opposed ↔ Violated check_6e5a65df1ffb_52 e :=
  conflict_iff _ _
example : tests check_6e5a65df1ffb_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第十三条（节选）　未领取的，学校应当及时通知到适龄儿童、少年父母或者其他法定监护人。
分句条件义务
-/
def check_98ff8c4e68c3_13 : Branch := ⟨.d, "未领取的", "学校", "及时通知到适龄儿童、少年父母或者其他法定监护人", ""⟩
theorem rule_98ff8c4e68c3_13 (e) :
    evaluate check_98ff8c4e68c3_13 e = .opposed ↔ Violated check_98ff8c4e68c3_13 e :=
  conflict_iff _ _
example : tests check_98ff8c4e68c3_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第十七条（节选）　自行实施义务教育的，应当按照规定将招生情况、办学条件、师资配备、经费保障、课程设置和教学计划等，报县级以上人民政府教育行政部门批准。
分句条件义务
-/
def check_98ff8c4e68c3_17 : Branch := ⟨.d, "自行实施义务教育的", "", "按照规定将招生情况、办学条件、师资配备、经费保障、课程设置和教学计划等，报县级以上人民政府教育行政部门批准", ""⟩
theorem rule_98ff8c4e68c3_17 (e) :
    evaluate check_98ff8c4e68c3_17 e = .opposed ↔ Violated check_98ff8c4e68c3_17 e :=
  conflict_iff _ _
example : tests check_98ff8c4e68c3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第二十九条（节选）　未经省人民政府教育行政部门批准，不得设立实验班。
分句条件禁止
-/
def check_98ff8c4e68c3_29 : Branch := ⟨.b, "未经省人民政府教育行政部门批准", "", "设立实验班", ""⟩
theorem rule_98ff8c4e68c3_29 (e) :
    evaluate check_98ff8c4e68c3_29 e = .opposed ↔ Violated check_98ff8c4e68c3_29 e :=
  conflict_iff _ _
example : tests check_98ff8c4e68c3_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第三十二条（节选）　发生交通堵塞时，公安机关交通管理部门应当做好交通疏导。
分句条件义务
-/
def check_98ff8c4e68c3_32 : Branch := ⟨.d, "发生交通堵塞时", "公安机关交通管理部门", "做好交通疏导", ""⟩
theorem rule_98ff8c4e68c3_32 (e) :
    evaluate check_98ff8c4e68c3_32 e = .opposed ↔ Violated check_98ff8c4e68c3_32 e :=
  conflict_iff _ _
example : tests check_98ff8c4e68c3_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第二十二条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_f76d631a3164_22 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_f76d631a3164_22 (e) :
    evaluate check_f76d631a3164_22 e = .opposed ↔ Violated check_f76d631a3164_22 e :=
  conflict_iff _ _
example : tests check_f76d631a3164_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第十九条（节选）　任何单位不得擅自设立考核评比项目对乡镇人民政府进行排名通报，不得擅自对乡镇人民政府承担配合责任的事项进行考核。
两项禁止
-/
def check_4b1bbe0b176b_19 : Branch := ⟨.bb, "", "任何单位", "擅自设立考核评比项目对乡镇人民政府进行排名通报", "擅自对乡镇人民政府承担配合责任的事项进行考核"⟩
theorem rule_4b1bbe0b176b_19 (e) :
    evaluate check_4b1bbe0b176b_19 e = .opposed ↔ Violated check_4b1bbe0b176b_19 e :=
  conflict_iff _ _
example : tests check_4b1bbe0b176b_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第三十一条（节选）　用人单位招聘人员时，应当向求职者提供平等的就业机会和公平的就业条件，不得实施就业歧视。
条件下的义务与禁止
-/
def check_f5bceec54f28_31 : Branch := ⟨.db, "用人单位招聘人员时", "", "向求职者提供平等的就业机会和公平的就业条件", "实施就业歧视"⟩
theorem rule_f5bceec54f28_31 (e) :
    evaluate check_f5bceec54f28_31 e = .opposed ↔ Violated check_f5bceec54f28_31 e :=
  conflict_iff _ _
example : tests check_f5bceec54f28_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第三十四条（节选）　用人单位不得向求职者收取报名费、登记费和培训费等费用，不得以提供担保等名义向求职者收取财物。
两项禁止
-/
def check_f5bceec54f28_34 : Branch := ⟨.bb, "", "用人单位", "向求职者收取报名费、登记费和培训费等费用", "以提供担保等名义向求职者收取财物"⟩
theorem rule_f5bceec54f28_34 (e) :
    evaluate check_f5bceec54f28_34 e = .opposed ↔ Violated check_f5bceec54f28_34 e :=
  conflict_iff _ _
example : tests check_f5bceec54f28_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第二十二条（节选）　利用高射炮和火箭实施人工影响天气作业的，应当根据国家标准绘制作业安全射界图，并在安全射界范围内实施作业。
条件下的两项义务
-/
def check_15bfaf706842_22 : Branch := ⟨.dd, "利用高射炮和火箭实施人工影响天气作业的", "", "根据国家标准绘制作业安全射界图", "在安全射界范围内实施作业"⟩
theorem rule_15bfaf706842_22 (e) :
    evaluate check_15bfaf706842_22 e = .opposed ↔ Violated check_15bfaf706842_22 e :=
  conflict_iff _ _
example : tests check_15bfaf706842_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第十四条（节选）　听证机构在确定陈述人名单后，应当在举行立法听证会七日前通知陈述人，并将有关法规草案文本、说明和参阅材料提供给陈述人。
条件下的两项义务
-/
def check_a853768c455c_14 : Branch := ⟨.dd, "听证机构在确定陈述人名单后", "", "在举行立法听证会七日前通知陈述人", "将有关法规草案文本、说明和参阅材料提供给陈述人"⟩
theorem rule_a853768c455c_14 (e) :
    evaluate check_a853768c455c_14 e = .opposed ↔ Violated check_a853768c455c_14 e :=
  conflict_iff _ _
example : tests check_a853768c455c_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第十九条（节选）　立法听证会开始前，听证会工作人员应当报告听证人和陈述人到会情况，并宣布立法听证会规则和会场纪律。
条件下的两项义务
-/
def check_a853768c455c_19 : Branch := ⟨.dd, "立法听证会开始前", "听证会工作人员", "报告听证人和陈述人到会情况", "宣布立法听证会规则和会场纪律"⟩
theorem rule_a853768c455c_19 (e) :
    evaluate check_a853768c455c_19 e = .opposed ↔ Violated check_a853768c455c_19 e :=
  conflict_iff _ _
example : tests check_a853768c455c_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第十四条（节选）　常务委员会会议举行前，常务委员会组成人员应当就会议议题做好审议准备；
分句条件义务
-/
def check_5938445851bf_14 : Branch := ⟨.d, "常务委员会会议举行前", "常务委员会组成人员", "就会议议题做好审议准备", ""⟩
theorem rule_5938445851bf_14 (e) :
    evaluate check_5938445851bf_14 e = .opposed ↔ Violated check_5938445851bf_14 e :=
  conflict_iff _ _
example : tests check_5938445851bf_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第二十四条（节选）　常务委员会组成人员严重违反本守则的，应当向常务委员会主任会议作出书面检查；
分句条件义务
-/
def check_5938445851bf_24 : Branch := ⟨.d, "常务委员会组成人员严重违反本守则的", "", "向常务委员会主任会议作出书面检查", ""⟩
theorem rule_5938445851bf_24 (e) :
    evaluate check_5938445851bf_24 e = .opposed ↔ Violated check_5938445851bf_24 e :=
  conflict_iff _ _
example : tests check_5938445851bf_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第三十条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_0328901fc30f_30 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_0328901fc30f_30 (e) :
    evaluate check_0328901fc30f_30 e = .opposed ↔ Violated check_0328901fc30f_30 e :=
  conflict_iff _ _
example : tests check_0328901fc30f_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第二十七条（节选）　会议期间，应当在会议规定的提出议案截止时间前提出。
分句条件义务
-/
def check_54d1c01650ec_27 : Branch := ⟨.d, "会议期间", "", "在会议规定的提出议案截止时间前提出", ""⟩
theorem rule_54d1c01650ec_27 (e) :
    evaluate check_54d1c01650ec_27 e = .opposed ↔ Violated check_54d1c01650ec_27 e :=
  conflict_iff _ _
example : tests check_54d1c01650ec_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第六十条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_54d1c01650ec_60 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_54d1c01650ec_60 (e) :
    evaluate check_54d1c01650ec_60 e = .opposed ↔ Violated check_54d1c01650ec_60 e :=
  conflict_iff _ _
example : tests check_54d1c01650ec_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第三十一条（节选）　国有资本控股公司、国有资本参股公司发生上述重大事件的，国有资产监督管理机构委派的股东代表应当及时向国有资产监督管理机构报告。
分句条件义务
-/
def check_d4ffc7ba2a70_31 : Branch := ⟨.d, "国有资本控股公司、国有资本参股公司发生上述重大事件的", "国有资产监督管理机构委派的股东代表", "及时向国有资产监督管理机构报告", ""⟩
theorem rule_d4ffc7ba2a70_31 (e) :
    evaluate check_d4ffc7ba2a70_31 e = .opposed ↔ Violated check_d4ffc7ba2a70_31 e :=
  conflict_iff _ _
example : tests check_d4ffc7ba2a70_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第七条（节选）　企业联合会、工商业联合会、商会和各类行业协会应当依法规范自身行为，不得干扰企业正常生产经营活动或者侵害企业合法权益。
义务与禁止
-/
def check_369c706ad985_7 : Branch := ⟨.db, "", "企业联合会、工商业联合会、商会和各类行业协会", "依法规范自身行为", "干扰企业正常生产经营活动或者侵害企业合法权益"⟩
theorem rule_369c706ad985_7 (e) :
    evaluate check_369c706ad985_7 e = .opposed ↔ Violated check_369c706ad985_7 e :=
  conflict_iff _ _
example : tests check_369c706ad985_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第三十一条（节选）　未履行承诺的，应当责令其限期整改；
分句条件义务
-/
def check_6c39065599ce_31 : Branch := ⟨.d, "未履行承诺的", "", "责令其限期整改", ""⟩
theorem rule_6c39065599ce_31 (e) :
    evaluate check_6c39065599ce_31 e = .opposed ↔ Violated check_6c39065599ce_31 e :=
  conflict_iff _ _
example : tests check_6c39065599ce_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第三十二条（节选）　需要市场主体补正有关材料、手续的，应当一次性告知需要补正的内容。
分句条件义务
-/
def check_6c39065599ce_32 : Branch := ⟨.d, "需要市场主体补正有关材料、手续的", "", "一次性告知需要补正的内容", ""⟩
theorem rule_6c39065599ce_32 (e) :
    evaluate check_6c39065599ce_32 e = .opposed ↔ Violated check_6c39065599ce_32 e :=
  conflict_iff _ _
example : tests check_6c39065599ce_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第四十四条（节选）　因国家利益、公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行；
分句条件义务
-/
def check_6c39065599ce_44 : Branch := ⟨.d, "因国家利益、公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", ""⟩
theorem rule_6c39065599ce_44 (e) :
    evaluate check_6c39065599ce_44 e = .opposed ↔ Violated check_6c39065599ce_44 e :=
  conflict_iff _ _
example : tests check_6c39065599ce_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第十四条（节选）　供热工程竣工后，供热企业、房地产开发企业等建设单位应当组织竣工验收；
分句条件义务
-/
def check_a01acc47c94e_14 : Branch := ⟨.d, "供热工程竣工后", "供热企业、房地产开发企业等建设单位", "组织竣工验收", ""⟩
theorem rule_a01acc47c94e_14 (e) :
    evaluate check_a01acc47c94e_14 e = .opposed ↔ Violated check_a01acc47c94e_14 e :=
  conflict_iff _ _
example : tests check_a01acc47c94e_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第二十五条（节选）　拟收取热能损耗补偿费的，设区的市人民政府应当通过组织听证会、论证会等方式，听取用户、供热企业、社区以及相关部门、单位的意见。
分句条件义务
-/
def check_a01acc47c94e_25 : Branch := ⟨.d, "拟收取热能损耗补偿费的", "设区的市人民政府", "通过组织听证会、论证会等方式，听取用户、供热企业、社区以及相关部门、单位的意见", ""⟩
theorem rule_a01acc47c94e_25 (e) :
    evaluate check_a01acc47c94e_25 e = .opposed ↔ Violated check_a01acc47c94e_25 e :=
  conflict_iff _ _
example : tests check_a01acc47c94e_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第九条（节选）　在组织实施应用类科技项目时，应当在项目合同中明确项目承担者的科技成果转化义务。
分句条件义务
-/
def check_e048484a5eee_9 : Branch := ⟨.d, "在组织实施应用类科技项目时", "", "在项目合同中明确项目承担者的科技成果转化义务", ""⟩
theorem rule_e048484a5eee_9 (e) :
    evaluate check_e048484a5eee_9 e = .opposed ↔ Violated check_e048484a5eee_9 e :=
  conflict_iff _ _
example : tests check_e048484a5eee_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第三十八条（节选）　任何单位和个人不得利用信息系统从事危害国家安全、损害国家利益和公民合法权益的活动，不得危害信息系统的安全。
两项禁止
-/
def check_e32593167a61_38 : Branch := ⟨.bb, "", "任何单位和个人", "利用信息系统从事危害国家安全、损害国家利益和公民合法权益的活动", "危害信息系统的安全"⟩
theorem rule_e32593167a61_38 (e) :
    evaluate check_e32593167a61_38 e = .opposed ↔ Violated check_e32593167a61_38 e :=
  conflict_iff _ _
example : tests check_e32593167a61_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第三十四条（节选）　任何组织或者个人不得在健身活动中宣扬封建迷信、邪教、色情、暴力和其他违背公序良俗的不健康内容，不得利用全民健身活动进行赌博等违法行为。
两项禁止
-/
def check_e295a5e49ce0_34 : Branch := ⟨.bb, "", "任何组织或者个人", "在健身活动中宣扬封建迷信、邪教、色情、暴力和其他违背公序良俗的不健康内容", "利用全民健身活动进行赌博等违法行为"⟩
theorem rule_e295a5e49ce0_34 (e) :
    evaluate check_e295a5e49ce0_34 e = .opposed ↔ Violated check_e295a5e49ce0_34 e :=
  conflict_iff _ _
example : tests check_e295a5e49ce0_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第十一条（节选）　利用跨越公路桥梁等设施悬挂或者在公路用地范围内设置非公路标志的，应当依法向交通运输主管部门申请许可，并提交施工图设计、施工方案及相应的技术评价报告。
条件下的两项义务
-/
def check_2dc39b38b2df_11 : Branch := ⟨.dd, "利用跨越公路桥梁等设施悬挂或者在公路用地范围内设置非公路标志的", "", "依法向交通运输主管部门申请许可", "提交施工图设计、施工方案及相应的技术评价报告"⟩
theorem rule_2dc39b38b2df_11 (e) :
    evaluate check_2dc39b38b2df_11 e = .opposed ↔ Violated check_2dc39b38b2df_11 e :=
  conflict_iff _ _
example : tests check_2dc39b38b2df_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第十八条（节选）　公路桥梁经检测评定不符合有关技术标准、影响安全通行的，交通运输主管部门或者公路经营企业应当在桥梁两端设置必要的限高、限宽设施和限载等标志，并及时进行维修。
条件下的两项义务
-/
def check_2dc39b38b2df_18 : Branch := ⟨.dd, "公路桥梁经检测评定不符合有关技术标准、影响安全通行的", "交通运输主管部门或者公路经营企业", "在桥梁两端设置必要的限高、限宽设施和限载等标志", "及时进行维修"⟩
theorem rule_2dc39b38b2df_18 (e) :
    evaluate check_2dc39b38b2df_18 e = .opposed ↔ Violated check_2dc39b38b2df_18 e :=
  conflict_iff _ _
example : tests check_2dc39b38b2df_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第二十一条（节选）　交通运输主管部门发现损坏公路、公路用地和公路附属设施行为的，应当对损坏现场进行勘验、调查、收集证据，并及时制作责任认定书。
条件下的两项义务
-/
def check_2dc39b38b2df_21 : Branch := ⟨.dd, "交通运输主管部门发现损坏公路、公路用地和公路附属设施行为的", "", "对损坏现场进行勘验、调查、收集证据", "及时制作责任认定书"⟩
theorem rule_2dc39b38b2df_21 (e) :
    evaluate check_2dc39b38b2df_21 e = .opposed ↔ Violated check_2dc39b38b2df_21 e :=
  conflict_iff _ _
example : tests check_2dc39b38b2df_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第二十七条（节选）　编制城市、村镇规划涉及公路建筑控制区的，应当征求交通运输主管部门的意见，并依法注明建筑物、地面构筑物与公路的控制距离。
条件下的两项义务
-/
def check_2dc39b38b2df_27 : Branch := ⟨.dd, "编制城市、村镇规划涉及公路建筑控制区的", "", "征求交通运输主管部门的意见", "依法注明建筑物、地面构筑物与公路的控制距离"⟩
theorem rule_2dc39b38b2df_27 (e) :
    evaluate check_2dc39b38b2df_27 e = .opposed ↔ Violated check_2dc39b38b2df_27 e :=
  conflict_iff _ _
example : tests check_2dc39b38b2df_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第十二条（节选）　在审查城镇居住区建设项目设计方案前，应当征求同级民政部门意见。
分句条件义务
-/
def check_04240c5e77a3_12 : Branch := ⟨.d, "在审查城镇居住区建设项目设计方案前", "", "征求同级民政部门意见", ""⟩
theorem rule_04240c5e77a3_12 (e) :
    evaluate check_04240c5e77a3_12 e = .opposed ↔ Violated check_04240c5e77a3_12 e :=
  conflict_iff _ _
example : tests check_04240c5e77a3_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第三十条（节选）　设立养老机构的，应当依法办理相关注册登记手续，并向所在地县（市、区）人民政府民政部门备案。
条件下的两项义务
-/
def check_04240c5e77a3_30 : Branch := ⟨.dd, "设立养老机构的", "", "依法办理相关注册登记手续", "向所在地县（市、区）人民政府民政部门备案"⟩
theorem rule_04240c5e77a3_30 (e) :
    evaluate check_04240c5e77a3_30 e = .opposed ↔ Violated check_04240c5e77a3_30 e :=
  conflict_iff _ _
example : tests check_04240c5e77a3_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第三十五条（节选）　养老机构及其工作人员应当尊重入住老年人的人格尊严，不得歧视、侮辱、虐待、遗弃老年人。
义务与禁止
-/
def check_04240c5e77a3_35 : Branch := ⟨.db, "", "养老机构及其工作人员", "尊重入住老年人的人格尊严", "歧视、侮辱、虐待、遗弃老年人"⟩
theorem rule_04240c5e77a3_35 (e) :
    evaluate check_04240c5e77a3_35 e = .opposed ↔ Violated check_04240c5e77a3_35 e :=
  conflict_iff _ _
example : tests check_04240c5e77a3_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第三十八条（节选）　养老机构暂停、终止养老服务的，应当在暂停或者终止服务六十日前，向备案的民政部门提交老年人安置方案。
分句条件义务
-/
def check_04240c5e77a3_38 : Branch := ⟨.d, "养老机构暂停、终止养老服务的", "", "在暂停或者终止服务六十日前，向备案的民政部门提交老年人安置方案", ""⟩
theorem rule_04240c5e77a3_38 (e) :
    evaluate check_04240c5e77a3_38 e = .opposed ↔ Violated check_04240c5e77a3_38 e :=
  conflict_iff _ _
example : tests check_04240c5e77a3_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第六十五条（节选）　接到举报、投诉后，民政、卫生健康、市场监督管理等部门应当按照规定及时予以核实处理，并将处理情况告知举报人、投诉人。
条件下的两项义务
-/
def check_04240c5e77a3_65 : Branch := ⟨.dd, "接到举报、投诉后", "民政、卫生健康、市场监督管理等部门", "按照规定及时予以核实处理", "将处理情况告知举报人、投诉人"⟩
theorem rule_04240c5e77a3_65 (e) :
    evaluate check_04240c5e77a3_65 e = .opposed ↔ Violated check_04240c5e77a3_65 e :=
  conflict_iff _ _
example : tests check_04240c5e77a3_65 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第十六条（节选）　没有国家标准或者行业标准的，应当执行地方标准。
分句条件义务
-/
def check_5717aae8232a_16 : Branch := ⟨.d, "没有国家标准或者行业标准的", "", "执行地方标准", ""⟩
theorem rule_5717aae8232a_16 (e) :
    evaluate check_5717aae8232a_16 e = .opposed ↔ Violated check_5717aae8232a_16 e :=
  conflict_iff _ _
example : tests check_5717aae8232a_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第三十六条（节选）　造成人员伤害的，应当及时报告事故发生地农业机械化主管部门安全监理机构；
分句条件义务
-/
def check_5717aae8232a_36 : Branch := ⟨.d, "造成人员伤害的", "", "及时报告事故发生地农业机械化主管部门安全监理机构", ""⟩
theorem rule_5717aae8232a_36 (e) :
    evaluate check_5717aae8232a_36 e = .opposed ↔ Violated check_5717aae8232a_36 e :=
  conflict_iff _ _
example : tests check_5717aae8232a_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第十四条（节选）　因质量不符合标准给用户造成损失的，应当负责赔偿。
分句条件义务
-/
def check_cac238dd912a_14 : Branch := ⟨.d, "因质量不符合标准给用户造成损失的", "", "负责赔偿", ""⟩
theorem rule_cac238dd912a_14 (e) :
    evaluate check_cac238dd912a_14 e = .opposed ↔ Violated check_cac238dd912a_14 e :=
  conflict_iff _ _
example : tests check_cac238dd912a_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第二十条（节选）　农业投入品经营者应当将经营许可证置于营业场所醒目位置，不得经营没有生产许可文号、登记证号以及其他不符合规定要求的农药、兽药、肥料、饲料和饲料添加剂等农业投入品。
义务与禁止
-/
def check_f1aa2e44d4e4_20 : Branch := ⟨.db, "", "农业投入品经营者", "将经营许可证置于营业场所醒目位置", "经营没有生产许可文号、登记证号以及其他不符合规定要求的农药、兽药、肥料、饲料和饲料添加剂等农业投入品"⟩
theorem rule_f1aa2e44d4e4_20 (e) :
    evaluate check_f1aa2e44d4e4_20 e = .opposed ↔ Violated check_f1aa2e44d4e4_20 e :=
  conflict_iff _ _
example : tests check_f1aa2e44d4e4_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第三十二条（节选）　不具备配备条件的，应当委托具有专业技术知识的人员进行农产品质量安全指导。
分句条件义务
-/
def check_f1aa2e44d4e4_32 : Branch := ⟨.d, "不具备配备条件的", "", "委托具有专业技术知识的人员进行农产品质量安全指导", ""⟩
theorem rule_f1aa2e44d4e4_32 (e) :
    evaluate check_f1aa2e44d4e4_32 e = .opposed ↔ Violated check_f1aa2e44d4e4_32 e :=
  conflict_iff _ _
example : tests check_f1aa2e44d4e4_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第四十四条（节选）　未标识或者未按规定标识的，不得销售。
分句条件禁止
-/
def check_f1aa2e44d4e4_44 : Branch := ⟨.b, "未标识或者未按规定标识的", "", "销售", ""⟩
theorem rule_f1aa2e44d4e4_44 (e) :
    evaluate check_f1aa2e44d4e4_44 e = .opposed ↔ Violated check_f1aa2e44d4e4_44 e :=
  conflict_iff _ _
example : tests check_f1aa2e44d4e4_44 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第十条（节选）　占用农用地的，应当依法办理农用地转用和使用手续。
分句条件义务
-/
def check_dc4831d2befc_10 : Branch := ⟨.d, "占用农用地的", "", "依法办理农用地转用和使用手续", ""⟩
theorem rule_dc4831d2befc_10 (e) :
    evaluate check_dc4831d2befc_10 e = .opposed ↔ Violated check_dc4831d2befc_10 e :=
  conflict_iff _ _
example : tests check_dc4831d2befc_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第十七条（节选）　造成损毁的，应当进行恢复和赔偿。
分句条件义务
-/
def check_dc4831d2befc_17 : Branch := ⟨.d, "造成损毁的", "", "进行恢复和赔偿", ""⟩
theorem rule_dc4831d2befc_17 (e) :
    evaluate check_dc4831d2befc_17 e = .opposed ↔ Violated check_dc4831d2befc_17 e :=
  conflict_iff _ _
example : tests check_dc4831d2befc_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第十八条（节选）　已经建成公共供水自备水源工程取水的，应当按照国家和省有关规定采取分类处置措施，并逐步纳入规模化供水工程管网实行统一供水。
条件下的两项义务
-/
def check_dc4831d2befc_18 : Branch := ⟨.dd, "已经建成公共供水自备水源工程取水的", "", "按照国家和省有关规定采取分类处置措施", "逐步纳入规模化供水工程管网实行统一供水"⟩
theorem rule_dc4831d2befc_18 (e) :
    evaluate check_dc4831d2befc_18 e = .opposed ↔ Violated check_dc4831d2befc_18 e :=
  conflict_iff _ _
example : tests check_dc4831d2befc_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第二十四条（节选）　发现水质不达标的，应当立即采取措施。
分句条件义务
-/
def check_dc4831d2befc_24 : Branch := ⟨.d, "发现水质不达标的", "", "立即采取措施", ""⟩
theorem rule_dc4831d2befc_24 (e) :
    evaluate check_dc4831d2befc_24 e = .opposed ↔ Violated check_dc4831d2befc_24 e :=
  conflict_iff _ _
example : tests check_dc4831d2befc_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第三十一条（节选）　任何单位和个人不得盗用或者向其他单位和个人转供水，不得破坏或者擅自改装、迁移、拆除公共供水设施。
两项禁止
-/
def check_dc4831d2befc_31 : Branch := ⟨.bb, "", "任何单位和个人", "盗用或者向其他单位和个人转供水", "破坏或者擅自改装、迁移、拆除公共供水设施"⟩
theorem rule_dc4831d2befc_31 (e) :
    evaluate check_dc4831d2befc_31 e = .opposed ↔ Violated check_dc4831d2befc_31 e :=
  conflict_iff _ _
example : tests check_dc4831d2befc_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第三十条（节选）　农村公路因养护作业需要中断交通的，应当按照规定设置绕行标志，并向社会公告。
条件下的两项义务
-/
def check_c8ff79c0c7bf_30 : Branch := ⟨.dd, "农村公路因养护作业需要中断交通的", "", "按照规定设置绕行标志", "向社会公告"⟩
theorem rule_c8ff79c0c7bf_30 (e) :
    evaluate check_c8ff79c0c7bf_30 e = .opposed ↔ Violated check_c8ff79c0c7bf_30 e :=
  conflict_iff _ _
example : tests check_c8ff79c0c7bf_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第十九条（节选）　农村新建或者改建校舍、医院、敬老院等公用设施的，应当推广使用太阳能供水供热采暖、光伏发电和建筑节能技术；
分句条件义务
-/
def check_32692cda7987_19 : Branch := ⟨.d, "农村新建或者改建校舍、医院、敬老院等公用设施的", "", "推广使用太阳能供水供热采暖、光伏发电和建筑节能技术", ""⟩
theorem rule_32692cda7987_19 (e) :
    evaluate check_32692cda7987_19 e = .opposed ↔ Violated check_32692cda7987_19 e :=
  conflict_iff _ _
example : tests check_32692cda7987_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第三十一条（节选）　给他人造成损失的，应当依法予以赔偿。
分句条件义务
-/
def check_32692cda7987_31 : Branch := ⟨.d, "给他人造成损失的", "", "依法予以赔偿", ""⟩
theorem rule_32692cda7987_31 (e) :
    evaluate check_32692cda7987_31 e = .opposed ↔ Violated check_32692cda7987_31 e :=
  conflict_iff _ _
example : tests check_32692cda7987_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第十三条（节选）　农村集体资产实行承包经营或者租赁经营的，应当按照公开、公平、公正的原则确定经营者，不得利用职权压价发包或者低价出租集体资产。
条件下的义务与禁止
-/
def check_d4b877a29718_13 : Branch := ⟨.db, "农村集体资产实行承包经营或者租赁经营的", "", "按照公开、公平、公正的原则确定经营者", "利用职权压价发包或者低价出租集体资产"⟩
theorem rule_d4b877a29718_13 (e) :
    evaluate check_d4b877a29718_13 e = .opposed ↔ Violated check_d4b877a29718_13 e :=
  conflict_iff _ _
example : tests check_d4b877a29718_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第四条（节选）　任何单位和组织不得违反法律、法规规定向农民专业合作社收取任何费用，不得以其他形式增加农民专业合作社的负担或者通过农民专业合作社变相增加农民的负担。
两项禁止
-/
def check_902dd3cdc014_4 : Branch := ⟨.bb, "", "任何单位和组织", "违反法律、法规规定向农民专业合作社收取任何费用", "以其他形式增加农民专业合作社的负担或者通过农民专业合作社变相增加农民的负担"⟩
theorem rule_902dd3cdc014_4 (e) :
    evaluate check_902dd3cdc014_4 e = .opposed ↔ Violated check_902dd3cdc014_4 e :=
  conflict_iff _ _
example : tests check_902dd3cdc014_4 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第二十条（节选）　农民专业合作社成员要求退社的，应当在财务年度终了的三个月前向理事长或者理事会提出；
分句条件义务
-/
def check_902dd3cdc014_20 : Branch := ⟨.d, "农民专业合作社成员要求退社的", "", "在财务年度终了的三个月前向理事长或者理事会提出", ""⟩
theorem rule_902dd3cdc014_20 (e) :
    evaluate check_902dd3cdc014_20 e = .opposed ↔ Violated check_902dd3cdc014_20 e :=
  conflict_iff _ _
example : tests check_902dd3cdc014_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第二十条（节选）　当事人不同意调解的，应当及时受理。
分句条件义务
-/
def check_ad20becafe1b_20 : Branch := ⟨.d, "当事人不同意调解的", "", "及时受理", ""⟩
theorem rule_ad20becafe1b_20 (e) :
    evaluate check_ad20becafe1b_20 e = .opposed ↔ Violated check_ad20becafe1b_20 e :=
  conflict_iff _ _
example : tests check_ad20becafe1b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第十条（节选）　被检查单位应当给予协助，不得阻挠、拒绝。
义务与禁止
-/
def check_87fc29f19990_10 : Branch := ⟨.db, "", "被检查单位", "给予协助", "阻挠、拒绝"⟩
theorem rule_87fc29f19990_10 (e) :
    evaluate check_87fc29f19990_10 e = .opposed ↔ Violated check_87fc29f19990_10 e :=
  conflict_iff _ _
example : tests check_87fc29f19990_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第三十一条（节选）　符合法定条件的，法律援助机构应当提供法律援助。
分句条件义务
-/
def check_bd37acf5fbc1_31 : Branch := ⟨.d, "符合法定条件的", "法律援助机构", "提供法律援助", ""⟩
theorem rule_bd37acf5fbc1_31 (e) :
    evaluate check_bd37acf5fbc1_31 e = .opposed ↔ Violated check_bd37acf5fbc1_31 e :=
  conflict_iff _ _
example : tests check_bd37acf5fbc1_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第十七条（节选）　在南水北调工程管理范围和保护范围内修建桥梁、道路、码头、船闸、渡口、管道、缆线、取水、排水等工程设施的，应当符合国家相关规划、工程运行安全和其他技术要求，并征求有管理权限的南水北调工程建设管理机构对拟建工程设施建设方案的意见。
条件下的两项义务
-/
def check_fc34e37477a7_17 : Branch := ⟨.dd, "在南水北调工程管理范围和保护范围内修建桥梁、道路、码头、船闸、渡口、管道、缆线、取水、排水等工程设施的", "", "符合国家相关规划、工程运行安全和其他技术要求", "征求有管理权限的南水北调工程建设管理机构对拟建工程设施建设方案的意见"⟩
theorem rule_fc34e37477a7_17 (e) :
    evaluate check_fc34e37477a7_17 e = .opposed ↔ Violated check_fc34e37477a7_17 e :=
  conflict_iff _ _
example : tests check_fc34e37477a7_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第十五条（节选）　需要整改的，应当制定整改措施，并将采纳、整改情况予以公开。
条件下的两项义务
-/
def check_fedf9fe73e64_15 : Branch := ⟨.dd, "需要整改的", "", "制定整改措施", "将采纳、整改情况予以公开"⟩
theorem rule_fedf9fe73e64_15 (e) :
    evaluate check_fedf9fe73e64_15 e = .opposed ↔ Violated check_fedf9fe73e64_15 e :=
  conflict_iff _ _
example : tests check_fedf9fe73e64_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第十七条（节选）　县（市、区）以上厂务公开民主管理领导机构和县级以上人民政府有关部门接到举报、投诉后，应当及时进行调查、核实；
分句条件义务
-/
def check_fedf9fe73e64_17 : Branch := ⟨.d, "县（市、区）以上厂务公开民主管理领导机构和县级以上人民政府有关部门接到举报、投诉后", "", "及时进行调查、核实", ""⟩
theorem rule_fedf9fe73e64_17 (e) :
    evaluate check_fedf9fe73e64_17 e = .opposed ↔ Violated check_fedf9fe73e64_17 e :=
  conflict_iff _ _
example : tests check_fedf9fe73e64_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第三十三条（节选）　任何单位和个人不得冒用历史文化名城、名镇、名村和历史文化街区称号，不得擅自设置、移动、涂改或者损毁标志物。
两项禁止
-/
def check_0e7762a63ea7_33 : Branch := ⟨.bb, "", "任何单位和个人", "冒用历史文化名城、名镇、名村和历史文化街区称号", "擅自设置、移动、涂改或者损毁标志物"⟩
theorem rule_0e7762a63ea7_33 (e) :
    evaluate check_0e7762a63ea7_33 e = .opposed ↔ Violated check_0e7762a63ea7_33 e :=
  conflict_iff _ _
example : tests check_0e7762a63ea7_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第四十三条（节选）　对历史建筑进行外部修缮装饰、添加设施改变历史建筑的结构或者使用性质的，应当经城市、县人民政府保护主管部门会同同级文物主管部门批准，并依照有关法律、法规规定办理相关手续。
条件下的两项义务
-/
def check_0e7762a63ea7_43 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施改变历史建筑的结构或者使用性质的", "", "经城市、县人民政府保护主管部门会同同级文物主管部门批准", "依照有关法律、法规规定办理相关手续"⟩
theorem rule_0e7762a63ea7_43 (e) :
    evaluate check_0e7762a63ea7_43 e = .opposed ↔ Violated check_0e7762a63ea7_43 e :=
  conflict_iff _ _
example : tests check_0e7762a63ea7_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第三十九条（节选）　人民法院受理人身安全保护令申请后，应当在七十二小时内作出人身安全保护令或者驳回申请；
分句条件义务
-/
def check_056e36bc6b07_39 : Branch := ⟨.d, "人民法院受理人身安全保护令申请后", "", "在七十二小时内作出人身安全保护令或者驳回申请", ""⟩
theorem rule_056e36bc6b07_39 (e) :
    evaluate check_056e36bc6b07_39 e = .opposed ↔ Violated check_056e36bc6b07_39 e :=
  conflict_iff _ _
example : tests check_056e36bc6b07_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第二十六条（节选）　在口岸实施行政性事业性收费的，应当严格执行国家及省有关规定，不得擅自增加收费项目或者提高收费标准。
条件下的义务与禁止
-/
def check_f9bad2dc8c42_26 : Branch := ⟨.db, "在口岸实施行政性事业性收费的", "", "严格执行国家及省有关规定", "擅自增加收费项目或者提高收费标准"⟩
theorem rule_f9bad2dc8c42_26 (e) :
    evaluate check_f9bad2dc8c42_26 e = .opposed ↔ Violated check_f9bad2dc8c42_26 e :=
  conflict_iff _ _
example : tests check_f9bad2dc8c42_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第九条（节选）　确需修改的，应当按照原批准程序报经批准。
分句条件义务
-/
def check_8da92f8a6530_9 : Branch := ⟨.d, "确需修改的", "", "按照原批准程序报经批准", ""⟩
theorem rule_8da92f8a6530_9 (e) :
    evaluate check_8da92f8a6530_9 e = .opposed ↔ Violated check_8da92f8a6530_9 e :=
  conflict_iff _ _
example : tests check_8da92f8a6530_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第二十八条（节选）　节庆活动确需燃放烟花爆竹的，应当在台儿庄古城保护管理机构指定的时间和地点燃放。
分句条件义务
-/
def check_8da92f8a6530_28 : Branch := ⟨.d, "节庆活动确需燃放烟花爆竹的", "", "在台儿庄古城保护管理机构指定的时间和地点燃放", ""⟩
theorem rule_8da92f8a6530_28 (e) :
    evaluate check_8da92f8a6530_28 e = .opposed ↔ Violated check_8da92f8a6530_28 e :=
  conflict_iff _ _
example : tests check_8da92f8a6530_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第二十一条（节选）　因国家利益、公共利益或者其他法定事由确需改变政府承诺和合同约定的，应当依照法定权限和程序进行，并对台湾同胞投资者因此受到的财产损失依法予以补偿。
条件下的两项义务
-/
def check_78a160f67446_21 : Branch := ⟨.dd, "因国家利益、公共利益或者其他法定事由确需改变政府承诺和合同约定的", "", "依照法定权限和程序进行", "对台湾同胞投资者因此受到的财产损失依法予以补偿"⟩
theorem rule_78a160f67446_21 (e) :
    evaluate check_78a160f67446_21 e = .opposed ↔ Violated check_78a160f67446_21 e :=
  conflict_iff _ _
example : tests check_78a160f67446_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第九条（节选）　材料不齐全或者不符合法定形式的，应当当场或者五日内一次书面告知需要补正的全部内容。
分句条件义务
-/
def check_7ee3cbba4920_9 : Branch := ⟨.d, "材料不齐全或者不符合法定形式的", "", "当场或者五日内一次书面告知需要补正的全部内容", ""⟩
theorem rule_7ee3cbba4920_9 (e) :
    evaluate check_7ee3cbba4920_9 e = .opposed ↔ Violated check_7ee3cbba4920_9 e :=
  conflict_iff _ _
example : tests check_7ee3cbba4920_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第十九条（节选）　房地产开发企业和商品房承销机构不得采取返本销售或者变相返本销售的方式销售商品房，不得采取售后包租或者变相售后包租的方式销售未建成的商品房。
两项禁止
-/
def check_7ee3cbba4920_19 : Branch := ⟨.bb, "", "房地产开发企业和商品房承销机构", "采取返本销售或者变相返本销售的方式销售商品房", "采取售后包租或者变相售后包租的方式销售未建成的商品房"⟩
theorem rule_7ee3cbba4920_19 (e) :
    evaluate check_7ee3cbba4920_19 e = .opposed ↔ Violated check_7ee3cbba4920_19 e :=
  conflict_iff _ _
example : tests check_7ee3cbba4920_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第三十五条（节选）　设置抵押权的商品房销售时，房地产开发企业和商品房承销机构应当将设置抵押权的具体情况书面告知买受人；
分句条件义务
-/
def check_7ee3cbba4920_35 : Branch := ⟨.d, "设置抵押权的商品房销售时", "房地产开发企业和商品房承销机构", "将设置抵押权的具体情况书面告知买受人", ""⟩
theorem rule_7ee3cbba4920_35 (e) :
    evaluate check_7ee3cbba4920_35 e = .opposed ↔ Violated check_7ee3cbba4920_35 e :=
  conflict_iff _ _
example : tests check_7ee3cbba4920_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第三十八条（节选）　迟延交付的，应当承担违约责任。
分句条件义务
-/
def check_7ee3cbba4920_38 : Branch := ⟨.d, "迟延交付的", "", "承担违约责任", ""⟩
theorem rule_7ee3cbba4920_38 (e) :
    evaluate check_7ee3cbba4920_38 e = .opposed ↔ Violated check_7ee3cbba4920_38 e :=
  conflict_iff _ _
example : tests check_7ee3cbba4920_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第二十二条（节选）　产生、收集、贮存、利用、处置固体废物的单位终止或者搬迁前，应当对固体废物贮存和处置的场所、设施、设备、残留废物以及其他有毒有害物质进行妥善处理，消除污染。
分句条件义务
-/
def check_0655d78b77ae_22 : Branch := ⟨.d, "产生、收集、贮存、利用、处置固体废物的单位终止或者搬迁前", "", "对固体废物贮存和处置的场所、设施、设备、残留废物以及其他有毒有害物质进行妥善处理，消除污染", ""⟩
theorem rule_0655d78b77ae_22 (e) :
    evaluate check_0655d78b77ae_22 e = .opposed ↔ Violated check_0655d78b77ae_22 e :=
  conflict_iff _ _
example : tests check_0655d78b77ae_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第二十五条（节选）　尾矿、尾渣、煤矸石、废石等矿业固体废物贮存设施停止使用后，矿山企业应当按照国家有关生态环境保护等规定进行封场，防止造成环境污染和生态破坏。
分句条件义务
-/
def check_0655d78b77ae_25 : Branch := ⟨.d, "尾矿、尾渣、煤矸石、废石等矿业固体废物贮存设施停止使用后", "矿山企业", "按照国家有关生态环境保护等规定进行封场，防止造成环境污染和生态破坏", ""⟩
theorem rule_0655d78b77ae_25 (e) :
    evaluate check_0655d78b77ae_25 e = .opposed ↔ Violated check_0655d78b77ae_25 e :=
  conflict_iff _ _
example : tests check_0655d78b77ae_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第二十八条（节选）　提供的资料与排污许可登记不一致的，应当说明原因。
分句条件义务
-/
def check_0655d78b77ae_28 : Branch := ⟨.d, "提供的资料与排污许可登记不一致的", "", "说明原因", ""⟩
theorem rule_0655d78b77ae_28 (e) :
    evaluate check_0655d78b77ae_28 e = .opposed ↔ Violated check_0655d78b77ae_28 e :=
  conflict_iff _ _
example : tests check_0655d78b77ae_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第三十三条（节选）　无法直接利用、资源化利用的，应当运送到建筑垃圾消纳场所处置。
分句条件义务
-/
def check_0655d78b77ae_33 : Branch := ⟨.d, "无法直接利用、资源化利用的", "", "运送到建筑垃圾消纳场所处置", ""⟩
theorem rule_0655d78b77ae_33 (e) :
    evaluate check_0655d78b77ae_33 e = .opposed ↔ Violated check_0655d78b77ae_33 e :=
  conflict_iff _ _
example : tests check_0655d78b77ae_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第六条（节选）　在国家安全机关调查了解涉及国家安全的情况时，应当如实提供，不得拒绝；
条件下的义务与禁止
-/
def check_68e7e3060abe_6 : Branch := ⟨.db, "在国家安全机关调查了解涉及国家安全的情况时", "", "如实提供", "拒绝"⟩
theorem rule_68e7e3060abe_6 (e) :
    evaluate check_68e7e3060abe_6 e = .opposed ↔ Violated check_68e7e3060abe_6 e :=
  conflict_iff _ _
example : tests check_68e7e3060abe_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第十二条（节选）　公民、法人和其他组织将房屋等建筑物、构筑物以及场地出租、出售、赠与或者以其他方式提供给境外机构、组织和人员的，应当向国家安全机关申请国家安全事项审查；
分句条件义务
-/
def check_68e7e3060abe_12 : Branch := ⟨.d, "公民、法人和其他组织将房屋等建筑物、构筑物以及场地出租、出售、赠与或者以其他方式提供给境外机构、组织和人员的", "", "向国家安全机关申请国家安全事项审查", ""⟩
theorem rule_68e7e3060abe_12 (e) :
    evaluate check_68e7e3060abe_12 e = .opposed ↔ Violated check_68e7e3060abe_12 e :=
  conflict_iff _ _
example : tests check_68e7e3060abe_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第十五条（节选）　需要进行抚育采伐或者更新采伐时，应当按规定报经批准。
分句条件义务
-/
def check_da28f18c756f_15 : Branch := ⟨.d, "需要进行抚育采伐或者更新采伐时", "", "按规定报经批准", ""⟩
theorem rule_da28f18c756f_15 (e) :
    evaluate check_da28f18c756f_15 e = .opposed ↔ Violated check_da28f18c756f_15 e :=
  conflict_iff _ _
example : tests check_da28f18c756f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第十九条（节选）　项目施工单位应当按照项目设计和施工合同进行施工，不得擅自变更项目建设位置、建设规模、建设标准和建设内容。
义务与禁止
-/
def check_e93f5c3223c4_19 : Branch := ⟨.db, "", "项目施工单位", "按照项目设计和施工合同进行施工", "擅自变更项目建设位置、建设规模、建设标准和建设内容"⟩
theorem rule_e93f5c3223c4_19 (e) :
    evaluate check_e93f5c3223c4_19 e = .opposed ↔ Violated check_e93f5c3223c4_19 e :=
  conflict_iff _ _
example : tests check_e93f5c3223c4_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第二十三条（节选）　评审合格的，应当及时进行竣工验收；
分句条件义务
-/
def check_e93f5c3223c4_23 : Branch := ⟨.d, "评审合格的", "", "及时进行竣工验收", ""⟩
theorem rule_e93f5c3223c4_23 (e) :
    evaluate check_e93f5c3223c4_23 e = .opposed ↔ Violated check_e93f5c3223c4_23 e :=
  conflict_iff _ _
example : tests check_e93f5c3223c4_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第三十七条（节选）　在土地整治过程中，不得片面追求补充耕地指标和建设用地指标，不得降低质量标准。
条件下的两项禁止
-/
def check_e93f5c3223c4_37 : Branch := ⟨.bb, "在土地整治过程中", "", "片面追求补充耕地指标和建设用地指标", "降低质量标准"⟩
theorem rule_e93f5c3223c4_37 (e) :
    evaluate check_e93f5c3223c4_37 e = .opposed ↔ Violated check_e93f5c3223c4_37 e :=
  conflict_iff _ _
example : tests check_e93f5c3223c4_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第四十条（节选）　经调查表明污染物含量超过土壤污染风险管控标准的，应当组织开展土壤污染风险评估，并按照农用地分类管理制度管理。
条件下的两项义务
-/
def check_3bab600ae07f_40 : Branch := ⟨.dd, "经调查表明污染物含量超过土壤污染风险管控标准的", "", "组织开展土壤污染风险评估", "按照农用地分类管理制度管理"⟩
theorem rule_3bab600ae07f_40 (e) :
    evaluate check_3bab600ae07f_40 e = .opposed ↔ Violated check_3bab600ae07f_40 e :=
  conflict_iff _ _
example : tests check_3bab600ae07f_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第四十五条（节选）　安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的，生态环境主管部门应当会同农业农村、自然资源、水行政、林业等部门制定污染防治方案，并采取水质监测、径流控制、污染治理等措施。
条件下的两项义务
-/
def check_3bab600ae07f_45 : Branch := ⟨.dd, "安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的", "生态环境主管部门", "会同农业农村、自然资源、水行政、林业等部门制定污染防治方案", "采取水质监测、径流控制、污染治理等措施"⟩
theorem rule_3bab600ae07f_45 (e) :
    evaluate check_3bab600ae07f_45 e = .opposed ↔ Violated check_3bab600ae07f_45 e :=
  conflict_iff _ _
example : tests check_3bab600ae07f_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第六十四条（节选）　不予批准的，应当说明理由。
分句条件义务
-/
def check_0a3ad8d73c99_64 : Branch := ⟨.d, "不予批准的", "", "说明理由", ""⟩
theorem rule_0a3ad8d73c99_64 (e) :
    evaluate check_0a3ad8d73c99_64 e = .opposed ↔ Violated check_0a3ad8d73c99_64 e :=
  conflict_iff _ _
example : tests check_0a3ad8d73c99_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第八条（节选）　未履行如实告知或者风险提示义务的，应当依法承担赔偿责任。
分句条件义务
-/
def check_071ecaa0feff_8 : Branch := ⟨.d, "未履行如实告知或者风险提示义务的", "", "依法承担赔偿责任", ""⟩
theorem rule_071ecaa0feff_8 (e) :
    evaluate check_071ecaa0feff_8 e = .opposed ↔ Violated check_071ecaa0feff_8 e :=
  conflict_iff _ _
example : tests check_071ecaa0feff_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第四十一条（节选）　地方金融组织应当配合地方金融监管机构进行检查，不得拒绝、阻碍。
义务与禁止
-/
def check_071ecaa0feff_41 : Branch := ⟨.db, "", "地方金融组织", "配合地方金融监管机构进行检查", "拒绝、阻碍"⟩
theorem rule_071ecaa0feff_41 (e) :
    evaluate check_071ecaa0feff_41 e = .opposed ↔ Violated check_071ecaa0feff_41 e :=
  conflict_iff _ _
example : tests check_071ecaa0feff_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第二十条（节选）　迁移设区的市人民政府地震行政主管部门管理的地震监测设施的，应当报省人民政府地震行政主管部门批准，并报国务院地震行政主管部门备案；
条件下的两项义务
-/
def check_ea48909bb21a_20 : Branch := ⟨.dd, "迁移设区的市人民政府地震行政主管部门管理的地震监测设施的", "", "报省人民政府地震行政主管部门批准", "报国务院地震行政主管部门备案"⟩
theorem rule_ea48909bb21a_20 (e) :
    evaluate check_ea48909bb21a_20 e = .opposed ↔ Violated check_ea48909bb21a_20 e :=
  conflict_iff _ _
example : tests check_ea48909bb21a_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第十三条（节选）　确需改变的，应当先按照法定程序修改总体规划。
分句条件义务
-/
def check_7633544400d9_13 : Branch := ⟨.d, "确需改变的", "", "先按照法定程序修改总体规划", ""⟩
theorem rule_7633544400d9_13 (e) :
    evaluate check_7633544400d9_13 e = .opposed ↔ Violated check_7633544400d9_13 e :=
  conflict_iff _ _
example : tests check_7633544400d9_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第十一条（节选）　城市相关的国土空间规划经批准后，城市人民政府应当予以公布和宣传，并接受公众监督。
条件下的两项义务
-/
def check_64e2ab4459f9_11 : Branch := ⟨.dd, "城市相关的国土空间规划经批准后", "城市人民政府", "予以公布和宣传", "接受公众监督"⟩
theorem rule_64e2ab4459f9_11 (e) :
    evaluate check_64e2ab4459f9_11 e = .opposed ↔ Violated check_64e2ab4459f9_11 e :=
  conflict_iff _ _
example : tests check_64e2ab4459f9_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第二十一条（节选）　未经批准的，任何单位和个人不得挖掘。
分句条件禁止
-/
def check_64e2ab4459f9_21 : Branch := ⟨.b, "未经批准的", "任何单位和个人", "挖掘", ""⟩
theorem rule_64e2ab4459f9_21 (e) :
    evaluate check_64e2ab4459f9_21 e = .opposed ↔ Violated check_64e2ab4459f9_21 e :=
  conflict_iff _ _
example : tests check_64e2ab4459f9_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第四十一条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_64e2ab4459f9_41 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_64e2ab4459f9_41 (e) :
    evaluate check_64e2ab4459f9_41 e = .opposed ↔ Violated check_64e2ab4459f9_41 e :=
  conflict_iff _ _
example : tests check_64e2ab4459f9_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第三十三条（节选）　有关国家机关和人民团体收到当事人纠纷化解申请后，应当按照职责及时予以处理；
分句条件义务
-/
def check_9c7edd3960be_33 : Branch := ⟨.d, "有关国家机关和人民团体收到当事人纠纷化解申请后", "", "按照职责及时予以处理", ""⟩
theorem rule_9c7edd3960be_33 (e) :
    evaluate check_9c7edd3960be_33 e = .opposed ↔ Violated check_9c7edd3960be_33 e :=
  conflict_iff _ _
example : tests check_9c7edd3960be_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第十七条（节选）　医疗机构为妇女施行生育手术、特殊检查或者特殊治疗时，应当征得妇女本人明确同意；
分句条件义务
-/
def check_4a21d4f72ac0_17 : Branch := ⟨.d, "医疗机构为妇女施行生育手术、特殊检查或者特殊治疗时", "", "征得妇女本人明确同意", ""⟩
theorem rule_4a21d4f72ac0_17 (e) :
    evaluate check_4a21d4f72ac0_17 e = .opposed ↔ Violated check_4a21d4f72ac0_17 e :=
  conflict_iff _ _
example : tests check_4a21d4f72ac0_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第二十八条（节选）　县级以上人民政府在规划和建设基础设施、开展城市更新等项目时，应当按照相关规定配建育婴室和满足妇女需要的公共厕所等公共设施，提高女性厕位比例。
分句条件义务
-/
def check_4a21d4f72ac0_28 : Branch := ⟨.d, "县级以上人民政府在规划和建设基础设施、开展城市更新等项目时", "", "按照相关规定配建育婴室和满足妇女需要的公共厕所等公共设施，提高女性厕位比例", ""⟩
theorem rule_4a21d4f72ac0_28 (e) :
    evaluate check_4a21d4f72ac0_28 e = .opposed ↔ Violated check_4a21d4f72ac0_28 e :=
  conflict_iff _ _
example : tests check_4a21d4f72ac0_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第四十五条（节选）　未取得落户地农村集体经济组织成员身份的，原农村集体经济组织不得取消其成员身份。
分句条件禁止
-/
def check_4a21d4f72ac0_45 : Branch := ⟨.b, "未取得落户地农村集体经济组织成员身份的", "原农村集体经济组织", "取消其成员身份", ""⟩
theorem rule_4a21d4f72ac0_45 (e) :
    evaluate check_4a21d4f72ac0_45 e = .opposed ↔ Violated check_4a21d4f72ac0_45 e :=
  conflict_iff _ _
example : tests check_4a21d4f72ac0_45 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第五十七条（节选）　有关部门接到控告或者检举后，应当依法及时处理，并为控告人、检举人保密。
条件下的两项义务
-/
def check_4a21d4f72ac0_57 : Branch := ⟨.dd, "有关部门接到控告或者检举后", "", "依法及时处理", "为控告人、检举人保密"⟩
theorem rule_4a21d4f72ac0_57 (e) :
    evaluate check_4a21d4f72ac0_57 e = .opposed ↔ Violated check_4a21d4f72ac0_57 e :=
  conflict_iff _ _
example : tests check_4a21d4f72ac0_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第六十二条（节选）　受侵害妇女向农村土地承包仲裁机构申请仲裁或者向人民法院起诉的，农村土地承包仲裁机构或者人民法院应当依法受理。
分句条件义务
-/
def check_4a21d4f72ac0_62 : Branch := ⟨.d, "受侵害妇女向农村土地承包仲裁机构申请仲裁或者向人民法院起诉的", "农村土地承包仲裁机构或者人民法院", "依法受理", ""⟩
theorem rule_4a21d4f72ac0_62 (e) :
    evaluate check_4a21d4f72ac0_62 e = .opposed ↔ Violated check_4a21d4f72ac0_62 e :=
  conflict_iff _ _
example : tests check_4a21d4f72ac0_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第十条（节选）　在审查城镇居住区建设项目设计方案前，应当征求同级教育行政部门的意见。
分句条件义务
-/
def check_1aa457435d95_10 : Branch := ⟨.d, "在审查城镇居住区建设项目设计方案前", "", "征求同级教育行政部门的意见", ""⟩
theorem rule_1aa457435d95_10 (e) :
    evaluate check_1aa457435d95_10 e = .opposed ↔ Violated check_1aa457435d95_10 e :=
  conflict_iff _ _
example : tests check_1aa457435d95_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第十四条（节选）　居住区分期建设的，应当在首期建设配套幼儿园并同步验收。
分句条件义务
-/
def check_1aa457435d95_14 : Branch := ⟨.d, "居住区分期建设的", "", "在首期建设配套幼儿园并同步验收", ""⟩
theorem rule_1aa457435d95_14 (e) :
    evaluate check_1aa457435d95_14 e = .opposed ↔ Violated check_1aa457435d95_14 e :=
  conflict_iff _ _
example : tests check_1aa457435d95_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第二十一条（节选）　因公共利益需要征收幼儿园土地、房屋的，县级以上人民政府应当按照幼儿园布局规划和调整方案予以重建；
分句条件义务
-/
def check_1aa457435d95_21 : Branch := ⟨.d, "因公共利益需要征收幼儿园土地、房屋的", "县级以上人民政府", "按照幼儿园布局规划和调整方案予以重建", ""⟩
theorem rule_1aa457435d95_21 (e) :
    evaluate check_1aa457435d95_21 e = .opposed ↔ Violated check_1aa457435d95_21 e :=
  conflict_iff _ _
example : tests check_1aa457435d95_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第二十二条（节选）　存在重大安全隐患采取措施仍不能消除的，应当组织迁移或者关停。
分句条件义务
-/
def check_1aa457435d95_22 : Branch := ⟨.d, "存在重大安全隐患采取措施仍不能消除的", "", "组织迁移或者关停", ""⟩
theorem rule_1aa457435d95_22 (e) :
    evaluate check_1aa457435d95_22 e = .opposed ↔ Violated check_1aa457435d95_22 e :=
  conflict_iff _ _
example : tests check_1aa457435d95_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第二十六条（节选）　对不符合安全标准或者存在安全隐患的，应当停止使用、设置警示标识并及时加固、维修、改造、更换或者重建。
分句条件义务
-/
def check_a9a199b748f7_26 : Branch := ⟨.d, "对不符合安全标准或者存在安全隐患的", "", "停止使用、设置警示标识并及时加固、维修、改造、更换或者重建", ""⟩
theorem rule_a9a199b748f7_26 (e) :
    evaluate check_a9a199b748f7_26 e = .opposed ↔ Violated check_a9a199b748f7_26 e :=
  conflict_iff _ _
example : tests check_a9a199b748f7_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第四十一条（节选）　学校教师以及其他职工应当遵守职业道德和工作纪律，不得侮辱、殴打、体罚或者变相体罚学生；
义务与禁止
-/
def check_a9a199b748f7_41 : Branch := ⟨.db, "", "学校教师以及其他职工", "遵守职业道德和工作纪律", "侮辱、殴打、体罚或者变相体罚学生"⟩
theorem rule_a9a199b748f7_41 (e) :
    evaluate check_a9a199b748f7_41 e = .opposed ↔ Violated check_a9a199b748f7_41 e :=
  conflict_iff _ _
example : tests check_a9a199b748f7_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第四十六条（节选）　出现可能影响学校安全的自然灾害、事故灾难、公共卫生事件和社会安全事件风险时，县级以上人民政府负责突发事件应对工作的部门应当立即通知学校；
分句条件义务
-/
def check_a9a199b748f7_46 : Branch := ⟨.d, "出现可能影响学校安全的自然灾害、事故灾难、公共卫生事件和社会安全事件风险时", "县级以上人民政府负责突发事件应对工作的部门", "立即通知学校", ""⟩
theorem rule_a9a199b748f7_46 (e) :
    evaluate check_a9a199b748f7_46 e = .opposed ↔ Violated check_a9a199b748f7_46 e :=
  conflict_iff _ _
example : tests check_a9a199b748f7_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第十九条（节选）　从业人员在一百人以下的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_f2944509df6c_19 : Branch := ⟨.d, "从业人员在一百人以下的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_f2944509df6c_19 (e) :
    evaluate check_f2944509df6c_19 e = .opposed ↔ Violated check_f2944509df6c_19 e :=
  conflict_iff _ _
example : tests check_f2944509df6c_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第四十一条（节选）　发现事故隐患或者安全生产违法行为的，应当及时依法处理。
分句条件义务
-/
def check_f2944509df6c_41 : Branch := ⟨.d, "发现事故隐患或者安全生产违法行为的", "", "及时依法处理", ""⟩
theorem rule_f2944509df6c_41 (e) :
    evaluate check_f2944509df6c_41 e = .opposed ↔ Violated check_f2944509df6c_41 e :=
  conflict_iff _ _
example : tests check_f2944509df6c_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）。
两项禁止
-/
def check_7c497a7af6eb_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）"⟩
theorem rule_7c497a7af6eb_3 (e) :
    evaluate check_7c497a7af6eb_3 e = .opposed ↔ Violated check_7c497a7af6eb_3 e :=
  conflict_iff _ _
example : tests check_7c497a7af6eb_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第二十条（节选）　属于在其他固定宗教活动处所内建设的，应当报设区的市宗教事务部门审批。
分句条件义务
-/
def check_7c497a7af6eb_20 : Branch := ⟨.d, "属于在其他固定宗教活动处所内建设的", "", "报设区的市宗教事务部门审批", ""⟩
theorem rule_7c497a7af6eb_20 (e) :
    evaluate check_7c497a7af6eb_20 e = .opposed ↔ Violated check_7c497a7af6eb_20 e :=
  conflict_iff _ _
example : tests check_7c497a7af6eb_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第四十四条（节选）　任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产，不得损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物。
两项禁止
-/
def check_7c497a7af6eb_44 : Branch := ⟨.bb, "", "任何组织或者个人", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产", "损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物"⟩
theorem rule_7c497a7af6eb_44 (e) :
    evaluate check_7c497a7af6eb_44 e = .opposed ↔ Violated check_7c497a7af6eb_44 e :=
  conflict_iff _ _
example : tests check_7c497a7af6eb_44 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第五条（节选）　任何单位和个人不得对企业产品及其服务质量进行综合评价，不得开展带有排序、评比、推荐性质的企业或者商品信息发布活动；
两项禁止
-/
def check_cc2341f87d88_5 : Branch := ⟨.bb, "", "任何单位和个人", "对企业产品及其服务质量进行综合评价", "开展带有排序、评比、推荐性质的企业或者商品信息发布活动"⟩
theorem rule_cc2341f87d88_5 (e) :
    evaluate check_cc2341f87d88_5 e = .opposed ↔ Violated check_cc2341f87d88_5 e :=
  conflict_iff _ _
example : tests check_cc2341f87d88_5 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第六条（节选）　发包方以家庭承包方式发包农村土地的，应当按照本集体经济组织成员人数平均分配，发包到户。
分句条件义务
-/
def check_8d42223c7d3d_6 : Branch := ⟨.d, "发包方以家庭承包方式发包农村土地的", "", "按照本集体经济组织成员人数平均分配，发包到户", ""⟩
theorem rule_8d42223c7d3d_6 (e) :
    evaluate check_8d42223c7d3d_6 e = .opposed ↔ Violated check_8d42223c7d3d_6 e :=
  conflict_iff _ _
example : tests check_8d42223c7d3d_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第九条（节选）　承包方应当按照承包合同的约定利用土地，不得弃耕撂荒。
义务与禁止
-/
def check_8d42223c7d3d_9 : Branch := ⟨.db, "", "承包方", "按照承包合同的约定利用土地", "弃耕撂荒"⟩
theorem rule_8d42223c7d3d_9 (e) :
    evaluate check_8d42223c7d3d_9 e = .opposed ↔ Violated check_8d42223c7d3d_9 e :=
  conflict_iff _ _
example : tests check_8d42223c7d3d_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第三十二条（节选）　建设项目可行性研究论证时，应当按照本办法第二十四条规定的权限，向县级以上人民政府土地行政主管部门提出建设项目用地预审申请。
分句条件义务
-/
def check_feb9c044a4c4_32 : Branch := ⟨.d, "建设项目可行性研究论证时", "", "按照本办法第二十四条规定的权限，向县级以上人民政府土地行政主管部门提出建设项目用地预审申请", ""⟩
theorem rule_feb9c044a4c4_32 (e) :
    evaluate check_feb9c044a4c4_32 e = .opposed ↔ Violated check_feb9c044a4c4_32 e :=
  conflict_iff _ _
example : tests check_feb9c044a4c4_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第三十五条（节选）　以划拨方式取得的土地使用权转让时，应当向县级以上人民政府土地行政主管部门提出申请，按本办法第二十四条规定的权限报经批准。
分句条件义务
-/
def check_feb9c044a4c4_35 : Branch := ⟨.d, "以划拨方式取得的土地使用权转让时", "", "向县级以上人民政府土地行政主管部门提出申请，按本办法第二十四条规定的权限报经批准", ""⟩
theorem rule_feb9c044a4c4_35 (e) :
    evaluate check_feb9c044a4c4_35 e = .opposed ↔ Violated check_feb9c044a4c4_35 e :=
  conflict_iff _ _
example : tests check_feb9c044a4c4_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第三十一条（节选）　需要提交居民会议或者居民代表会议的，应当召集会议讨论决定。
分句条件义务
-/
def check_4af06e34dada_31 : Branch := ⟨.d, "需要提交居民会议或者居民代表会议的", "", "召集会议讨论决定", ""⟩
theorem rule_4af06e34dada_31 (e) :
    evaluate check_4af06e34dada_31 e = .opposed ↔ Violated check_4af06e34dada_31 e :=
  conflict_iff _ _
example : tests check_4af06e34dada_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第十一条（节选）　用人单位有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_b99f33e7e036_11 : Branch := ⟨.d, "用人单位有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_b99f33e7e036_11 (e) :
    evaluate check_b99f33e7e036_11 e = .opposed ↔ Violated check_b99f33e7e036_11 e :=
  conflict_iff _ _
example : tests check_b99f33e7e036_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第三十七条（节选）　任何单位和个人不得擅自拆除工人文化宫等职工服务设施，不得擅自改变其功能、用途或者妨碍其正常运行；
两项禁止
-/
def check_b99f33e7e036_37 : Branch := ⟨.bb, "", "任何单位和个人", "擅自拆除工人文化宫等职工服务设施", "擅自改变其功能、用途或者妨碍其正常运行"⟩
theorem rule_b99f33e7e036_37 (e) :
    evaluate check_b99f33e7e036_37 e = .opposed ↔ Violated check_b99f33e7e036_37 e :=
  conflict_iff _ _
example : tests check_b99f33e7e036_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第四十三条（节选）　需要提交村民会议或者村民代表会议的，应当召集会议讨论决定。
分句条件义务
-/
def check_6b19ac689f38_43 : Branch := ⟨.d, "需要提交村民会议或者村民代表会议的", "", "召集会议讨论决定", ""⟩
theorem rule_6b19ac689f38_43 (e) :
    evaluate check_6b19ac689f38_43 e = .opposed ↔ Violated check_6b19ac689f38_43 e :=
  conflict_iff _ _
example : tests check_6b19ac689f38_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第二十九条（节选）　造成污染的，应当赔偿损失。
分句条件义务
-/
def check_18009cbf8e22_29 : Branch := ⟨.d, "造成污染的", "", "赔偿损失", ""⟩
theorem rule_18009cbf8e22_29 (e) :
    evaluate check_18009cbf8e22_29 e = .opposed ↔ Violated check_18009cbf8e22_29 e :=
  conflict_iff _ _
example : tests check_18009cbf8e22_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第十五条（节选）　需要变更开采范围的，应当报省国土资源行政主管部门审批，并报省人民政府煤炭管理部门备案。
条件下的两项义务
-/
def check_f44f060c38a5_15 : Branch := ⟨.dd, "需要变更开采范围的", "", "报省国土资源行政主管部门审批", "报省人民政府煤炭管理部门备案"⟩
theorem rule_f44f060c38a5_15 (e) :
    evaluate check_f44f060c38a5_15 e = .opposed ↔ Violated check_f44f060c38a5_15 e :=
  conflict_iff _ _
example : tests check_f44f060c38a5_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第三十条（节选）　需要搬迁的，应当按照国家和省的有关规定进行补偿；
分句条件义务
-/
def check_f44f060c38a5_30 : Branch := ⟨.d, "需要搬迁的", "", "按照国家和省的有关规定进行补偿", ""⟩
theorem rule_f44f060c38a5_30 (e) :
    evaluate check_f44f060c38a5_30 e = .opposed ↔ Violated check_f44f060c38a5_30 e :=
  conflict_iff _ _
example : tests check_f44f060c38a5_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第十九条（节选）　驾驶人驾驶机动车上道路行驶前，应当对机动车的安全技术性能进行认真检查；
分句条件义务
-/
def check_f8d99323e4e3_19 : Branch := ⟨.d, "驾驶人驾驶机动车上道路行驶前", "", "对机动车的安全技术性能进行认真检查", ""⟩
theorem rule_f8d99323e4e3_19 (e) :
    evaluate check_f8d99323e4e3_19 e = .opposed ↔ Violated check_f8d99323e4e3_19 e :=
  conflict_iff _ _
example : tests check_f8d99323e4e3_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第二十三条（节选）　对不符合条件的，应当向申请人说明不予登记的理由。
分句条件义务
-/
def check_f8d99323e4e3_23 : Branch := ⟨.d, "对不符合条件的", "", "向申请人说明不予登记的理由", ""⟩
theorem rule_f8d99323e4e3_23 (e) :
    evaluate check_f8d99323e4e3_23 e = .opposed ↔ Violated check_f8d99323e4e3_23 e :=
  conflict_iff _ _
example : tests check_f8d99323e4e3_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第二十四条（节选）　任何单位和个人不得伪造、变造、买卖非机动车号牌或者使用伪造、变造的非机动车号牌，不得使用其他非机动车的号牌。
两项禁止
-/
def check_f8d99323e4e3_24 : Branch := ⟨.bb, "", "任何单位和个人", "伪造、变造、买卖非机动车号牌或者使用伪造、变造的非机动车号牌", "使用其他非机动车的号牌"⟩
theorem rule_f8d99323e4e3_24 (e) :
    evaluate check_f8d99323e4e3_24 e = .opposed ↔ Violated check_f8d99323e4e3_24 e :=
  conflict_iff _ _
example : tests check_f8d99323e4e3_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第六十三条（节选）　公安机关交通管理部门经过调查后，应当根据当事人的行为对发生交通事故所起的作用以及过错的严重程度，确定当事人的责任。
分句条件义务
-/
def check_f8d99323e4e3_63 : Branch := ⟨.d, "公安机关交通管理部门经过调查后", "", "根据当事人的行为对发生交通事故所起的作用以及过错的严重程度，确定当事人的责任", ""⟩
theorem rule_f8d99323e4e3_63 (e) :
    evaluate check_f8d99323e4e3_63 e = .opposed ↔ Violated check_f8d99323e4e3_63 e :=
  conflict_iff _ _
example : tests check_f8d99323e4e3_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第七十八条（节选）　未经审核或者经审核不符合要求的，不得作为行政处罚的证据。
分句条件禁止
-/
def check_f8d99323e4e3_78 : Branch := ⟨.b, "未经审核或者经审核不符合要求的", "", "作为行政处罚的证据", ""⟩
theorem rule_f8d99323e4e3_78 (e) :
    evaluate check_f8d99323e4e3_78 e = .opposed ↔ Violated check_f8d99323e4e3_78 e :=
  conflict_iff _ _
example : tests check_f8d99323e4e3_78 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第十八条（节选）　人工繁育省重点保护野生动物的，应当经县级人民政府野生动物保护主管部门批准，并取得人工繁育许可证。
条件下的两项义务
-/
def check_4f44749c8740_18 : Branch := ⟨.dd, "人工繁育省重点保护野生动物的", "", "经县级人民政府野生动物保护主管部门批准", "取得人工繁育许可证"⟩
theorem rule_4f44749c8740_18 (e) :
    evaluate check_4f44749c8740_18 e = .opposed ↔ Violated check_4f44749c8740_18 e :=
  conflict_iff _ _
example : tests check_4f44749c8740_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第四条（节选）　编制国土空间规划和其他涉及防洪的综合性、专业性规划以及进行重大建设项目布局时，应当与水资源条件和防洪要求相适应，并进行科学论证。
条件下的两项义务
-/
def check_765f52c60101_4 : Branch := ⟨.dd, "编制国土空间规划和其他涉及防洪的综合性、专业性规划以及进行重大建设项目布局时", "", "与水资源条件和防洪要求相适应", "进行科学论证"⟩
theorem rule_765f52c60101_4 (e) :
    evaluate check_765f52c60101_4 e = .opposed ↔ Violated check_765f52c60101_4 e :=
  conflict_iff _ _
example : tests check_765f52c60101_4 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第二十一条（节选）　未经批准的，建设单位不得开工建设。
分句条件禁止
-/
def check_765f52c60101_21 : Branch := ⟨.b, "未经批准的", "建设单位", "开工建设", ""⟩
theorem rule_765f52c60101_21 (e) :
    evaluate check_765f52c60101_21 e = .opposed ↔ Violated check_765f52c60101_21 e :=
  conflict_iff _ _
example : tests check_765f52c60101_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第三十二条（节选）　审计机关认为被审计单位执行的上级主管部门有关财政收支、财务收支的规定与法律、法规相抵触的，应当建议有关主管部门纠正；
分句条件义务
-/
def check_a35c85e95ada_32 : Branch := ⟨.d, "审计机关认为被审计单位执行的上级主管部门有关财政收支、财务收支的规定与法律、法规相抵触的", "", "建议有关主管部门纠正", ""⟩
theorem rule_a35c85e95ada_32 (e) :
    evaluate check_a35c85e95ada_32 e = .opposed ↔ Violated check_a35c85e95ada_32 e :=
  conflict_iff _ _
example : tests check_a35c85e95ada_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第四十一条（节选）　审计机关移送有关主管机关、单位纠正、处理、处罚、追究有关人员责任的，有关主管机关、单位应当依法及时作出处理，并将处理结果书面告知审计机关。
条件下的两项义务
-/
def check_a35c85e95ada_41 : Branch := ⟨.dd, "审计机关移送有关主管机关、单位纠正、处理、处罚、追究有关人员责任的", "有关主管机关、单位", "依法及时作出处理", "将处理结果书面告知审计机关"⟩
theorem rule_a35c85e95ada_41 (e) :
    evaluate check_a35c85e95ada_41 e = .opposed ↔ Violated check_a35c85e95ada_41 e :=
  conflict_iff _ _
example : tests check_a35c85e95ada_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第十六条（节选）　未成年人的父母或者其他监护人在家庭教育过程中，不得采取溺爱、放任等不适当的方式，不得实施家庭暴力。
条件下的两项禁止
-/
def check_472da91e071c_16 : Branch := ⟨.bb, "未成年人的父母或者其他监护人在家庭教育过程中", "", "采取溺爱、放任等不适当的方式", "实施家庭暴力"⟩
theorem rule_472da91e071c_16 (e) :
    evaluate check_472da91e071c_16 e = .opposed ↔ Violated check_472da91e071c_16 e :=
  conflict_iff _ _
example : tests check_472da91e071c_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第四十五条（节选）　发现有关单位未尽到未成年人教育、管理、救助、看护等职责的，应当及时向有关单位发出司法建议。
分句条件义务
-/
def check_472da91e071c_45 : Branch := ⟨.d, "发现有关单位未尽到未成年人教育、管理、救助、看护等职责的", "", "及时向有关单位发出司法建议", ""⟩
theorem rule_472da91e071c_45 (e) :
    evaluate check_472da91e071c_45 e = .opposed ↔ Violated check_472da91e071c_45 e :=
  conflict_iff _ _
example : tests check_472da91e071c_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第二十二条（节选）　建设单位需要综合采用未中标的勘察、设计方案内容的，应当征得该勘察、设计方案投标人的同意，并向其支付使用费。
条件下的两项义务
-/
def check_a1f0a083c243_22 : Branch := ⟨.dd, "建设单位需要综合采用未中标的勘察、设计方案内容的", "", "征得该勘察、设计方案投标人的同意", "向其支付使用费"⟩
theorem rule_a1f0a083c243_22 (e) :
    evaluate check_a1f0a083c243_22 e = .opposed ↔ Violated check_a1f0a083c243_22 e :=
  conflict_iff _ _
example : tests check_a1f0a083c243_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第二十八条（节选）　建设单位与建设工程勘察、设计项目承包企业应当执行国家和省规定的建设工程勘察、设计收费标准，不得违反规定压低建设工程勘察费、设计费。
义务与禁止
-/
def check_a1f0a083c243_28 : Branch := ⟨.db, "", "建设单位与建设工程勘察、设计项目承包企业", "执行国家和省规定的建设工程勘察、设计收费标准", "违反规定压低建设工程勘察费、设计费"⟩
theorem rule_a1f0a083c243_28 (e) :
    evaluate check_a1f0a083c243_28 e = .opposed ↔ Violated check_a1f0a083c243_28 e :=
  conflict_iff _ _
example : tests check_a1f0a083c243_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第十三条（节选）　灾害性地震发生后，当地人民政府应当及时组织对地震灾区抗震设防要求进行复核；
分句条件义务
-/
def check_6d8e39b17234_13 : Branch := ⟨.d, "灾害性地震发生后", "当地人民政府", "及时组织对地震灾区抗震设防要求进行复核", ""⟩
theorem rule_6d8e39b17234_13 (e) :
    evaluate check_6d8e39b17234_13 e = .opposed ↔ Violated check_6d8e39b17234_13 e :=
  conflict_iff _ _
example : tests check_6d8e39b17234_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第二十九条（节选）　建设单位组织工程竣工验收时，应当将建设工程执行抗震设防要求和抗震设防技术标准的情况，纳入竣工验收内容。
分句条件义务
-/
def check_6d8e39b17234_29 : Branch := ⟨.d, "建设单位组织工程竣工验收时", "", "将建设工程执行抗震设防要求和抗震设防技术标准的情况，纳入竣工验收内容", ""⟩
theorem rule_6d8e39b17234_29 (e) :
    evaluate check_6d8e39b17234_29 e = .opposed ↔ Violated check_6d8e39b17234_29 e :=
  conflict_iff _ _
example : tests check_6d8e39b17234_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第三十七条（节选）　需要进行实体检测的，应当由具有资质的工程质量检测机构进行检测。
分句条件义务
-/
def check_6d8e39b17234_37 : Branch := ⟨.d, "需要进行实体检测的", "", "由具有资质的工程质量检测机构进行检测", ""⟩
theorem rule_6d8e39b17234_37 (e) :
    evaluate check_6d8e39b17234_37 e = .opposed ↔ Violated check_6d8e39b17234_37 e :=
  conflict_iff _ _
example : tests check_6d8e39b17234_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
