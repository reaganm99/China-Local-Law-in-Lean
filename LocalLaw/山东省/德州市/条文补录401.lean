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

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第十四条（节选）　按照规划建设的供热管线需要穿越单位、厂区、宅院等地方的，有关单位和个人应当配合。
条件义务
-/
def check_43aa2e61ea56_14 : Clause := .duty "按照规划建设的供热管线需要穿越单位、厂区、宅院等地方的" "有关单位和个人" "配合"
theorem rule_43aa2e61ea56_14 (f : Key → Fact) :
    evaluate check_43aa2e61ea56_14 f = .opposed ↔ Opposed check_43aa2e61ea56_14 f :=
  opposed_iff _ _
example : probes check_43aa2e61ea56_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第二十条（节选）　热用户具备分户用热计量条件的，供热企业应当按照用热量收取热费。
条件义务
-/
def check_43aa2e61ea56_20 : Clause := .duty "热用户具备分户用热计量条件的" "供热企业" "按照用热量收取热费"
theorem rule_43aa2e61ea56_20 (f : Key → Fact) :
    evaluate check_43aa2e61ea56_20 f = .opposed ↔ Opposed check_43aa2e61ea56_20 f :=
  opposed_iff _ _
example : probes check_43aa2e61ea56_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第二十一条（节选）　价格主管部门应当对供热企业供热定价成本进行监审，并根据监审情况按照法定程序适时调整供热价格。
并列义务
-/
def check_43aa2e61ea56_21 : Clause := .both "价格主管部门" "对供热企业供热定价成本进行监审" "根据监审情况按照法定程序适时调整供热价格"
theorem rule_43aa2e61ea56_21 (f : Key → Fact) :
    evaluate check_43aa2e61ea56_21 f = .opposed ↔ Opposed check_43aa2e61ea56_21 f :=
  opposed_iff _ _
example : probes check_43aa2e61ea56_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第二十七条（节选）　住宅小区单栋建筑申请用热户数达到百分之四十以上的，供热企业应当供热。
条件义务
-/
def check_43aa2e61ea56_27 : Clause := .duty "住宅小区单栋建筑申请用热户数达到百分之四十以上的" "供热企业" "供热"
theorem rule_43aa2e61ea56_27 (f : Key → Fact) :
    evaluate check_43aa2e61ea56_27 f = .opposed ↔ Opposed check_43aa2e61ea56_27 f :=
  opposed_iff _ _
example : probes check_43aa2e61ea56_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第二十三条（节选）　因城乡建设等确需拆除公共体育场地设施或者改变其功能、用途的，应当依法重建。
条件义务
-/
def check_01a8c92a13f5_23 : Clause := .duty "因城乡建设等确需拆除公共体育场地设施或者改变其功能、用途的" "" "依法重建"
theorem rule_01a8c92a13f5_23 (f : Key → Fact) :
    evaluate check_01a8c92a13f5_23 f = .opposed ↔ Opposed check_01a8c92a13f5_23 f :=
  opposed_iff _ _
example : probes check_01a8c92a13f5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第三十七条（节选）　县（市、区）人民政府应当为本行政区域内向公众开放体育场地设施的中小学校提供经费保障，并为其办理有关责任保险。
并列义务
-/
def check_01a8c92a13f5_37 : Clause := .both "县（市、区）人民政府" "为本行政区域内向公众开放体育场地设施的中小学校提供经费保障" "为其办理有关责任保险"
theorem rule_01a8c92a13f5_37 (f : Key → Fact) :
    evaluate check_01a8c92a13f5_37 f = .opposed ↔ Opposed check_01a8c92a13f5_37 f :=
  opposed_iff _ _
example : probes check_01a8c92a13f5_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第二十五条（节选）　犬只因免疫、登记、诊疗等原因需要离开饲养场所的，应当将其装入犬笼。
条件义务
-/
def check_8d0b85326c95_25 : Clause := .duty "犬只因免疫、登记、诊疗等原因需要离开饲养场所的" "" "将其装入犬笼"
theorem rule_8d0b85326c95_25 (f : Key → Fact) :
    evaluate check_8d0b85326c95_25 f = .opposed ↔ Opposed check_8d0b85326c95_25 f :=
  opposed_iff _ _
example : probes check_8d0b85326c95_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第三十五条（节选）　养犬人无法自行妥善处置的，应当将犬只送至犬只收容场所。
条件义务
-/
def check_8d0b85326c95_35 : Clause := .duty "养犬人无法自行妥善处置的" "" "将犬只送至犬只收容场所"
theorem rule_8d0b85326c95_35 (f : Key → Fact) :
    evaluate check_8d0b85326c95_35 f = .opposed ↔ Opposed check_8d0b85326c95_35 f :=
  opposed_iff _ _
