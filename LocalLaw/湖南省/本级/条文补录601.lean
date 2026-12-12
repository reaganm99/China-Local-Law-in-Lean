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

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第七条（节选）　确需改建的，应当依法向船舶检验机构申请建造检验。
分句条件义务
-/
def check_2916068213cd_7 : Branch := ⟨.d, "确需改建的", "", "依法向船舶检验机构申请建造检验", ""⟩
theorem rule_2916068213cd_7 (e) :
    evaluate check_2916068213cd_7 e = .opposed ↔ Violated check_2916068213cd_7 e :=
  conflict_iff _ _
example : tests check_2916068213cd_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第十六条（节选）　签单人员应当如实记录渡运情况，不得弄虚作假；
义务与禁止
-/
def check_2916068213cd_16 : Branch := ⟨.db, "", "签单人员", "如实记录渡运情况", "弄虚作假"⟩
theorem rule_2916068213cd_16 (e) :
    evaluate check_2916068213cd_16 e = .opposed ↔ Violated check_2916068213cd_16 e :=
  conflict_iff _ _
example : tests check_2916068213cd_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第六条（节选）　规划建设五千人以上居民住宅区的，应当规划配置幼儿园；
分句条件义务
-/
def check_a8312104dc2c_6 : Branch := ⟨.d, "规划建设五千人以上居民住宅区的", "", "规划配置幼儿园", ""⟩
theorem rule_a8312104dc2c_6 (e) :
    evaluate check_a8312104dc2c_6 e = .opposed ↔ Violated check_a8312104dc2c_6 e :=
  conflict_iff _ _
example : tests check_a8312104dc2c_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第十一条（节选）　任何单位和个人不得擅自改变规划预留的中小学校、幼儿园建设用地用途，不得侵占其界线范围内的土地。
两项禁止
-/
def check_a8312104dc2c_11 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变规划预留的中小学校、幼儿园建设用地用途", "侵占其界线范围内的土地"⟩
theorem rule_a8312104dc2c_11 (e) :
    evaluate check_a8312104dc2c_11 e = .opposed ↔ Violated check_a8312104dc2c_11 e :=
  conflict_iff _ _
example : tests check_a8312104dc2c_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第十六条（节选）　开发建设单位未按照约定配套建设、移交中小学校、幼儿园的，应当依法承担违约责任，有关人民政府依法将其录入不诚信企业名单。
分句条件义务
-/
def check_a8312104dc2c_16 : Branch := ⟨.d, "开发建设单位未按照约定配套建设、移交中小学校、幼儿园的", "", "依法承担违约责任，有关人民政府依法将其录入不诚信企业名单", ""⟩
theorem rule_a8312104dc2c_16 (e) :
    evaluate check_a8312104dc2c_16 e = .opposed ↔ Violated check_a8312104dc2c_16 e :=
  conflict_iff _ _
example : tests check_a8312104dc2c_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第十九条（节选）　超过通行标准的，不得行驶。
分句条件禁止
-/
def check_d40ee9839b61_19 : Branch := ⟨.b, "超过通行标准的", "", "行驶", ""⟩
theorem rule_d40ee9839b61_19 (e) :
    evaluate check_d40ee9839b61_19 e = .opposed ↔ Violated check_d40ee9839b61_19 e :=
  conflict_iff _ _
example : tests check_d40ee9839b61_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第二十三条（节选）　任何单位和个人造成乡村公路损坏的，应当恢复原状；
分句条件义务
-/
def check_d40ee9839b61_23 : Branch := ⟨.d, "任何单位和个人造成乡村公路损坏的", "", "恢复原状", ""⟩
theorem rule_d40ee9839b61_23 (e) :
    evaluate check_d40ee9839b61_23 e = .opposed ↔ Violated check_d40ee9839b61_23 e :=
  conflict_iff _ _
example : tests check_d40ee9839b61_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第十五条（节选）　乡镇人民代表大会会议审议议案和报告时，本级人民政府领导人员应当到会听取意见、回答询问；
分句条件义务
-/
def check_42ec4a660a56_15 : Branch := ⟨.d, "乡镇人民代表大会会议审议议案和报告时", "本级人民政府领导人员", "到会听取意见、回答询问", ""⟩
theorem rule_42ec4a660a56_15 (e) :
    evaluate check_42ec4a660a56_15 e = .opposed ↔ Violated check_42ec4a660a56_15 e :=
  conflict_iff _ _
example : tests check_42ec4a660a56_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第二十六条（节选）　质询案以口头答复的，应当由本级人民政府的负责人到会答复；
分句条件义务
-/
def check_42ec4a660a56_26 : Branch := ⟨.d, "质询案以口头答复的", "", "由本级人民政府的负责人到会答复", ""⟩
theorem rule_42ec4a660a56_26 (e) :
    evaluate check_42ec4a660a56_26 e = .opposed ↔ Violated check_42ec4a660a56_26 e :=
  conflict_iff _ _
example : tests check_42ec4a660a56_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第二十五条（节选）　未列入预算的，不得购置。
分句条件禁止
-/
def check_a3165bd450e6_25 : Branch := ⟨.b, "未列入预算的", "", "购置", ""⟩
theorem rule_a3165bd450e6_25 (e) :
    evaluate check_a3165bd450e6_25 e = .opposed ↔ Violated check_a3165bd450e6_25 e :=
  conflict_iff _ _
example : tests check_a3165bd450e6_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第三十六条（节选）　乡镇人民政府及其工作机构、有关单位应当严格遵守财政法律、法规，不得提供虚假信息资料或者以虚假经济业务事项、虚假资料进行会计核算。
义务与禁止
-/
def check_a3165bd450e6_36 : Branch := ⟨.db, "", "乡镇人民政府及其工作机构、有关单位", "严格遵守财政法律、法规", "提供虚假信息资料或者以虚假经济业务事项、虚假资料进行会计核算"⟩
theorem rule_a3165bd450e6_36 (e) :
    evaluate check_a3165bd450e6_36 e = .opposed ↔ Violated check_a3165bd450e6_36 e :=
  conflict_iff _ _
example : tests check_a3165bd450e6_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第六条（节选）　公路改建、扩建工程或者航道疏浚工程开工前，建设单位应当向当地人民政府有关部门报告，配合其采取交通管制措施。
分句条件义务
-/
def check_402b560b7c07_6 : Branch := ⟨.d, "公路改建、扩建工程或者航道疏浚工程开工前", "建设单位", "向当地人民政府有关部门报告，配合其采取交通管制措施", ""⟩
theorem rule_402b560b7c07_6 (e) :
    evaluate check_402b560b7c07_6 e = .opposed ↔ Violated check_402b560b7c07_6 e :=
  conflict_iff _ _
example : tests check_402b560b7c07_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第二十二条（节选）　对实名检举和投诉的，应当及时答复。
分句条件义务
-/
def check_402b560b7c07_22 : Branch := ⟨.d, "对实名检举和投诉的", "", "及时答复", ""⟩
theorem rule_402b560b7c07_22 (e) :
    evaluate check_402b560b7c07_22 e = .opposed ↔ Violated check_402b560b7c07_22 e :=
  conflict_iff _ _
example : tests check_402b560b7c07_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第二十七条（节选）　省人民代表大会常务委员会通过人事任免案后，应当按有关规定发出人事任免通知，并抄送有关单位。
条件下的两项义务
-/
def check_6b30b4b9e108_27 : Branch := ⟨.dd, "省人民代表大会常务委员会通过人事任免案后", "", "按有关规定发出人事任免通知", "抄送有关单位"⟩
theorem rule_6b30b4b9e108_27 (e) :
    evaluate check_6b30b4b9e108_27 e = .opposed ↔ Violated check_6b30b4b9e108_27 e :=
  conflict_iff _ _
example : tests check_6b30b4b9e108_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第十七条（节选）　没有规定报告期限的，应当在决议、决定生效后六个月内向省人大常委会报告。
分句条件义务
-/
def check_89b11d5aa2ba_17 : Branch := ⟨.d, "没有规定报告期限的", "", "在决议、决定生效后六个月内向省人大常委会报告", ""⟩
theorem rule_89b11d5aa2ba_17 (e) :
    evaluate check_89b11d5aa2ba_17 e = .opposed ↔ Violated check_89b11d5aa2ba_17 e :=
  conflict_iff _ _
example : tests check_89b11d5aa2ba_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第十八条（节选）　列席会议的人员因特殊原因不能列席会议的，应当在会议召开的五日前通过省人民代表大会常务委员会办事机构办理请假手续；
分句条件义务
-/
def check_af71b7de1f3a_18 : Branch := ⟨.d, "列席会议的人员因特殊原因不能列席会议的", "", "在会议召开的五日前通过省人民代表大会常务委员会办事机构办理请假手续", ""⟩
theorem rule_af71b7de1f3a_18 (e) :
    evaluate check_af71b7de1f3a_18 e = .opposed ↔ Violated check_af71b7de1f3a_18 e :=
  conflict_iff _ _
example : tests check_af71b7de1f3a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第二十五条（节选）　省人民代表大会审议议案时，有关机关负责人必须到会听取代表的意见，并向大会提供有关资料。
条件下的两项义务
-/
def check_af71b7de1f3a_25 : Branch := ⟨.dd, "省人民代表大会审议议案时", "有关机关负责人", "到会听取代表的意见", "向大会提供有关资料"⟩
theorem rule_af71b7de1f3a_25 (e) :
    evaluate check_af71b7de1f3a_25 e = .opposed ↔ Violated check_af71b7de1f3a_25 e :=
  conflict_iff _ _
example : tests check_af71b7de1f3a_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第八条（节选）　与接受成本监审的经营者有利害关系的，应当回避。
分句条件义务
-/
def check_44b241a4025d_8 : Branch := ⟨.d, "与接受成本监审的经营者有利害关系的", "", "回避", ""⟩
theorem rule_44b241a4025d_8 (e) :
    evaluate check_44b241a4025d_8 e = .opposed ↔ Violated check_44b241a4025d_8 e :=
  conflict_iff _ _
