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

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第二十一条（节选）　确因工程技术原因无法避开的，应当进行科学论证。
条件义务
-/
def check_6bd8705c5241_21 : Clause := .duty "确因工程技术原因无法避开的" "" "进行科学论证"
theorem rule_6bd8705c5241_21 (f : Key → Fact) :
    evaluate check_6bd8705c5241_21 f = .opposed ↔ Opposed check_6bd8705c5241_21 f :=
  opposed_iff _ _
example : probes check_6bd8705c5241_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第三十条（节选）　传统村落纳入旅游景区的，景区经营者应当保障农村集体经济组织和当地村（居）民的合法权益。
条件义务
-/
def check_6bd8705c5241_30 : Clause := .duty "传统村落纳入旅游景区的" "景区经营者" "保障农村集体经济组织和当地村（居）民的合法权益"
theorem rule_6bd8705c5241_30 (f : Key → Fact) :
    evaluate check_6bd8705c5241_30 f = .opposed ↔ Opposed check_6bd8705c5241_30 f :=
  opposed_iff _ _
example : probes check_6bd8705c5241_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当组织有关部门定期对全民健身实施计划落实情况进行评估，并将评估结果向社会公布。
并列义务
-/
def check_c77e3f17aa62_28 : Clause := .both "市、县（市、区）人民政府" "组织有关部门定期对全民健身实施计划落实情况进行评估" "将评估结果向社会公布"
theorem rule_c77e3f17aa62_28 (f : Key → Fact) :
    evaluate check_c77e3f17aa62_28 f = .opposed ↔ Opposed check_c77e3f17aa62_28 f :=
  opposed_iff _ _
example : probes check_c77e3f17aa62_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第十三条（节选）　确需修改的，应当按照编制程序进行。
条件义务
-/
def check_0373655375c3_13 : Clause := .duty "确需修改的" "" "按照编制程序进行"
theorem rule_0373655375c3_13 (f : Key → Fact) :
    evaluate check_0373655375c3_13 f = .opposed ↔ Opposed check_0373655375c3_13 f :=
  opposed_iff _ _
example : probes check_0373655375c3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第二十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_c2820e8b8453_22 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_c2820e8b8453_22 (f : Key → Fact) :
    evaluate check_c2820e8b8453_22 f = .opposed ↔ Opposed check_c2820e8b8453_22 f :=
  opposed_iff _ _
example : probes check_c2820e8b8453_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第五十九条（节选）　市人民政府或者有关部门未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_c2820e8b8453_59 : Clause := .duty "市人民政府或者有关部门未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_c2820e8b8453_59 (f : Key → Fact) :
    evaluate check_c2820e8b8453_59 f = .opposed ↔ Opposed check_c2820e8b8453_59 f :=
  opposed_iff _ _
example : probes check_c2820e8b8453_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第十二条（节选）　主要街道两侧和重点区域的建筑物、构筑物和其他设施外立面出现污渍、破损或者存在脱落危险的，所有人、管理人或者使用人应当及时清洗、修复。
条件义务
-/
def check_b8fd2ca845e3_12 : Clause := .duty "主要街道两侧和重点区域的建筑物、构筑物和其他设施外立面出现污渍、破损或者存在脱落危险的" "所有人、管理人或者使用人" "及时清洗、修复"
theorem rule_b8fd2ca845e3_12 (f : Key → Fact) :
    evaluate check_b8fd2ca845e3_12 f = .opposed ↔ Opposed check_b8fd2ca845e3_12 f :=
  opposed_iff _ _
example : probes check_b8fd2ca845e3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第二十九条（节选）　确需拆除、改建、封闭的，应当报市、县（市、区）市容环境卫生行政主管部门批准。
条件义务
-/
def check_b8fd2ca845e3_29 : Clause := .duty "确需拆除、改建、封闭的" "" "报市、县（市、区）市容环境卫生行政主管部门批准"
theorem rule_b8fd2ca845e3_29 (f : Key → Fact) :
    evaluate check_b8fd2ca845e3_29 f = .opposed ↔ Opposed check_b8fd2ca845e3_29 f :=
  opposed_iff _ _