example : probes check_8d0b85326c95_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第十五条（节选）　因国家建设需要经批准改变养老服务设施建设用地用途、养老服务设施使用性质或者拆除养老服务设施的，应当按照不低于原有规模和标准就近建设或者置换。
条件义务
-/
def check_ea2533851d58_15 : Clause := .duty "因国家建设需要经批准改变养老服务设施建设用地用途、养老服务设施使用性质或者拆除养老服务设施的" "" "按照不低于原有规模和标准就近建设或者置换"
theorem rule_ea2533851d58_15 (f : Key → Fact) :
    evaluate check_ea2533851d58_15 f = .opposed ↔ Opposed check_ea2533851d58_15 f :=
  opposed_iff _ _
example : probes check_ea2533851d58_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第十六条（节选）　对纳入老年人家庭无障碍改造计划的，住房城乡建设、民政部门应当给予指导。
条件义务
-/
def check_ea2533851d58_16 : Clause := .duty "对纳入老年人家庭无障碍改造计划的" "住房城乡建设、民政部门" "给予指导"
theorem rule_ea2533851d58_16 (f : Key → Fact) :
    evaluate check_ea2533851d58_16 f = .opposed ↔ Opposed check_ea2533851d58_16 f :=
  opposed_iff _ _
example : probes check_ea2533851d58_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第十八条（节选）　需要通过诉讼解决的，法律援助机构应当按照规定为老年人提供法律援助。
条件义务
-/
def check_ea2533851d58_18 : Clause := .duty "需要通过诉讼解决的" "法律援助机构" "按照规定为老年人提供法律援助"
theorem rule_ea2533851d58_18 (f : Key → Fact) :
    evaluate check_ea2533851d58_18 f = .opposed ↔ Opposed check_ea2533851d58_18 f :=
  opposed_iff _ _
example : probes check_ea2533851d58_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第三十三条（节选）　养老机构购买综合责任保险的，市、县（市、区）人民政府应当给予适当补贴。
条件义务
-/
def check_ea2533851d58_33 : Clause := .duty "养老机构购买综合责任保险的" "市、县（市、区）人民政府" "给予适当补贴"
theorem rule_ea2533851d58_33 (f : Key → Fact) :
    evaluate check_ea2533851d58_33 f = .opposed ↔ Opposed check_ea2533851d58_33 f :=
  opposed_iff _ _
example : probes check_ea2533851d58_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第五十七条（节选）　市、县（市、区）人民政府应当按照有关规定推进落实具有本市户籍的八十周岁以上老年人高龄津贴制度，并逐步提高津贴水平。
并列义务
-/
def check_ea2533851d58_57 : Clause := .both "市、县（市、区）人民政府" "按照有关规定推进落实具有本市户籍的八十周岁以上老年人高龄津贴制度" "逐步提高津贴水平"
theorem rule_ea2533851d58_57 (f : Key → Fact) :
    evaluate check_ea2533851d58_57 f = .opposed ↔ Opposed check_ea2533851d58_57 f :=
  opposed_iff _ _
example : probes check_ea2533851d58_57 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_36473c9b213a_31 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_36473c9b213a_31 (f : Key → Fact) :
    evaluate check_36473c9b213a_31 f = .opposed ↔ Opposed check_36473c9b213a_31 f :=
  opposed_iff _ _
example : probes check_36473c9b213a_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第三十八条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_36473c9b213a_38 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_36473c9b213a_38 (f : Key → Fact) :
    evaluate check_36473c9b213a_38 f = .opposed ↔ Opposed check_36473c9b213a_38 f :=
  opposed_iff _ _
example : probes check_36473c9b213a_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第十六条（节选）　商务、市场监督管理、教育和体育等部门应当加强反餐饮浪费的日常监督检查，并向社会公开反餐饮浪费检查情况。
并列义务
-/
def check_7762918f51a3_16 : Clause := .both "商务、市场监督管理、教育和体育等部门" "加强反餐饮浪费的日常监督检查" "向社会公开反餐饮浪费检查情况"
theorem rule_7762918f51a3_16 (f : Key → Fact) :
    evaluate check_7762918f51a3_16 f = .opposed ↔ Opposed check_7762918f51a3_16 f :=
  opposed_iff _ _