example : tests check_44b241a4025d_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第九条（节选）　各级人民政府以及有关部门应当坚持平等对待各类所有制市场主体，不得违法对市场主体在资质资格获取、招标投标、政府采购、权益保护等方面设置差别化待遇；
义务与禁止
-/
def check_383ee5cc2574_9 : Branch := ⟨.db, "", "各级人民政府以及有关部门", "坚持平等对待各类所有制市场主体", "违法对市场主体在资质资格获取、招标投标、政府采购、权益保护等方面设置差别化待遇"⟩
theorem rule_383ee5cc2574_9 (e) :
    evaluate check_383ee5cc2574_9 e = .opposed ↔ Violated check_383ee5cc2574_9 e :=
  conflict_iff _ _
example : tests check_383ee5cc2574_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第五十二条（节选）　无法解决的，应当及时告知并说明情况。
分句条件义务
-/
def check_383ee5cc2574_52 : Branch := ⟨.d, "无法解决的", "", "及时告知并说明情况", ""⟩
theorem rule_383ee5cc2574_52 (e) :
    evaluate check_383ee5cc2574_52 e = .opposed ↔ Violated check_383ee5cc2574_52 e :=
  conflict_iff _ _
example : tests check_383ee5cc2574_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第十二条（节选）　损坏体育设施的，应当依法赔偿。
分句条件义务
-/
def check_673dbdadd69f_12 : Branch := ⟨.d, "损坏体育设施的", "", "依法赔偿", ""⟩
theorem rule_673dbdadd69f_12 (e) :
    evaluate check_673dbdadd69f_12 e = .opposed ↔ Violated check_673dbdadd69f_12 e :=
  conflict_iff _ _
example : tests check_673dbdadd69f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第十二条（节选）　农业机械被征用后毁损灭失的，应当按照有关规定给予补偿。
分句条件义务
-/
def check_45a90e957fdf_12 : Branch := ⟨.d, "农业机械被征用后毁损灭失的", "", "按照有关规定给予补偿", ""⟩
theorem rule_45a90e957fdf_12 (e) :
    evaluate check_45a90e957fdf_12 e = .opposed ↔ Violated check_45a90e957fdf_12 e :=
  conflict_iff _ _
example : tests check_45a90e957fdf_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第二十七条（节选）　发生农业机械安全事故后，当事人不得逃逸，不得破坏、伪造现场或者毁灭证据。
条件下的两项禁止
-/
def check_45a90e957fdf_27 : Branch := ⟨.bb, "发生农业机械安全事故后", "当事人", "逃逸", "破坏、伪造现场或者毁灭证据"⟩
theorem rule_45a90e957fdf_27 (e) :
    evaluate check_45a90e957fdf_27 e = .opposed ↔ Violated check_45a90e957fdf_27 e :=
  conflict_iff _ _
example : tests check_45a90e957fdf_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第九条（节选）　提供城镇垃圾、粉煤灰和污泥用作农用肥料的，应当符合国家有关标准；
分句条件义务
-/
def check_0da9261f43f9_9 : Branch := ⟨.d, "提供城镇垃圾、粉煤灰和污泥用作农用肥料的", "", "符合国家有关标准", ""⟩
theorem rule_0da9261f43f9_9 (e) :
    evaluate check_0da9261f43f9_9 e = .opposed ↔ Violated check_0da9261f43f9_9 e :=
  conflict_iff _ _
example : tests check_0da9261f43f9_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第十五条（节选）　向农田灌溉渠道排放工业废水、城市和工矿区生活污水、畜禽养殖和屠宰场粪便污水的，应当保证其下游最近灌溉取水点的水质符合国家规定的农田灌溉水质标准，并经农业行政主管部门组织监测；
条件下的两项义务
-/
def check_0da9261f43f9_15 : Branch := ⟨.dd, "向农田灌溉渠道排放工业废水、城市和工矿区生活污水、畜禽养殖和屠宰场粪便污水的", "", "保证其下游最近灌溉取水点的水质符合国家规定的农田灌溉水质标准", "经农业行政主管部门组织监测"⟩
theorem rule_0da9261f43f9_15 (e) :
    evaluate check_0da9261f43f9_15 e = .opposed ↔ Violated check_0da9261f43f9_15 e :=
  conflict_iff _ _
example : tests check_0da9261f43f9_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第二十一条（节选）　没有国家标准、行业标准或者地方标准的，应当制定企业标准并报当地人民政府标准化主管部门和主管农村能源工作的部门备案。
分句条件义务
-/
def check_3c4cde2b26c8_21 : Branch := ⟨.d, "没有国家标准、行业标准或者地方标准的", "", "制定企业标准并报当地人民政府标准化主管部门和主管农村能源工作的部门备案", ""⟩
theorem rule_3c4cde2b26c8_21 (e) :
    evaluate check_3c4cde2b26c8_21 e = .opposed ↔ Violated check_3c4cde2b26c8_21 e :=
  conflict_iff _ _
example : tests check_3c4cde2b26c8_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第二十一条（节选）　不能当场处理的，应当按规定及时立案。
分句条件义务
-/
def check_869b89dc5a13_21 : Branch := ⟨.d, "不能当场处理的", "", "按规定及时立案", ""⟩
theorem rule_869b89dc5a13_21 (e) :
    evaluate check_869b89dc5a13_21 e = .opposed ↔ Violated check_869b89dc5a13_21 e :=
  conflict_iff _ _
example : tests check_869b89dc5a13_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第十八条（节选）　确需改变用途的，应当征得捐赠人的书面同意。
分句条件义务
-/
def check_34028403cd11_18 : Branch := ⟨.d, "确需改变用途的", "", "征得捐赠人的书面同意", ""⟩
theorem rule_34028403cd11_18 (e) :
    evaluate check_34028403cd11_18 e = .opposed ↔ Violated check_34028403cd11_18 e :=
  conflict_iff _ _
example : tests check_34028403cd11_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第十条（节选）　未经法定程序批准，任何单位和个人不得随意拆除或者改动。
分句条件禁止
-/
def check_2190882a59d1_10 : Branch := ⟨.b, "未经法定程序批准", "任何单位和个人", "随意拆除或者改动", ""⟩
theorem rule_2190882a59d1_10 (e) :
    evaluate check_2190882a59d1_10 e = .opposed ↔ Violated check_2190882a59d1_10 e :=
  conflict_iff _ _
example : tests check_2190882a59d1_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第三十一条（节选）　因出让或者变相出让行为给行政相对人造成损失的，应当依法予以赔偿；
分句条件义务
-/
def check_2190882a59d1_31 : Branch := ⟨.d, "因出让或者变相出让行为给行政相对人造成损失的", "", "依法予以赔偿", ""⟩
theorem rule_2190882a59d1_31 (e) :
    evaluate check_2190882a59d1_31 e = .opposed ↔ Violated check_2190882a59d1_31 e :=
  conflict_iff _ _
example : tests check_2190882a59d1_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第二十九条（节选）　开展专题调查研究后，应当提出报告印发常务委员会会议；
分句条件义务
-/
def check_937e2cef25da_29 : Branch := ⟨.d, "开展专题调查研究后", "", "提出报告印发常务委员会会议", ""⟩
theorem rule_937e2cef25da_29 (e) :
    evaluate check_937e2cef25da_29 e = .opposed ↔ Violated check_937e2cef25da_29 e :=
  conflict_iff _ _
example : tests check_937e2cef25da_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第三十六条（节选）　执法检查方案要求自查的，人民政府、监察委员会、人民法院或者人民检察院应当对照法律法规规定的职责，认真组织自查。
分句条件义务
-/
def check_937e2cef25da_36 : Branch := ⟨.d, "执法检查方案要求自查的", "人民政府、监察委员会、人民法院或者人民检察院", "对照法律法规规定的职责，认真组织自查", ""⟩
theorem rule_937e2cef25da_36 (e) :
    evaluate check_937e2cef25da_36 e = .opposed ↔ Violated check_937e2cef25da_36 e :=
  conflict_iff _ _
example : tests check_937e2cef25da_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第五十条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_937e2cef25da_50 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_937e2cef25da_50 (e) :
    evaluate check_937e2cef25da_50 e = .opposed ↔ Violated check_937e2cef25da_50 e :=
  conflict_iff _ _
example : tests check_937e2cef25da_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第五十五条（节选）　特定问题的调查委员会进行调查时，有关单位和个人应当如实提供有关情况和材料，不得拒绝。
条件下的义务与禁止
-/
def check_937e2cef25da_55 : Branch := ⟨.db, "特定问题的调查委员会进行调查时", "有关单位和个人", "如实提供有关情况和材料", "拒绝"⟩
theorem rule_937e2cef25da_55 (e) :
    evaluate check_937e2cef25da_55 e = .opposed ↔ Violated check_937e2cef25da_55 e :=
  conflict_iff _ _
example : tests check_937e2cef25da_55 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第二十六条（节选）　若有迁入、迁出、死亡的，应当予以补登或者除名；
分句条件义务
-/
def check_27397d0c188a_26 : Branch := ⟨.d, "若有迁入、迁出、死亡的", "", "予以补登或者除名", ""⟩
theorem rule_27397d0c188a_26 (e) :
    evaluate check_27397d0c188a_26 e = .opposed ↔ Violated check_27397d0c188a_26 e :=
  conflict_iff _ _
example : tests check_27397d0c188a_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第七条（节选）　新建、改建、扩建经过噪声敏感建筑物集中区域的高速公路、城市高架、铁路和城市轨道交通线路等的，建设单位应当在可能造成噪声污染的重点路段采取设置隔声屏障、铺设低噪声路面、建设生态隔离带等减少振动、降低噪声的污染防治措施，符合有关交通基础设施工程技术规范以及标准要求。
分句条件义务
-/
def check_6363cb16537e_7 : Branch := ⟨.d, "新建、改建、扩建经过噪声敏感建筑物集中区域的高速公路、城市高架、铁路和城市轨道交通线路等的", "建设单位", "在可能造成噪声污染的重点路段采取设置隔声屏障、铺设低噪声路面、建设生态隔离带等减少振动、降低噪声的污染防治措施，符合有关交通基础设施工程技术规范以及标准要求", ""⟩
theorem rule_6363cb16537e_7 (e) :
    evaluate check_6363cb16537e_7 e = .opposed ↔ Violated check_6363cb16537e_7 e :=
  conflict_iff _ _