example : probes check_b8fd2ca845e3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第三十四条（节选）　机动车辆车身、车轮有明显泥土、污物的，应当及时清洗。
条件义务
-/
def check_b8fd2ca845e3_34 : Clause := .duty "机动车辆车身、车轮有明显泥土、污物的" "" "及时清洗"
theorem rule_b8fd2ca845e3_34 (f : Key → Fact) :
    evaluate check_b8fd2ca845e3_34 f = .opposed ↔ Opposed check_b8fd2ca845e3_34 f :=
  opposed_iff _ _
example : probes check_b8fd2ca845e3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第十五条（节选）　勘察、设计单位应当按照海绵城市建设的技术规范和标准进行勘察、设计，并对勘察、设计质量负责。
并列义务
-/
def check_8e637a517c4f_15 : Clause := .both "勘察、设计单位" "按照海绵城市建设的技术规范和标准进行勘察、设计" "对勘察、设计质量负责"
theorem rule_8e637a517c4f_15 (f : Key → Fact) :
    evaluate check_8e637a517c4f_15 f = .opposed ↔ Opposed check_8e637a517c4f_15 f :=
  opposed_iff _ _
example : probes check_8e637a517c4f_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第十八条（节选）　海绵城市建设项目未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_8e637a517c4f_18 : Clause := .ban "海绵城市建设项目未经验收或者验收不合格的" "" "交付使用"
theorem rule_8e637a517c4f_18 (f : Key → Fact) :
    evaluate check_8e637a517c4f_18 f = .opposed ↔ Opposed check_8e637a517c4f_18 f :=
  opposed_iff _ _
example : probes check_8e637a517c4f_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第十九条（节选）　档案资料不齐全的，应当限期补充。
条件义务
-/
def check_8e637a517c4f_19 : Clause := .duty "档案资料不齐全的" "" "限期补充"
theorem rule_8e637a517c4f_19 (f : Key → Fact) :
    evaluate check_8e637a517c4f_19 f = .opposed ↔ Opposed check_8e637a517c4f_19 f :=
  opposed_iff _ _
example : probes check_8e637a517c4f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第二十四条（节选）　拆除、改动、占用海绵城市设施的，建设单位应当及时恢复。
条件义务
-/
def check_8e637a517c4f_24 : Clause := .duty "拆除、改动、占用海绵城市设施的" "建设单位" "及时恢复"
theorem rule_8e637a517c4f_24 (f : Key → Fact) :
    evaluate check_8e637a517c4f_24 f = .opposed ↔ Opposed check_8e637a517c4f_24 f :=
  opposed_iff _ _
example : probes check_8e637a517c4f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第九条（节选）　二次供水设施属于建设项目配套工程的，应当与主体工程同时设计、同时施工、同时交付使用。
条件义务
-/
def check_ce0b0a05f96d_9 : Clause := .duty "二次供水设施属于建设项目配套工程的" "" "与主体工程同时设计、同时施工、同时交付使用"
theorem rule_ce0b0a05f96d_9 (f : Key → Fact) :
    evaluate check_ce0b0a05f96d_9 f = .opposed ↔ Opposed check_ce0b0a05f96d_9 f :=
  opposed_iff _ _
example : probes check_ce0b0a05f96d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第十二条（节选）　未经验收或者验收不合格的，不得擅自将二次供水设施与城镇公共供水管网连接。
条件禁止
-/
def check_ce0b0a05f96d_12 : Clause := .ban "未经验收或者验收不合格的" "" "擅自将二次供水设施与城镇公共供水管网连接"
theorem rule_ce0b0a05f96d_12 (f : Key → Fact) :
    evaluate check_ce0b0a05f96d_12 f = .opposed ↔ Opposed check_ce0b0a05f96d_12 f :=
  opposed_iff _ _
example : probes check_ce0b0a05f96d_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第十四条（节选）　既有城镇居民二次供水设施不符合二次供水工程相关技术、卫生和安全防范要求的，市、县（市、区）人民政府应当制定改造方案并组织实施。
条件义务
-/
def check_ce0b0a05f96d_14 : Clause := .duty "既有城镇居民二次供水设施不符合二次供水工程相关技术、卫生和安全防范要求的" "市、县（市、区）人民政府" "制定改造方案并组织实施"
theorem rule_ce0b0a05f96d_14 (f : Key → Fact) :
    evaluate check_ce0b0a05f96d_14 f = .opposed ↔ Opposed check_ce0b0a05f96d_14 f :=
  opposed_iff _ _