example : probes check_7762918f51a3_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第九条（节选）　城乡供水主管部门等行政部门应当按照管理职责对举报问题依法予以查处，并及时反馈查处结果。
并列义务
-/
def check_85f4f6db0340_9 : Clause := .both "城乡供水主管部门等行政部门" "按照管理职责对举报问题依法予以查处" "及时反馈查处结果"
theorem rule_85f4f6db0340_9 (f : Key → Fact) :
    evaluate check_85f4f6db0340_9 f = .opposed ↔ Opposed check_85f4f6db0340_9 f :=
  opposed_iff _ _
example : probes check_85f4f6db0340_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第十二条（节选）　建设项目配建供水设施的，建设单位应当按照国家有关技术标准和规范进行建设。
条件义务
-/
def check_85f4f6db0340_12 : Clause := .duty "建设项目配建供水设施的" "建设单位" "按照国家有关技术标准和规范进行建设"
theorem rule_85f4f6db0340_12 (f : Key → Fact) :
    evaluate check_85f4f6db0340_12 f = .opposed ↔ Opposed check_85f4f6db0340_12 f :=
  opposed_iff _ _
example : probes check_85f4f6db0340_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第十五条（节选）　新建、改建、扩建的建筑物对水压要求超过城乡供水管网水压标准的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_85f4f6db0340_15 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城乡供水管网水压标准的" "建设单位" "配套建设二次供水设施"
theorem rule_85f4f6db0340_15 (f : Key → Fact) :
    evaluate check_85f4f6db0340_15 f = .opposed ↔ Opposed check_85f4f6db0340_15 f :=
  opposed_iff _ _
example : probes check_85f4f6db0340_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第十九条（节选）　市、县（市、区）人民政府应当及时公布依法划定的饮用水水源保护区，并在饮用水水源保护区设立明确的地理界标和明显的警示标志。
并列义务
-/
def check_85f4f6db0340_19 : Clause := .both "市、县（市、区）人民政府" "及时公布依法划定的饮用水水源保护区" "在饮用水水源保护区设立明确的地理界标和明显的警示标志"
theorem rule_85f4f6db0340_19 (f : Key → Fact) :
    evaluate check_85f4f6db0340_19 f = .opposed ↔ Opposed check_85f4f6db0340_19 f :=
  opposed_iff _ _
example : probes check_85f4f6db0340_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第九条（节选）　绿地系统规划在实施中因特殊情况确需变更的，应当按照法定程序进行。
条件义务
-/
def check_fc2b1d646032_9 : Clause := .duty "绿地系统规划在实施中因特殊情况确需变更的" "" "按照法定程序进行"
theorem rule_fc2b1d646032_9 (f : Key → Fact) :
    evaluate check_fc2b1d646032_9 f = .opposed ↔ Opposed check_fc2b1d646032_9 f :=
  opposed_iff _ _
example : probes check_fc2b1d646032_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第十九条（节选）　养护管理责任单位修剪树木需要技术指导的，城市绿化行政主管部门应当给予指导。
条件义务
-/
def check_fc2b1d646032_19 : Clause := .duty "养护管理责任单位修剪树木需要技术指导的" "城市绿化行政主管部门" "给予指导"
theorem rule_fc2b1d646032_19 (f : Key → Fact) :
    evaluate check_fc2b1d646032_19 f = .opposed ↔ Opposed check_fc2b1d646032_19 f :=
  opposed_iff _ _
example : probes check_fc2b1d646032_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文节选
第七条（节选）　工程建设涉及地方资金投入的，县级以上人民政府应当按规定及时足额予以保障。
条件义务
-/
def check_84f50167c1c4_7 : Clause := .duty "工程建设涉及地方资金投入的" "县级以上人民政府" "按规定及时足额予以保障"
theorem rule_84f50167c1c4_7 (f : Key → Fact) :
    evaluate check_84f50167c1c4_7 f = .opposed ↔ Opposed check_84f50167c1c4_7 f :=
  opposed_iff _ _
example : probes check_84f50167c1c4_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第二十一条（节选）　市、有关县（市、区）人民政府发展改革部门应当依法汇集扒鸡生产经营者的公共信用信息，并纳入市公共信用信息平台。
并列义务
-/
def check_5203a01d21d4_21 : Clause := .both "市、有关县（市、区）人民政府发展改革部门" "依法汇集扒鸡生产经营者的公共信用信息" "纳入市公共信用信息平台"
theorem rule_5203a01d21d4_21 (f : Key → Fact) :
    evaluate check_5203a01d21d4_21 f = .opposed ↔ Opposed check_5203a01d21d4_21 f :=
  opposed_iff _ _