example : tests check_6363cb16537e_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第九条（节选）　因铁路运行排放噪声造成严重污染的，铁路运输企业和县级以上人民政府应当对噪声污染情况进行调查，制定噪声污染综合治理方案。
分句条件义务
-/
def check_6363cb16537e_9 : Branch := ⟨.d, "因铁路运行排放噪声造成严重污染的", "铁路运输企业和县级以上人民政府", "对噪声污染情况进行调查，制定噪声污染综合治理方案", ""⟩
theorem rule_6363cb16537e_9 (e) :
    evaluate check_6363cb16537e_9 e = .opposed ↔ Violated check_6363cb16537e_9 e :=
  conflict_iff _ _
example : tests check_6363cb16537e_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第十三条（节选）　土地开发整理项目设计批准后，不得擅自变更；
分句条件禁止
-/
def check_1cfac0445d67_13 : Branch := ⟨.b, "土地开发整理项目设计批准后", "", "擅自变更", ""⟩
theorem rule_1cfac0445d67_13 (e) :
    evaluate check_1cfac0445d67_13 e = .opposed ↔ Violated check_1cfac0445d67_13 e :=
  conflict_iff _ _
example : tests check_1cfac0445d67_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第十九条（节选）　土地开发整理项目竣工后，土地开发整理机构应当向批准立项的自然资源行政部门申请验收；
分句条件义务
-/
def check_1cfac0445d67_19 : Branch := ⟨.d, "土地开发整理项目竣工后", "土地开发整理机构", "向批准立项的自然资源行政部门申请验收", ""⟩
theorem rule_1cfac0445d67_19 (e) :
    evaluate check_1cfac0445d67_19 e = .opposed ↔ Violated check_1cfac0445d67_19 e :=
  conflict_iff _ _
example : tests check_1cfac0445d67_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第二十条（节选）　土地开发整理项目竣工验收后，土地开发整理机构应当按照土地权属，及时将土地和有关设施移交给乡镇人民政府、村民委员会或者村民小组。
分句条件义务
-/
def check_1cfac0445d67_20 : Branch := ⟨.d, "土地开发整理项目竣工验收后", "土地开发整理机构", "按照土地权属，及时将土地和有关设施移交给乡镇人民政府、村民委员会或者村民小组", ""⟩
theorem rule_1cfac0445d67_20 (e) :
    evaluate check_1cfac0445d67_20 e = .opposed ↔ Violated check_1cfac0445d67_20 e :=
  conflict_iff _ _
example : tests check_1cfac0445d67_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第十一条（节选）　拒不纠正的，应当提请本级人民政府依法予以查处。
分句条件义务
-/
def check_5139f0d95453_11 : Branch := ⟨.d, "拒不纠正的", "", "提请本级人民政府依法予以查处", ""⟩
theorem rule_5139f0d95453_11 (e) :
    evaluate check_5139f0d95453_11 e = .opposed ↔ Violated check_5139f0d95453_11 e :=
  conflict_iff _ _
example : tests check_5139f0d95453_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第二十六条（节选）　在查处土地违法案件中需要对有关国家工作人员给予行政处分的，土地管理部门应当按照管理权限，及时将处理建议书和其他有关材料移送其任免机关或者行政监察部门；
分句条件义务
-/
def check_5139f0d95453_26 : Branch := ⟨.d, "在查处土地违法案件中需要对有关国家工作人员给予行政处分的", "土地管理部门", "按照管理权限，及时将处理建议书和其他有关材料移送其任免机关或者行政监察部门", ""⟩
theorem rule_5139f0d95453_26 (e) :
    evaluate check_5139f0d95453_26 e = .opposed ↔ Violated check_5139f0d95453_26 e :=
  conflict_iff _ _
example : tests check_5139f0d95453_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第十七条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_fc8a9b27dd84_17 : Branch := ⟨.d, "对不列入常务委员会会议议程的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_fc8a9b27dd84_17 (e) :
    evaluate check_fc8a9b27dd84_17 e = .opposed ↔ Violated check_fc8a9b27dd84_17 e :=
  conflict_iff _ _
example : tests check_fc8a9b27dd84_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第二十三条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
分句条件义务
-/
def check_fc8a9b27dd84_23 : Branch := ⟨.d, "对有关专门委员会的审议意见没有采纳的", "", "向有关专门委员会反馈", ""⟩
theorem rule_fc8a9b27dd84_23 (e) :
    evaluate check_fc8a9b27dd84_23 e = .opposed ↔ Violated check_fc8a9b27dd84_23 e :=
  conflict_iff _ _
example : tests check_fc8a9b27dd84_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第四十四条（节选）　对与宪法、法律、行政法规和本省的地方性法规不抵触的，应当在收到报请批准报告之日起四个月内予以批准；
分句条件义务
-/
def check_fc8a9b27dd84_44 : Branch := ⟨.d, "对与宪法、法律、行政法规和本省的地方性法规不抵触的", "", "在收到报请批准报告之日起四个月内予以批准", ""⟩
theorem rule_fc8a9b27dd84_44 (e) :
    evaluate check_fc8a9b27dd84_44 e = .opposed ↔ Violated check_fc8a9b27dd84_44 e :=
  conflict_iff _ _
example : tests check_fc8a9b27dd84_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第二十条（节选）　被约谈人员应当接受约谈并如实回答约谈事项，不得推诿或者无故拖延。
义务与禁止
-/
def check_3267d4dc36fb_20 : Branch := ⟨.db, "", "被约谈人员", "接受约谈并如实回答约谈事项", "推诿或者无故拖延"⟩
theorem rule_3267d4dc36fb_20 (e) :
    evaluate check_3267d4dc36fb_20 e = .opposed ↔ Violated check_3267d4dc36fb_20 e :=
  conflict_iff _ _
example : tests check_3267d4dc36fb_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第十三条（节选）　开采矿产资源造成矿山地质环境破坏的，应当及时向所在地人民政府地质环境主管部门报告。
分句条件义务
-/
def check_d18d4c4b1a83_13 : Branch := ⟨.d, "开采矿产资源造成矿山地质环境破坏的", "", "及时向所在地人民政府地质环境主管部门报告", ""⟩
theorem rule_d18d4c4b1a83_13 (e) :
    evaluate check_d18d4c4b1a83_13 e = .opposed ↔ Violated check_d18d4c4b1a83_13 e :=
  conflict_iff _ _
example : tests check_d18d4c4b1a83_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第十八条（节选）　确实无法避开的，应当经批准设立该地质遗迹保护区的人民政府审核同意，并采取保护地质遗迹的措施。
条件下的两项义务
-/
def check_d18d4c4b1a83_18 : Branch := ⟨.dd, "确实无法避开的", "", "经批准设立该地质遗迹保护区的人民政府审核同意", "采取保护地质遗迹的措施"⟩
theorem rule_d18d4c4b1a83_18 (e) :
    evaluate check_d18d4c4b1a83_18 e = .opposed ↔ Violated check_d18d4c4b1a83_18 e :=
  conflict_iff _ _
example : tests check_d18d4c4b1a83_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第二十条（节选）　因教学、科研需要采集地质遗迹标本和化石的，应当经所在地县级以上人民政府地质环境主管部门批准；
分句条件义务
-/
def check_d18d4c4b1a83_20 : Branch := ⟨.d, "因教学、科研需要采集地质遗迹标本和化石的", "", "经所在地县级以上人民政府地质环境主管部门批准", ""⟩
theorem rule_d18d4c4b1a83_20 (e) :
    evaluate check_d18d4c4b1a83_20 e = .opposed ↔ Violated check_d18d4c4b1a83_20 e :=
  conflict_iff _ _
example : tests check_d18d4c4b1a83_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第二十七条（节选）　有关人民政府及部门接到报告后，应当根据实际情况，及时组织受到地质灾害威胁的人员转移到安全地带；
分句条件义务
-/
def check_d18d4c4b1a83_27 : Branch := ⟨.d, "有关人民政府及部门接到报告后", "", "根据实际情况，及时组织受到地质灾害威胁的人员转移到安全地带", ""⟩
theorem rule_d18d4c4b1a83_27 (e) :
    evaluate check_d18d4c4b1a83_27 e = .opposed ↔ Violated check_d18d4c4b1a83_27 e :=
  conflict_iff _ _
example : tests check_d18d4c4b1a83_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第十九条（节选）　任何单位和个人不得擅自占用城市公共绿地，不得损毁城市花草树木和绿化设施。
两项禁止
-/
def check_c80f74b9c063_19 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用城市公共绿地", "损毁城市花草树木和绿化设施"⟩
theorem rule_c80f74b9c063_19 (e) :
    evaluate check_c80f74b9c063_19 e = .opposed ↔ Violated check_c80f74b9c063_19 e :=
  conflict_iff _ _
example : tests check_c80f74b9c063_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第二十一条（节选）　超过三个月不能开工建设的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_c80f74b9c063_21 : Branch := ⟨.d, "超过三个月不能开工建设的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_c80f74b9c063_21 (e) :
    evaluate check_c80f74b9c063_21 e = .opposed ↔ Violated check_c80f74b9c063_21 e :=
  conflict_iff _ _
example : tests check_c80f74b9c063_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第三十一条（节选）　对尚未使用的，供水、供电、供气、通信等相关单位不得办理供应或者接入手续。
分句条件禁止
-/
def check_c80f74b9c063_31 : Branch := ⟨.b, "对尚未使用的", "供水、供电、供气、通信等相关单位", "办理供应或者接入手续", ""⟩
theorem rule_c80f74b9c063_31 (e) :
    evaluate check_c80f74b9c063_31 e = .opposed ↔ Violated check_c80f74b9c063_31 e :=
  conflict_iff _ _