example : probes check_ce0b0a05f96d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第二十一条（节选）　停止供水超过24小时的，应当向供水、卫生健康行政主管部门报告。
条件义务
-/
def check_ce0b0a05f96d_21 : Clause := .duty "停止供水超过24小时的" "" "向供水、卫生健康行政主管部门报告"
theorem rule_ce0b0a05f96d_21 (f : Key → Fact) :
    evaluate check_ce0b0a05f96d_21 f = .opposed ↔ Opposed check_ce0b0a05f96d_21 f :=
  opposed_iff _ _
example : probes check_ce0b0a05f96d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第二十三条（节选）　卫生健康行政主管部门应当将二次供水水质卫生监督检测结果通报供水行政主管部门，并向社会公布。
并列义务
-/
def check_ce0b0a05f96d_23 : Clause := .both "卫生健康行政主管部门" "将二次供水水质卫生监督检测结果通报供水行政主管部门" "向社会公布"
theorem rule_ce0b0a05f96d_23 (f : Key → Fact) :
    evaluate check_ce0b0a05f96d_23 f = .opposed ↔ Opposed check_ce0b0a05f96d_23 f :=
  opposed_iff _ _
example : probes check_ce0b0a05f96d_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第十五条（节选）　已建成的，应当在市人民政府规定的期限内改用天然气、页岩气、液化石油气、电、风、太阳能等其他清洁低碳能源。
条件义务
-/
def check_baec4ad0fda2_15 : Clause := .duty "已建成的" "" "在市人民政府规定的期限内改用天然气、页岩气、液化石油气、电、风、太阳能等其他清洁低碳能源"
theorem rule_baec4ad0fda2_15 (f : Key → Fact) :
    evaluate check_baec4ad0fda2_15 f = .opposed ↔ Opposed check_baec4ad0fda2_15 f :=
  opposed_iff _ _
example : probes check_baec4ad0fda2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第二十一条（节选）　在湿地范围内依法新建、改建建筑物或者构筑物的，应当符合有关规划要求。
条件义务
-/
def check_fa2fa2b150d9_21 : Clause := .duty "在湿地范围内依法新建、改建建筑物或者构筑物的" "" "符合有关规划要求"
theorem rule_fa2fa2b150d9_21 (f : Key → Fact) :
    evaluate check_fa2fa2b150d9_21 f = .opposed ↔ Opposed check_fa2fa2b150d9_21 f :=
  opposed_iff _ _
example : probes check_fa2fa2b150d9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第二十五条（节选）　市、县（市、区）林业行政主管部门应当加强修复湿地后期管理和动态监测，并适时开展修复效果评估。
并列义务
-/
def check_fa2fa2b150d9_25 : Clause := .both "市、县（市、区）林业行政主管部门" "加强修复湿地后期管理和动态监测" "适时开展修复效果评估"
theorem rule_fa2fa2b150d9_25 (f : Key → Fact) :
    evaluate check_fa2fa2b150d9_25 f = .opposed ↔ Opposed check_fa2fa2b150d9_25 f :=
  opposed_iff _ _
example : probes check_fa2fa2b150d9_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第十三条（节选）　县（市、区）卫生健康行政主管部门应当每季度对本辖区分散式饮用水开展一次水质检测和卫生防护检查，并将检测情况及时通报相关部门及供水单位。
并列义务
-/
def check_a51a1a7c7a97_13 : Clause := .both "县（市、区）卫生健康行政主管部门" "每季度对本辖区分散式饮用水开展一次水质检测和卫生防护检查" "将检测情况及时通报相关部门及供水单位"
theorem rule_a51a1a7c7a97_13 (f : Key → Fact) :
    evaluate check_a51a1a7c7a97_13 f = .opposed ↔ Opposed check_a51a1a7c7a97_13 f :=
  opposed_iff _ _
example : probes check_a51a1a7c7a97_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第十六条（节选）　发现生态环境违法行为的，应当及时制止和查处。
条件义务
-/
def check_a51a1a7c7a97_16 : Clause := .duty "发现生态环境违法行为的" "" "及时制止和查处"
theorem rule_a51a1a7c7a97_16 (f : Key → Fact) :
    evaluate check_a51a1a7c7a97_16 f = .opposed ↔ Opposed check_a51a1a7c7a97_16 f :=
  opposed_iff _ _
example : probes check_a51a1a7c7a97_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