example : probes check_5203a01d21d4_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第二十八条（节选）　市、县（市、区）精神文明建设工作机构和有关部门应当开展道德模范、身边好人、优秀志愿者等先进典型推选活动，并给予先进典型表扬激励。
并列义务
-/
def check_ca88c5c4a100_28 : Clause := .both "市、县（市、区）精神文明建设工作机构和有关部门" "开展道德模范、身边好人、优秀志愿者等先进典型推选活动" "给予先进典型表扬激励"
theorem rule_ca88c5c4a100_28 (f : Key → Fact) :
    evaluate check_ca88c5c4a100_28 f = .opposed ↔ Opposed check_ca88c5c4a100_28 f :=
  opposed_iff _ _
example : probes check_ca88c5c4a100_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第二十条（节选）　进行占地二万平方米以上的大型基本建设工程或者在地下（含水下）文物保护区、历史文化名城范围内进行工程建设的，建设单位应当事先依法报请省级文物行政部门组织考古调查、勘探。
条件义务
-/
def check_493a620375db_20 : Clause := .duty "进行占地二万平方米以上的大型基本建设工程或者在地下（含水下）文物保护区、历史文化名城范围内进行工程建设的" "建设单位" "事先依法报请省级文物行政部门组织考古调查、勘探"
theorem rule_493a620375db_20 (f : Key → Fact) :
    evaluate check_493a620375db_20 f = .opposed ↔ Opposed check_493a620375db_20 f :=
  opposed_iff _ _
example : probes check_493a620375db_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文节选
第十条（节选）　无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当由监护人或者其他完全民事行为能力人陪同并看护。
条件义务
-/
def check_12ed4f91317e_10 : Clause := .duty "无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的" "" "由监护人或者其他完全民事行为能力人陪同并看护"
theorem rule_12ed4f91317e_10 (f : Key → Fact) :
    evaluate check_12ed4f91317e_10 f = .opposed ↔ Opposed check_12ed4f91317e_10 f :=
  opposed_iff _ _
example : probes check_12ed4f91317e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第八条（节选）　配套建设的管道燃气设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_02cc5790fb53_8 : Clause := .ban "配套建设的管道燃气设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_02cc5790fb53_8 (f : Key → Fact) :
    evaluate check_02cc5790fb53_8 f = .opposed ↔ Opposed check_02cc5790fb53_8 f :=
  opposed_iff _ _
example : probes check_02cc5790fb53_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第十一条（节选）　市场监督管理部门应当加强对生产和销售环节的燃气燃烧器具、连接软管等产品质量的监督管理，并向社会公布检查结果。
并列义务
-/
def check_02cc5790fb53_11 : Clause := .both "市场监督管理部门" "加强对生产和销售环节的燃气燃烧器具、连接软管等产品质量的监督管理" "向社会公布检查结果"
theorem rule_02cc5790fb53_11 (f : Key → Fact) :
    evaluate check_02cc5790fb53_11 f = .opposed ↔ Opposed check_02cc5790fb53_11 f :=
  opposed_iff _ _
example : probes check_02cc5790fb53_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第二十五条（节选）　燃气经营企业发现燃气安全事故隐患的，应当及时采取措施消除隐患。
条件义务
-/
def check_02cc5790fb53_25 : Clause := .duty "燃气经营企业发现燃气安全事故隐患的" "" "及时采取措施消除隐患"
theorem rule_02cc5790fb53_25 (f : Key → Fact) :
    evaluate check_02cc5790fb53_25 f = .opposed ↔ Opposed check_02cc5790fb53_25 f :=
  opposed_iff _ _
example : probes check_02cc5790fb53_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第十条（节选）　确需占用耕地的，应当补充与所占用耕地数量相等、质量相当的耕地。
条件义务
-/
def check_26e356267ebd_10 : Clause := .duty "确需占用耕地的" "" "补充与所占用耕地数量相等、质量相当的耕地"
theorem rule_26e356267ebd_10 (f : Key → Fact) :
    evaluate check_26e356267ebd_10 f = .opposed ↔ Opposed check_26e356267ebd_10 f :=
  opposed_iff _ _
example : probes check_26e356267ebd_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第十二条（节选）　村民委员会、居民委员会、农村集体经济组织发现违反耕地种植用途管控要求行为的，应当及时向乡镇人民政府、街道办事处或者县（市、区）农业农村主管部门报告。
条件义务
-/
def check_26e356267ebd_12 : Clause := .duty "村民委员会、居民委员会、农村集体经济组织发现违反耕地种植用途管控要求行为的" "" "及时向乡镇人民政府、街道办事处或者县（市、区）农业农村主管部门报告"
theorem rule_26e356267ebd_12 (f : Key → Fact) :
    evaluate check_26e356267ebd_12 f = .opposed ↔ Opposed check_26e356267ebd_12 f :=
  opposed_iff _ _
example : probes check_26e356267ebd_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