example : tests check_c80f74b9c063_31 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省城镇污水管网建设运行管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c46fd33116c80
原文节选
第八条（节选）　现有污水处理厂暂未实行厂网一体化、专业化运行维护的，应当逐步实行。
分句条件义务
-/
def check_461b81911116_8 : Branch := ⟨.d, "现有污水处理厂暂未实行厂网一体化、专业化运行维护的", "", "逐步实行", ""⟩
theorem rule_461b81911116_8 (e) :
    evaluate check_461b81911116_8 e = .opposed ↔ Violated check_461b81911116_8 e :=
  conflict_iff _ _
example : tests check_461b81911116_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第二十一条（节选）　造成损失的，应当依法赔偿。
分句条件义务
-/
def check_5265bac1856e_21 : Branch := ⟨.d, "造成损失的", "", "依法赔偿", ""⟩
theorem rule_5265bac1856e_21 (e) :
    evaluate check_5265bac1856e_21 e = .opposed ↔ Violated check_5265bac1856e_21 e :=
  conflict_iff _ _
example : tests check_5265bac1856e_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第五条（节选）　各级人民政府在编制土地利用总体规划时，应当将基本农田保护作为规划的一项重要内容，明确基本农田保护布局安排、数量指标和质量要求。
分句条件义务
-/
def check_4dcc74973216_5 : Branch := ⟨.d, "各级人民政府在编制土地利用总体规划时", "", "将基本农田保护作为规划的一项重要内容，明确基本农田保护布局安排、数量指标和质量要求", ""⟩
theorem rule_4dcc74973216_5 (e) :
    evaluate check_4dcc74973216_5 e = .opposed ↔ Violated check_4dcc74973216_5 e :=
  conflict_iff _ _
example : tests check_4dcc74973216_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第十一条（节选）　确实没有条件开垦或者经省人民政府土地行政主管部门会同农业行政主管部门验收确认开垦的耕地不符合数量、质量要求的，应当按照《湖南省实施〈中华人民共和国土地管理法〉办法》的规定缴纳耕地开垦费，专款用于开垦新的耕地。
分句条件义务
-/
def check_4dcc74973216_11 : Branch := ⟨.d, "确实没有条件开垦或者经省人民政府土地行政主管部门会同农业行政主管部门验收确认开垦的耕地不符合数量、质量要求的", "", "按照《湖南省实施〈中华人民共和国土地管理法〉办法》的规定缴纳耕地开垦费，专款用于开垦新的耕地", ""⟩
theorem rule_4dcc74973216_11 (e) :
    evaluate check_4dcc74973216_11 e = .opposed ↔ Violated check_4dcc74973216_11 e :=
  conflict_iff _ _
example : tests check_4dcc74973216_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第十二条（节选）　无法修复的，建设单位或者个人应当按修复被损坏设施所需费用向受损单位补偿。
分句条件义务
-/
def check_4dcc74973216_12 : Branch := ⟨.d, "无法修复的", "建设单位或者个人", "按修复被损坏设施所需费用向受损单位补偿", ""⟩
theorem rule_4dcc74973216_12 (e) :
    evaluate check_4dcc74973216_12 e = .opposed ↔ Violated check_4dcc74973216_12 e :=
  conflict_iff _ _
example : tests check_4dcc74973216_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第三十条（节选）　有关单位或者个人应当配合行政执法人员依法执行职务，不得拒绝和阻碍。
义务与禁止
-/
def check_a23e6517915b_30 : Branch := ⟨.db, "", "有关单位或者个人", "配合行政执法人员依法执行职务", "拒绝和阻碍"⟩
theorem rule_a23e6517915b_30 (e) :
    evaluate check_a23e6517915b_30 e = .opposed ↔ Violated check_a23e6517915b_30 e :=
  conflict_iff _ _
example : tests check_a23e6517915b_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第十条（节选）　没有成立项目法人的，项目主管部门应当会同移民区和移民安置区县级以上人民政府委托具有相应资质的设计单位根据移民安置规划大纲编制移民安置规划。
分句条件义务
-/
def check_154248f7cd84_10 : Branch := ⟨.d, "没有成立项目法人的", "项目主管部门", "会同移民区和移民安置区县级以上人民政府委托具有相应资质的设计单位根据移民安置规划大纲编制移民安置规划", ""⟩
theorem rule_154248f7cd84_10 (e) :
    evaluate check_154248f7cd84_10 e = .opposed ↔ Violated check_154248f7cd84_10 e :=
  conflict_iff _ _
example : tests check_154248f7cd84_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第二十一条（节选）　水库淹没区和工程建设征用土地的范围公告后，任何单位和个人不得擅自在淹没线以下新建、扩建和改建项目；
分句条件禁止
-/
def check_154248f7cd84_21 : Branch := ⟨.b, "水库淹没区和工程建设征用土地的范围公告后", "任何单位和个人", "擅自在淹没线以下新建、扩建和改建项目", ""⟩
theorem rule_154248f7cd84_21 (e) :
    evaluate check_154248f7cd84_21 e = .opposed ↔ Violated check_154248f7cd84_21 e :=
  conflict_iff _ _
example : tests check_154248f7cd84_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第三十三条（节选）　确需调整或者修改的，应当报原批准机关批准。
分句条件义务
-/
def check_154248f7cd84_33 : Branch := ⟨.d, "确需调整或者修改的", "", "报原批准机关批准", ""⟩
theorem rule_154248f7cd84_33 (e) :
    evaluate check_154248f7cd84_33 e = .opposed ↔ Violated check_154248f7cd84_33 e :=
  conflict_iff _ _
example : tests check_154248f7cd84_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第十三条（节选）　已经建成的，设区的市、自治州、县（市、区）人民政府应当依法关停，并予以处理。
条件下的两项义务
-/
def check_f247cf0f2efd_13 : Branch := ⟨.dd, "已经建成的", "设区的市、自治州、县（市、区）人民政府", "依法关停", "予以处理"⟩
theorem rule_f247cf0f2efd_13 (e) :
    evaluate check_f247cf0f2efd_13 e = .opposed ↔ Violated check_f247cf0f2efd_13 e :=
  conflict_iff _ _
example : tests check_f247cf0f2efd_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第十九条（节选）　超过规定排放标准的，应当进行设备更新、维修或者采用污染控制技术等措施；
分句条件义务
-/
def check_f247cf0f2efd_19 : Branch := ⟨.d, "超过规定排放标准的", "", "进行设备更新、维修或者采用污染控制技术等措施", ""⟩
theorem rule_f247cf0f2efd_19 (e) :
    evaluate check_f247cf0f2efd_19 e = .opposed ↔ Violated check_f247cf0f2efd_19 e :=
  conflict_iff _ _
example : tests check_f247cf0f2efd_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第二十一条（节选）　排放不合格的，不得使用。
分句条件禁止
-/
def check_f247cf0f2efd_21 : Branch := ⟨.b, "排放不合格的", "", "使用", ""⟩
theorem rule_f247cf0f2efd_21 (e) :
    evaluate check_f247cf0f2efd_21 e = .opposed ↔ Violated check_f247cf0f2efd_21 e :=
  conflict_iff _ _
example : tests check_f247cf0f2efd_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第六条（节选）　当发生伤害事故时，应当及时采取措施救助受伤害学生。
分句条件义务
-/
def check_9d2f422ff47c_6 : Branch := ⟨.d, "当发生伤害事故时", "", "及时采取措施救助受伤害学生", ""⟩
theorem rule_9d2f422ff47c_6 (e) :
    evaluate check_9d2f422ff47c_6 e = .opposed ↔ Violated check_9d2f422ff47c_6 e :=
  conflict_iff _ _
example : tests check_9d2f422ff47c_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第三十六条（节选）　学生人身伤害事故发生后，学校和学生、学生父母或者监护人应当协商解决；
分句条件义务
-/
def check_9d2f422ff47c_36 : Branch := ⟨.d, "学生人身伤害事故发生后", "学校和学生、学生父母或者监护人", "协商解决", ""⟩
theorem rule_9d2f422ff47c_36 (e) :
    evaluate check_9d2f422ff47c_36 e = .opposed ↔ Violated check_9d2f422ff47c_36 e :=
  conflict_iff _ _
example : tests check_9d2f422ff47c_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第十四条（节选）　从业人员在一百人以下的，应当配备专职或者兼职安全生产管理人员。
分句条件义务
-/
def check_a33ab50857a3_14 : Branch := ⟨.d, "从业人员在一百人以下的", "", "配备专职或者兼职安全生产管理人员", ""⟩
theorem rule_a33ab50857a3_14 (e) :
    evaluate check_a33ab50857a3_14 e = .opposed ↔ Violated check_a33ab50857a3_14 e :=
  conflict_iff _ _
example : tests check_a33ab50857a3_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第二十五条（节选）　从业人员发现事故隐患的，应当立即采取措施消除；
分句条件义务
-/
def check_a33ab50857a3_25 : Branch := ⟨.d, "从业人员发现事故隐患的", "", "立即采取措施消除", ""⟩
theorem rule_a33ab50857a3_25 (e) :
    evaluate check_a33ab50857a3_25 e = .opposed ↔ Violated check_a33ab50857a3_25 e :=
  conflict_iff _ _
example : tests check_a33ab50857a3_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第四十九条（节选）　事故发生单位负责人及其他有关人员应当如实提供相关资料，不得编造、篡改、毁弃与事故有关的原始资料；
义务与禁止
-/
def check_a33ab50857a3_49 : Branch := ⟨.db, "", "事故发生单位负责人及其他有关人员", "如实提供相关资料", "编造、篡改、毁弃与事故有关的原始资料"⟩
theorem rule_a33ab50857a3_49 (e) :
    evaluate check_a33ab50857a3_49 e = .opposed ↔ Violated check_a33ab50857a3_49 e :=
  conflict_iff _ _
example : tests check_a33ab50857a3_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第五十一条（节选）　发生生产安全事故、造成人员伤害需要抢救治疗的，事故发生单位应当及时组织抢救治疗并支付医疗救治、事故救援、善后处理、险情处置等必要费用，并依法给予赔偿。
条件下的两项义务
-/
def check_a33ab50857a3_51 : Branch := ⟨.dd, "发生生产安全事故、造成人员伤害需要抢救治疗的", "事故发生单位", "及时组织抢救治疗并支付医疗救治、事故救援、善后处理、险情处置等必要费用", "依法给予赔偿"⟩
theorem rule_a33ab50857a3_51 (e) :
    evaluate check_a33ab50857a3_51 e = .opposed ↔ Violated check_a33ab50857a3_51 e :=
  conflict_iff _ _
example : tests check_a33ab50857a3_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第二条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）。
两项禁止
-/
def check_39a4b2aab65b_2 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）"⟩
theorem rule_39a4b2aab65b_2 (e) :
    evaluate check_39a4b2aab65b_2 e = .opposed ↔ Violated check_39a4b2aab65b_2 e :=
  conflict_iff _ _
example : tests check_39a4b2aab65b_2 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第二十四条（节选）　宗教团体未按规定办理注销登记手续的，登记管理机关应当告知其在规定期限内依法办理；
分句条件义务
-/
def check_39a4b2aab65b_24 : Branch := ⟨.d, "宗教团体未按规定办理注销登记手续的", "登记管理机关", "告知其在规定期限内依法办理", ""⟩
theorem rule_39a4b2aab65b_24 (e) :
    evaluate check_39a4b2aab65b_24 e = .opposed ↔ Violated check_39a4b2aab65b_24 e :=
  conflict_iff _ _
example : tests check_39a4b2aab65b_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第三十七条（节选）　任何组织和个人不得支持或者参与违法宗教活动，不得为违法宗教活动提供场所、设施、资金及其他便利条件。
两项禁止
-/
def check_39a4b2aab65b_37 : Branch := ⟨.bb, "", "任何组织和个人", "支持或者参与违法宗教活动", "为违法宗教活动提供场所、设施、资金及其他便利条件"⟩
theorem rule_39a4b2aab65b_37 (e) :
    evaluate check_39a4b2aab65b_37 e = .opposed ↔ Violated check_39a4b2aab65b_37 e :=
  conflict_iff _ _
example : tests check_39a4b2aab65b_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第十七条（节选）　确实不能满足需要的，应当按照项目建设时序，及时安排年度建设用地计划指标。
分句条件义务
-/
def check_9df1f1e7481e_17 : Branch := ⟨.d, "确实不能满足需要的", "", "按照项目建设时序，及时安排年度建设用地计划指标", ""⟩
theorem rule_9df1f1e7481e_17 (e) :
    evaluate check_9df1f1e7481e_17 e = .opposed ↔ Violated check_9df1f1e7481e_17 e :=
  conflict_iff _ _
example : tests check_9df1f1e7481e_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第二十九条（节选）　行业协会、商会等社会组织应当坚持入会自愿、退会自由的原则，不得依托政府部门、利用垄断优势和行业影响力强制、变相强制中小企业入会或者阻碍中小企业退会。
义务与禁止
-/
def check_9df1f1e7481e_29 : Branch := ⟨.db, "", "行业协会、商会等社会组织", "坚持入会自愿、退会自由的原则", "依托政府部门、利用垄断优势和行业影响力强制、变相强制中小企业入会或者阻碍中小企业退会"⟩
theorem rule_9df1f1e7481e_29 (e) :
    evaluate check_9df1f1e7481e_29 e = .opposed ↔ Violated check_9df1f1e7481e_29 e :=
  conflict_iff _ _
example : tests check_9df1f1e7481e_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第十条（节选）　被监护人辍学的，应当督促其及时复学。
分句条件义务
-/
def check_86fa7b368847_10 : Branch := ⟨.d, "被监护人辍学的", "", "督促其及时复学", ""⟩
theorem rule_86fa7b368847_10 (e) :
    evaluate check_86fa7b368847_10 e = .opposed ↔ Violated check_86fa7b368847_10 e :=
  conflict_iff _ _
example : tests check_86fa7b368847_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第三十一条（节选）　教师经考核不能胜任教育教学工作的，县级人民政府教育行政部门应当及时组织培训；
分句条件义务
-/
def check_86fa7b368847_31 : Branch := ⟨.d, "教师经考核不能胜任教育教学工作的", "县级人民政府教育行政部门", "及时组织培训", ""⟩
theorem rule_86fa7b368847_31 (e) :
    evaluate check_86fa7b368847_31 e = .opposed ↔ Violated check_86fa7b368847_31 e :=
  conflict_iff _ _
example : tests check_86fa7b368847_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第十三条（节选）　不具备设置条件的，应当委托经批准设立的从事会计代理记账业务的中介机构代理记账。
分句条件义务
-/
def check_a645d43621d8_13 : Branch := ⟨.d, "不具备设置条件的", "", "委托经批准设立的从事会计代理记账业务的中介机构代理记账", ""⟩
theorem rule_a645d43621d8_13 (e) :
    evaluate check_a645d43621d8_13 e = .opposed ↔ Violated check_a645d43621d8_13 e :=
  conflict_iff _ _
example : tests check_a645d43621d8_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第二十四条（节选）　财政部门或者其他有关部门经查证确属错误处理的，应当责成所在单位及时纠正，并依法追究有关责任人员的责任。
条件下的两项义务
-/
def check_a645d43621d8_24 : Branch := ⟨.dd, "财政部门或者其他有关部门经查证确属错误处理的", "", "责成所在单位及时纠正", "依法追究有关责任人员的责任"⟩
theorem rule_a645d43621d8_24 (e) :
    evaluate check_a645d43621d8_24 e = .opposed ↔ Violated check_a645d43621d8_24 e :=
  conflict_iff _ _
example : tests check_a645d43621d8_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第十三条（节选）　通过招标未实现转化的，有关行政部门应当组织进行示范推广，并将示范推广结果向社会公布。
条件下的两项义务
-/
def check_47414119b925_13 : Branch := ⟨.dd, "通过招标未实现转化的", "有关行政部门", "组织进行示范推广", "将示范推广结果向社会公布"⟩
theorem rule_47414119b925_13 (e) :
    evaluate check_47414119b925_13 e = .opposed ↔ Violated check_47414119b925_13 e :=
  conflict_iff _ _
example : tests check_47414119b925_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第二十二条（节选）　需延长收费年限的，应当报原批准机关批准。
分句条件义务
-/
def check_34628f8b2e6d_22 : Branch := ⟨.d, "需延长收费年限的", "", "报原批准机关批准", ""⟩
theorem rule_34628f8b2e6d_22 (e) :
    evaluate check_34628f8b2e6d_22 e = .opposed ↔ Violated check_34628f8b2e6d_22 e :=
  conflict_iff _ _
example : tests check_34628f8b2e6d_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第二十二条（节选）　承包方应当依法保护和合理利用土地，不得改变土地的农业用途；
义务与禁止
-/
def check_48c22238d545_22 : Branch := ⟨.db, "", "承包方", "依法保护和合理利用土地", "改变土地的农业用途"⟩
theorem rule_48c22238d545_22 (e) :
    evaluate check_48c22238d545_22 e = .opposed ↔ Violated check_48c22238d545_22 e :=
  conflict_iff _ _
example : tests check_48c22238d545_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第三十一条（节选）　未向承包方颁发土地承包经营权证或者林权证等证书的，应当在本办法实施后六个月内，依照本办法第九条规定补发证书。
分句条件义务
-/
def check_48c22238d545_31 : Branch := ⟨.d, "未向承包方颁发土地承包经营权证或者林权证等证书的", "", "在本办法实施后六个月内，依照本办法第九条规定补发证书", ""⟩
theorem rule_48c22238d545_31 (e) :
    evaluate check_48c22238d545_31 e = .opposed ↔ Violated check_48c22238d545_31 e :=
  conflict_iff _ _
example : tests check_48c22238d545_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第十条（节选）　农民专业合作社成员将其账户内记载的出资额和公积金份额转让给本社其他成员的，应当向农民专业合作社提出申请，办理个人账户变更手续。
分句条件义务
-/
def check_f303f6afd141_10 : Branch := ⟨.d, "农民专业合作社成员将其账户内记载的出资额和公积金份额转让给本社其他成员的", "", "向农民专业合作社提出申请，办理个人账户变更手续", ""⟩
theorem rule_f303f6afd141_10 (e) :
    evaluate check_f303f6afd141_10 e = .opposed ↔ Violated check_f303f6afd141_10 e :=
  conflict_iff _ _
example : tests check_f303f6afd141_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第十一条（节选）　学校、幼儿园、医疗机构、社会工作服务机构、救助管理机构、福利机构和村（居）民委员会及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的，应当及时向公安机关报案；
分句条件义务
-/
def check_953d6b5ac9f7_11 : Branch := ⟨.d, "学校、幼儿园、医疗机构、社会工作服务机构、救助管理机构、福利机构和村（居）民委员会及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的", "", "及时向公安机关报案", ""⟩
theorem rule_953d6b5ac9f7_11 (e) :
    evaluate check_953d6b5ac9f7_11 e = .opposed ↔ Violated check_953d6b5ac9f7_11 e :=
  conflict_iff _ _
example : tests check_953d6b5ac9f7_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第二十一条（节选）　未粘贴登记标志的，不得使用。
分句条件禁止
-/
def check_22c157c3bc7f_21 : Branch := ⟨.b, "未粘贴登记标志的", "", "使用", ""⟩
theorem rule_22c157c3bc7f_21 (e) :
    evaluate check_22c157c3bc7f_21 e = .opposed ↔ Violated check_22c157c3bc7f_21 e :=
  conflict_iff _ _
example : tests check_22c157c3bc7f_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第十条（节选）　县级以上人民政府及其有关部门在审批或者登记台湾同胞投资事项时，应当在规定期限内办理相关手续；
分句条件义务
-/
def check_48b801e6f720_10 : Branch := ⟨.d, "县级以上人民政府及其有关部门在审批或者登记台湾同胞投资事项时", "", "在规定期限内办理相关手续", ""⟩
theorem rule_48b801e6f720_10 (e) :
    evaluate check_48b801e6f720_10 e = .opposed ↔ Violated check_48b801e6f720_10 e :=
  conflict_iff _ _
example : tests check_48b801e6f720_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第十八条（节选）　县级以上人民政府及其有关部门应当为台湾同胞投资企业的产品进入市场提供便利，不得限制台湾同胞投资企业产品进入本地市场。
义务与禁止
-/
def check_48b801e6f720_18 : Branch := ⟨.db, "", "县级以上人民政府及其有关部门", "为台湾同胞投资企业的产品进入市场提供便利", "限制台湾同胞投资企业产品进入本地市场"⟩
theorem rule_48b801e6f720_18 (e) :
    evaluate check_48b801e6f720_18 e = .opposed ↔ Violated check_48b801e6f720_18 e :=
  conflict_iff _ _
example : tests check_48b801e6f720_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第二十九条（节选）　生态环境主管部门采取查封、扣押措施的，应当依法履行相关程序，并出具查封、扣押清单。
条件下的两项义务
-/
def check_fc4674586c53_29 : Branch := ⟨.dd, "生态环境主管部门采取查封、扣押措施的", "", "依法履行相关程序", "出具查封、扣押清单"⟩
theorem rule_fc4674586c53_29 (e) :
    evaluate check_fc4674586c53_29 e = .opposed ↔ Violated check_fc4674586c53_29 e :=
  conflict_iff _ _
example : tests check_fc4674586c53_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第十五条（节选）　确需使用汉语拼音的，应当正确规范，且不得单独使用。
条件下的义务与禁止
-/
def check_113011d98c25_15 : Branch := ⟨.db, "确需使用汉语拼音的", "", "正确规范", "单独使用"⟩
theorem rule_113011d98c25_15 (e) :
    evaluate check_113011d98c25_15 e = .opposed ↔ Violated check_113011d98c25_15 e :=
  conflict_iff _ _
example : tests check_113011d98c25_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第四十八条（节选）　逾期不改正的，应当依法查处，同时按照规定向本级人民政府或者上级主管部门报告；
分句条件义务
-/
def check_291b9d3cfd4d_48 : Branch := ⟨.d, "逾期不改正的", "", "依法查处，同时按照规定向本级人民政府或者上级主管部门报告", ""⟩
theorem rule_291b9d3cfd4d_48 (e) :
    evaluate check_291b9d3cfd4d_48 e = .opposed ↔ Violated check_291b9d3cfd4d_48 e :=
  conflict_iff _ _
example : tests check_291b9d3cfd4d_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第五十条（节选）　省人民政府自然资源主管部门进行督察时，设区的市（自治州）、县（市、区）人民政府及其有关部门应当配合；
分句条件义务
-/
def check_291b9d3cfd4d_50 : Branch := ⟨.d, "省人民政府自然资源主管部门进行督察时", "设区的市（自治州）、县（市、区）人民政府及其有关部门", "配合", ""⟩
theorem rule_291b9d3cfd4d_50 (e) :
    evaluate check_291b9d3cfd4d_50 e = .opposed ↔ Violated check_291b9d3cfd4d_50 e :=
  conflict_iff _ _
example : tests check_291b9d3cfd4d_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第三十五条（节选）　地下空间与地面建设工程一并开发利用的，应当与地面建设工程一并办理规划审批手续；
分句条件义务
-/
def check_b1c5fb2e22f5_35 : Branch := ⟨.d, "地下空间与地面建设工程一并开发利用的", "", "与地面建设工程一并办理规划审批手续", ""⟩
theorem rule_b1c5fb2e22f5_35 (e) :
    evaluate check_b1c5fb2e22f5_35 e = .opposed ↔ Violated check_b1c5fb2e22f5_35 e :=
  conflict_iff _ _
example : tests check_b1c5fb2e22f5_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第四十四条（节选）　发现违法建设的，应当责令当事人停止建设；
分句条件义务
-/
def check_b1c5fb2e22f5_44 : Branch := ⟨.d, "发现违法建设的", "", "责令当事人停止建设", ""⟩
theorem rule_b1c5fb2e22f5_44 (e) :
    evaluate check_b1c5fb2e22f5_44 e = .opposed ↔ Violated check_b1c5fb2e22f5_44 e :=
  conflict_iff _ _
example : tests check_b1c5fb2e22f5_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第二十条（节选）　遭受家庭暴力或者面临家庭暴力现实危险的妇女及其近亲属或者监护人向人民法院申请人身安全保护令的，人民法院应当依法及时受理；
分句条件义务
-/
def check_e1ec24e0b964_20 : Branch := ⟨.d, "遭受家庭暴力或者面临家庭暴力现实危险的妇女及其近亲属或者监护人向人民法院申请人身安全保护令的", "人民法院", "依法及时受理", ""⟩
theorem rule_e1ec24e0b964_20 (e) :
    evaluate check_e1ec24e0b964_20 e = .opposed ↔ Violated check_e1ec24e0b964_20 e :=
  conflict_iff _ _
example : tests check_e1ec24e0b964_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第四条（节选）　企业、事业单位、机关有工会会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_5b42be4ab311_4 : Branch := ⟨.d, "企业、事业单位、机关有工会会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_5b42be4ab311_4 (e) :
    evaluate check_5b42be4ab311_4 e = .opposed ↔ Violated check_5b42be4ab311_4 e :=
  conflict_iff _ _
example : tests check_5b42be4ab311_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第十五条（节选）　未经县级以上人民政府批准，不得拆迁、挖掘。
分句条件禁止
-/
def check_b1fc0502039e_15 : Branch := ⟨.b, "未经县级以上人民政府批准", "", "拆迁、挖掘", ""⟩
theorem rule_b1fc0502039e_15 (e) :
    evaluate check_b1fc0502039e_15 e = .opposed ↔ Violated check_b1fc0502039e_15 e :=
  conflict_iff _ _
example : tests check_b1fc0502039e_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第十六条（节选）　升大学时，应当按照国家有关规定给予加分照顾。
分句条件义务
-/
def check_b1fc0502039e_16 : Branch := ⟨.d, "升大学时", "", "按照国家有关规定给予加分照顾", ""⟩
theorem rule_b1fc0502039e_16 (e) :
    evaluate check_b1fc0502039e_16 e = .opposed ↔ Violated check_b1fc0502039e_16 e :=
  conflict_iff _ _
example : tests check_b1fc0502039e_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第十九条（节选）　归侨、侨眷在获得前往国家（地区）的入境签证前，所在单位不得因此对其免职、辞退、解除工作关系、停发工资或者责令其退学、退出住房、退出责任田等，不得向其收取保证金、抵押金或者其他费用。
条件下的两项禁止
-/
def check_b1fc0502039e_19 : Branch := ⟨.bb, "归侨、侨眷在获得前往国家（地区）的入境签证前", "所在单位", "因此对其免职、辞退、解除工作关系、停发工资或者责令其退学、退出住房、退出责任田等", "向其收取保证金、抵押金或者其他费用"⟩
theorem rule_b1fc0502039e_19 (e) :
    evaluate check_b1fc0502039e_19 e = .opposed ↔ Violated check_b1fc0502039e_19 e :=
  conflict_iff _ _
example : tests check_b1fc0502039e_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第十四条（节选）　招标代理机构不得转让招标代理业务，不得从事所代理的招标项目的投标及投标咨询服务。
两项禁止
-/
def check_4067b4996b07_14 : Branch := ⟨.bb, "", "招标代理机构", "转让招标代理业务", "从事所代理的招标项目的投标及投标咨询服务"⟩
theorem rule_4067b4996b07_14 (e) :
    evaluate check_4067b4996b07_14 e = .opposed ↔ Violated check_4067b4996b07_14 e :=
  conflict_iff _ _
example : tests check_4067b4996b07_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第六条（节选）　逾期仍未取得教师资格的，应当调离教学岗位。
分句条件义务
-/
def check_971b2ff5f8e6_6 : Branch := ⟨.d, "逾期仍未取得教师资格的", "", "调离教学岗位", ""⟩
theorem rule_971b2ff5f8e6_6 (e) :
    evaluate check_971b2ff5f8e6_6 e = .opposed ↔ Violated check_971b2ff5f8e6_6 e :=
  conflict_iff _ _
example : tests check_971b2ff5f8e6_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第七条（节选）　未经县级以上人民政府批准，不得抽调中小学教师从事非教育教学工作。
分句条件禁止
-/
def check_971b2ff5f8e6_7 : Branch := ⟨.b, "未经县级以上人民政府批准", "", "抽调中小学教师从事非教育教学工作", ""⟩
theorem rule_971b2ff5f8e6_7 (e) :
    evaluate check_971b2ff5f8e6_7 e = .opposed ↔ Violated check_971b2ff5f8e6_7 e :=
  conflict_iff _ _
example : tests check_971b2ff5f8e6_7 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第三条（节选）　情况严重的，应当立即向公安、教育、民政、卫生健康、网信等部门报告。
分句条件义务
-/
def check_b35fcc6b4aaa_3 : Branch := ⟨.d, "情况严重的", "", "立即向公安、教育、民政、卫生健康、网信等部门报告", ""⟩
theorem rule_b35fcc6b4aaa_3 (e) :
    evaluate check_b35fcc6b4aaa_3 e = .opposed ↔ Violated check_b35fcc6b4aaa_3 e :=
  conflict_iff _ _
example : tests check_b35fcc6b4aaa_3 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第二十五条（节选）　存在与未成年人失散情形的，应当及时向失散地公安机关通报。
分句条件义务
-/
def check_b35fcc6b4aaa_25 : Branch := ⟨.d, "存在与未成年人失散情形的", "", "及时向失散地公安机关通报", ""⟩
theorem rule_b35fcc6b4aaa_25 (e) :
    evaluate check_b35fcc6b4aaa_25 e = .opposed ↔ Violated check_b35fcc6b4aaa_25 e :=
  conflict_iff _ _
example : tests check_b35fcc6b4aaa_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第三十四条（节选）　未成年人无固定住所的，应当依托未成年人救助保护机构、专门学校、社会观护基地等实施。
分句条件义务
-/
def check_b35fcc6b4aaa_34 : Branch := ⟨.d, "未成年人无固定住所的", "", "依托未成年人救助保护机构、专门学校、社会观护基地等实施", ""⟩
theorem rule_b35fcc6b4aaa_34 (e) :
    evaluate check_b35fcc6b4aaa_34 e = .opposed ↔ Violated check_b35fcc6b4aaa_34 e :=
  conflict_iff _ _
example : tests check_b35fcc6b4aaa_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第四条（节选）　相关部门收到残疾人联合会提出依法处理的要求后，应当按照有关规定调查处理，并及时将处理情况书面告知残疾人联合会。
条件下的两项义务
-/
def check_8ff6bb81b949_4 : Branch := ⟨.dd, "相关部门收到残疾人联合会提出依法处理的要求后", "", "按照有关规定调查处理", "及时将处理情况书面告知残疾人联合会"⟩
theorem rule_8ff6bb81b949_4 (e) :
    evaluate check_8ff6bb81b949_4 e = .opposed ↔ Violated check_8ff6bb81b949_4 e :=
  conflict_iff _ _
example : tests check_8ff6bb81b949_4 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第二十条（节选）　未安排残疾人就业或者安排残疾人就业未达到规定比例的，应当按照规定缴纳残疾人就业保障金；
分句条件义务
-/
def check_8ff6bb81b949_20 : Branch := ⟨.d, "未安排残疾人就业或者安排残疾人就业未达到规定比例的", "", "按照规定缴纳残疾人就业保障金", ""⟩
theorem rule_8ff6bb81b949_20 (e) :
    evaluate check_8ff6bb81b949_20 e = .opposed ↔ Violated check_8ff6bb81b949_20 e :=
  conflict_iff _ _
example : tests check_8ff6bb81b949_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第二十八条（节选）　民办学校终止时，应当依照国家有关法律、法规的规定进行清算，处置资产、清偿债务。
分句条件义务
-/
def check_72f84cd5052d_28 : Branch := ⟨.d, "民办学校终止时", "", "依照国家有关法律、法规的规定进行清算，处置资产、清偿债务", ""⟩
theorem rule_72f84cd5052d_28 (e) :
    evaluate check_72f84cd5052d_28 e = .opposed ↔ Violated check_72f84cd5052d_28 e :=
  conflict_iff _ _
example : tests check_72f84cd5052d_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第二十一条（节选）　对不符合消防安全条件的，不得许可。
分句条件禁止
-/
def check_043552042f00_21 : Branch := ⟨.b, "对不符合消防安全条件的", "", "许可", ""⟩
theorem rule_043552042f00_21 (e) :
    evaluate check_043552042f00_21 e = .opposed ↔ Violated check_043552042f00_21 e :=
  conflict_iff _ _
example : tests check_043552042f00_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第二十三条（节选）　建设工程竣工后，建设单位应当按照管理权限向住房和城乡建设部门申请消防验收；
分句条件义务
-/
def check_043552042f00_23 : Branch := ⟨.d, "建设工程竣工后", "建设单位", "按照管理权限向住房和城乡建设部门申请消防验收", ""⟩
theorem rule_043552042f00_23 (e) :
    evaluate check_043552042f00_23 e = .opposed ↔ Violated check_043552042f00_23 e :=
  conflict_iff _ _
example : tests check_043552042f00_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第二十四条（节选）　确需修改的，建设单位应当按照管理权限向住房和城乡建设部门重新申请消防设计审查或者报送备案。
分句条件义务
-/
def check_043552042f00_24 : Branch := ⟨.d, "确需修改的", "建设单位", "按照管理权限向住房和城乡建设部门重新申请消防设计审查或者报送备案", ""⟩
theorem rule_043552042f00_24 (e) :
    evaluate check_043552042f00_24 e = .opposed ↔ Violated check_043552042f00_24 e :=
  conflict_iff _ _
example : tests check_043552042f00_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第二十六条（节选）　没有国家标准的，应当符合行业标准；
分句条件义务
-/
def check_043552042f00_26 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_043552042f00_26 (e) :
    evaluate check_043552042f00_26 e = .opposed ↔ Violated check_043552042f00_26 e :=
  conflict_iff _ _
example : tests check_043552042f00_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第二十九条（节选）　未经检查或者经检查不符合消防安全要求的，不得投入使用、营业。
分句条件禁止
-/
def check_043552042f00_29 : Branch := ⟨.b, "未经检查或者经检查不符合消防安全要求的", "", "投入使用、营业", ""⟩
theorem rule_043552042f00_29 (e) :
    evaluate check_043552042f00_29 e = .opposed ↔ Violated check_043552042f00_29 e :=
  conflict_iff _ _
example : tests check_043552042f00_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第三十八条（节选）　未成立业主委员会的，应当及时告知全体业主。
分句条件义务
-/
def check_043552042f00_38 : Branch := ⟨.d, "未成立业主委员会的", "", "及时告知全体业主", ""⟩
theorem rule_043552042f00_38 (e) :
    evaluate check_043552042f00_38 e = .opposed ↔ Violated check_043552042f00_38 e :=
  conflict_iff _ _
example : tests check_043552042f00_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第四十一条（节选）　同一建筑物由两个以上单位管理或者使用的，应当通过约定明确各方的消防安全责任，并确定责任人对共用的疏散通道、安全出口、建筑消防设施和消防车通道进行统一管理；
条件下的两项义务
-/
def check_043552042f00_41 : Branch := ⟨.dd, "同一建筑物由两个以上单位管理或者使用的", "", "通过约定明确各方的消防安全责任", "确定责任人对共用的疏散通道、安全出口、建筑消防设施和消防车通道进行统一管理"⟩
theorem rule_043552042f00_41 (e) :
    evaluate check_043552042f00_41 e = .opposed ↔ Violated check_043552042f00_41 e :=
  conflict_iff _ _
example : tests check_043552042f00_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第四十八条（节选）　消防技术服务机构应当按照省人民政府价格行政部门核定的服务收费标准收费，不得擅自提高收费标准。
义务与禁止
-/
def check_043552042f00_48 : Branch := ⟨.db, "", "消防技术服务机构", "按照省人民政府价格行政部门核定的服务收费标准收费", "擅自提高收费标准"⟩
theorem rule_043552042f00_48 (e) :
    evaluate check_043552042f00_48 e = .opposed ↔ Violated check_043552042f00_48 e :=
  conflict_iff _ _
example : tests check_043552042f00_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第十三条（节选）　港口岸线使用人应当按照批准的范围、用途及期限使用港口岸线，不得擅自转让使用权；
义务与禁止
-/
def check_45418695b22d_13 : Branch := ⟨.db, "", "港口岸线使用人", "按照批准的范围、用途及期限使用港口岸线", "擅自转让使用权"⟩
theorem rule_45418695b22d_13 (e) :
    evaluate check_45418695b22d_13 e = .opposed ↔ Violated check_45418695b22d_13 e :=
  conflict_iff _ _
example : tests check_45418695b22d_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第三十六条（节选）　发现驾驶人员有吸毒行为的，应当责令其停止驾驶机动车，并立即向公安机关报告。
条件下的两项义务
-/
def check_796b1feae33f_36 : Branch := ⟨.dd, "发现驾驶人员有吸毒行为的", "", "责令其停止驾驶机动车", "立即向公安机关报告"⟩
theorem rule_796b1feae33f_36 (e) :
    evaluate check_796b1feae33f_36 e = .opposed ↔ Violated check_796b1feae33f_36 e :=
  conflict_iff _ _
example : tests check_796b1feae33f_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第三十八条（节选）　应急处置措施可能影响公民、法人或者其他组织合法权益的，应当履行表明身份、告知事由、说明理由等程序义务。
分句条件义务
-/
def check_29affa43c86a_38 : Branch := ⟨.d, "应急处置措施可能影响公民、法人或者其他组织合法权益的", "", "履行表明身份、告知事由、说明理由等程序义务", ""⟩
theorem rule_29affa43c86a_38 (e) :
    evaluate check_29affa43c86a_38 e = .opposed ↔ Violated check_29affa43c86a_38 e :=
  conflict_iff _ _
example : tests check_29affa43c86a_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第二十条（节选）　城乡无劳动能力、无生活来源且无赡养人和扶养人的老年人选择集中供养的，政府举办的养老机构应当无偿提供供养和护理服务；
分句条件义务
-/
def check_7771e2965c12_20 : Branch := ⟨.d, "城乡无劳动能力、无生活来源且无赡养人和扶养人的老年人选择集中供养的", "政府举办的养老机构", "无偿提供供养和护理服务", ""⟩
theorem rule_7771e2965c12_20 (e) :
    evaluate check_7771e2965c12_20 e = .opposed ↔ Violated check_7771e2965c12_20 e :=
  conflict_iff _ _
example : tests check_7771e2965c12_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a288383ef1
原文节选
第八条（节选）　对尚未制定国家标准或者行业标准的，应当按照技术先进、经济合理的要求组织制定地方节能标准。
分句条件义务
-/
def check_4c35e58240bc_8 : Branch := ⟨.d, "对尚未制定国家标准或者行业标准的", "", "按照技术先进、经济合理的要求组织制定地方节能标准", ""⟩
theorem rule_4c35e58240bc_8 (e) :
    evaluate check_4c35e58240bc_8 e = .opposed ↔ Violated check_4c35e58240bc_8 e :=
  conflict_iff _ _
example : tests check_4c35e58240bc_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第六条（节选）　货物运输经营者不得使用不符合安全技术标准或者擅自改装、拼装的货运车辆从事货物运输，不得指使、强令货运车辆驾驶人超限超载运输货物。
两项禁止
-/
def check_bd2f37a387fe_6 : Branch := ⟨.bb, "", "货物运输经营者", "使用不符合安全技术标准或者擅自改装、拼装的货运车辆从事货物运输", "指使、强令货运车辆驾驶人超限超载运输货物"⟩
theorem rule_bd2f37a387fe_6 (e) :
    evaluate check_bd2f37a387fe_6 e = .opposed ↔ Violated check_bd2f37a387fe_6 e :=
  conflict_iff _ _
example : tests check_bd2f37a387fe_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第三十八条（节选）　高速公路经营管理者发现禁行车辆及行人进入高速公路的，应当予以劝阻；
分句条件义务
-/
def check_bd2f37a387fe_38 : Branch := ⟨.d, "高速公路经营管理者发现禁行车辆及行人进入高速公路的", "", "予以劝阻", ""⟩
theorem rule_bd2f37a387fe_38 (e) :
    evaluate check_bd2f37a387fe_38 e = .opposed ↔ Violated check_bd2f37a387fe_38 e :=
  conflict_iff _ _
example : tests check_bd2f37a387fe_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第三十九条（节选）　不能移动的，应当迅速报警，并组织车内人员转移至安全地点。
条件下的两项义务
-/
def check_bd2f37a387fe_39 : Branch := ⟨.dd, "不能移动的", "", "迅速报警", "组织车内人员转移至安全地点"⟩
theorem rule_bd2f37a387fe_39 (e) :
    evaluate check_bd2f37a387fe_39 e = .opposed ↔ Violated check_bd2f37a387fe_39 e :=
  conflict_iff _ _
example : tests check_bd2f37a387fe_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第四十一条（节选）　在进行救援、清障作业时，作业单位应当自作业现场来车方向一百五十米起用反光锥筒等醒目警示标志划定作业区域，并参照道路施工作业的相关标准采取安全措施。
条件下的两项义务
-/
def check_bd2f37a387fe_41 : Branch := ⟨.dd, "在进行救援、清障作业时", "作业单位", "自作业现场来车方向一百五十米起用反光锥筒等醒目警示标志划定作业区域", "参照道路施工作业的相关标准采取安全措施"⟩
theorem rule_bd2f37a387fe_41 (e) :
    evaluate check_bd2f37a387fe_41 e = .opposed ↔ Violated check_bd2f37a387fe_41 e :=
  conflict_iff _ _
example : tests check_bd2f37a387fe_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第八条（节选）　造成损坏的，应当负责修复或者承担修复费用。
分句条件义务
-/
def check_ec2268f15ef2_8 : Branch := ⟨.d, "造成损坏的", "", "负责修复或者承担修复费用", ""⟩
theorem rule_ec2268f15ef2_8 (e) :
    evaluate check_ec2268f15ef2_8 e = .opposed ↔ Violated check_ec2268f15ef2_8 e :=
  conflict_iff _ _
example : tests check_ec2268f15ef2_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第十三条（节选）　已建成的，应当采取防御措施。
分句条件义务
-/
def check_ec2268f15ef2_13 : Branch := ⟨.d, "已建成的", "", "采取防御措施", ""⟩
theorem rule_ec2268f15ef2_13 (e) :
    evaluate check_ec2268f15ef2_13 e = .opposed ↔ Violated check_ec2268f15ef2_13 e :=
  conflict_iff _ _
example : tests check_ec2268f15ef2_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第七条（节选）　需要变更方案的，应当重新提交方案报省人民政府文化主管部门批准；
分句条件义务
-/
def check_026da5afed9f_7 : Branch := ⟨.d, "需要变更方案的", "", "重新提交方案报省人民政府文化主管部门批准", ""⟩
theorem rule_026da5afed9f_7 (e) :
    evaluate check_026da5afed9f_7 e = .opposed ↔ Violated check_026da5afed9f_7 e :=
  conflict_iff _ _
example : tests check_026da5afed9f_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第十三条（节选）　对因保护不力或者保护措施不当导致代表性项目存续状况恶化或者出现严重问题的，应当责令限期整改。
分句条件义务
-/
def check_026da5afed9f_13 : Branch := ⟨.d, "对因保护不力或者保护措施不当导致代表性项目存续状况恶化或者出现严重问题的", "", "责令限期整改", ""⟩
theorem rule_026da5afed9f_13 (e) :
    evaluate check_026da5afed9f_13 e = .opposed ↔ Violated check_026da5afed9f_13 e :=
  conflict_iff _ _
example : tests check_026da5afed9f_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第十三条（节选）　文化和旅游行政部门或者有关行政部门接到举报后，应当及时进行查处。
分句条件义务
-/
def check_edab4d55ca21_13 : Branch := ⟨.d, "文化和旅游行政部门或者有关行政部门接到举报后", "", "及时进行查处", ""⟩
theorem rule_edab4d55ca21_13 (e) :
    evaluate check_edab4d55ca21_13 e = .opposed ↔ Violated check_edab4d55ca21_13 e :=
  conflict_iff _ _
example : tests check_edab4d55ca21_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第七条（节选）　与被审计单位或者审计事项有利害关系的，应当回避。
分句条件义务
-/
def check_eea4adf1c38c_7 : Branch := ⟨.d, "与被审计单位或者审计事项有利害关系的", "", "回避", ""⟩
theorem rule_eea4adf1c38c_7 (e) :
    evaluate check_eea4adf1c38c_7 e = .opposed ↔ Violated check_eea4adf1c38c_7 e :=
  conflict_iff _ _
example : tests check_eea4adf1c38c_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第九条（节选）　人民代表大会常务委员会认为有必要进行专项审计的，本级人民政府应当作出安排，并报告审计结果。
条件下的两项义务
-/
def check_eea4adf1c38c_9 : Branch := ⟨.dd, "人民代表大会常务委员会认为有必要进行专项审计的", "本级人民政府", "作出安排", "报告审计结果"⟩
theorem rule_eea4adf1c38c_9 (e) :
    evaluate check_eea4adf1c38c_9 e = .opposed ↔ Violated check_eea4adf1c38c_9 e :=
  conflict_iff _ _
example : tests check_eea4adf1c38c_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第十七条（节选）　国有资产投资或者融资为主的重点建设项目竣工验收前，建设单位应当按照国家有关规定报请审计机关进行竣工决算审计；
分句条件义务
-/
def check_eea4adf1c38c_17 : Branch := ⟨.d, "国有资产投资或者融资为主的重点建设项目竣工验收前", "建设单位", "按照国家有关规定报请审计机关进行竣工决算审计", ""⟩
theorem rule_eea4adf1c38c_17 (e) :
    evaluate check_eea4adf1c38c_17 e = .opposed ↔ Violated check_eea4adf1c38c_17 e :=
  conflict_iff _ _
example : tests check_eea4adf1c38c_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第三十一条（节选）　司法机关决定不予立案的，应当将案件资料及时退回审计机关，并说明理由。
条件下的两项义务
-/
def check_eea4adf1c38c_31 : Branch := ⟨.dd, "司法机关决定不予立案的", "", "将案件资料及时退回审计机关", "说明理由"⟩
theorem rule_eea4adf1c38c_31 (e) :
    evaluate check_eea4adf1c38c_31 e = .opposed ↔ Violated check_eea4adf1c38c_31 e :=
  conflict_iff _ _
example : tests check_eea4adf1c38c_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第十条（节选）　父母因外出务工或者其他原因不能与未成年子女共同生活的，应当委托有监护能力的其他成年人代为监护，并将委托监护情况、外出地点及联系方式告知就读学校和所在村民委员会、居民委员会。
条件下的两项义务
-/
def check_1a7c0d9fe3ff_10 : Branch := ⟨.dd, "父母因外出务工或者其他原因不能与未成年子女共同生活的", "", "委托有监护能力的其他成年人代为监护", "将委托监护情况、外出地点及联系方式告知就读学校和所在村民委员会、居民委员会"⟩
theorem rule_1a7c0d9fe3ff_10 (e) :
    evaluate check_1a7c0d9fe3ff_10 e = .opposed ↔ Violated check_1a7c0d9fe3ff_10 e :=
  conflict_iff _ _
example : tests check_1a7c0d9fe3ff_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第十条（节选）　土地开发整理、农业综合开发等规划涉及小型农田水利的，应当与小型农田水利规划相衔接；
分句条件义务
-/
def check_1dfa1eef3b32_10 : Branch := ⟨.d, "土地开发整理、农业综合开发等规划涉及小型农田水利的", "", "与小型农田水利规划相衔接", ""⟩
theorem rule_1dfa1eef3b32_10 (e) :
    evaluate check_1dfa1eef3b32_10 e = .opposed ↔ Violated check_1dfa1eef3b32_10 e :=
  conflict_iff _ _
example : tests check_1dfa1eef3b32_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第十八条（节选）　在提交讨论前，应当在项目直接受益区公告并征求意见。
分句条件义务
-/
def check_1dfa1eef3b32_18 : Branch := ⟨.d, "在提交讨论前", "", "在项目直接受益区公告并征求意见", ""⟩
theorem rule_1dfa1eef3b32_18 (e) :
    evaluate check_1dfa1eef3b32_18 e = .opposed ↔ Violated check_1dfa1eef3b32_18 e :=
  conflict_iff _ _
example : tests check_1dfa1eef3b32_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第五条（节选）　新建、改（扩）建、重建居民自建房的，应当依法办理用地、规划、建设等手续，按照法律、法规、规章的规定以及建设工程规划许可证的规定或者乡村建设规划许可证的规定进行建设。
分句条件义务
-/
def check_908427f30307_5 : Branch := ⟨.d, "新建、改（扩）建、重建居民自建房的", "", "依法办理用地、规划、建设等手续，按照法律、法规、规章的规定以及建设工程规划许可证的规定或者乡村建设规划许可证的规定进行建设", ""⟩
theorem rule_908427f30307_5 (e) :
    evaluate check_908427f30307_5 e = .opposed ↔ Violated check_908427f30307_5 e :=
  conflict_iff _ _
example : tests check_908427f30307_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第六条（节选）　住房和城乡建设、交通运输、水利等行政管理部门及其工作人员必须秉公执法，不得参与建筑经营活动；
义务与禁止
-/
def check_67368b9b6757_6 : Branch := ⟨.db, "", "住房和城乡建设、交通运输、水利等行政管理部门及其工作人员", "秉公执法", "参与建筑经营活动"⟩
theorem rule_67368b9b6757_6 (e) :
    evaluate check_67368b9b6757_6 e = .opposed ↔ Violated check_67368b9b6757_6 e :=
  conflict_iff _ _
example : tests check_67368b9b6757_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
