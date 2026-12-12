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

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第三十四条（节选）　公共体育设施开放实行收费的，应当对学生、老年人、残疾人等给予优惠。
条件义务
-/
def check_b5d95046d618_34 : Clause := .duty "公共体育设施开放实行收费的" "" "对学生、老年人、残疾人等给予优惠"
theorem rule_b5d95046d618_34 (f : Key → Fact) :
    evaluate check_b5d95046d618_34 f = .opposed ↔ Opposed check_b5d95046d618_34 f :=
  opposed_iff _ _
example : probes check_b5d95046d618_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第十一条（节选）　未经检定或者检定不合格的，不得安装。
条件禁止
-/
def check_4e48627bf47d_11 : Clause := .ban "未经检定或者检定不合格的" "" "安装"
theorem rule_4e48627bf47d_11 (f : Key → Fact) :
    evaluate check_4e48627bf47d_11 f = .opposed ↔ Opposed check_4e48627bf47d_11 f :=
  opposed_iff _ _
example : probes check_4e48627bf47d_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第十四条（节选）　供热管线按照规划需要穿越单位、厂区、宅院等区域的，有关单位和个人应当予以配合。
条件义务
-/
def check_4e48627bf47d_14 : Clause := .duty "供热管线按照规划需要穿越单位、厂区、宅院等区域的" "有关单位和个人" "予以配合"
theorem rule_4e48627bf47d_14 (f : Key → Fact) :
    evaluate check_4e48627bf47d_14 f = .opposed ↔ Opposed check_4e48627bf47d_14 f :=
  opposed_iff _ _
example : probes check_4e48627bf47d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第二十一条（节选）　用户具备分户用热计量条件的，供热企业应当按照用热量收费。
条件义务
-/
def check_4e48627bf47d_21 : Clause := .duty "用户具备分户用热计量条件的" "供热企业" "按照用热量收费"
theorem rule_4e48627bf47d_21 (f : Key → Fact) :
    evaluate check_4e48627bf47d_21 f = .opposed ↔ Opposed check_4e48627bf47d_21 f :=
  opposed_iff _ _
example : probes check_4e48627bf47d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第二十五条（节选）　用户拟停止或者恢复用热的，应当在每年10月15日前向供热企业提出。
条件义务
-/
def check_4e48627bf47d_25 : Clause := .duty "用户拟停止或者恢复用热的" "" "在每年10月15日前向供热企业提出"
theorem rule_4e48627bf47d_25 (f : Key → Fact) :
    evaluate check_4e48627bf47d_25 f = .opposed ↔ Opposed check_4e48627bf47d_25 f :=
  opposed_iff _ _
example : probes check_4e48627bf47d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第六条（节选）　物业服务企业应当对服务区域内违法养犬行为予以制止，并向有关行政管理部门报告。
并列义务
-/
def check_9ff6b7dfdd39_6 : Clause := .both "物业服务企业" "对服务区域内违法养犬行为予以制止" "向有关行政管理部门报告"
theorem rule_9ff6b7dfdd39_6 (f : Key → Fact) :
    evaluate check_9ff6b7dfdd39_6 f = .opposed ↔ Opposed check_9ff6b7dfdd39_6 f :=
  opposed_iff _ _
example : probes check_9ff6b7dfdd39_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第三十四条（节选）　运送犬只途经重点管理区的，应当将犬只装入犬笼。
条件义务
-/
def check_9ff6b7dfdd39_34 : Clause := .duty "运送犬只途经重点管理区的" "" "将犬只装入犬笼"
theorem rule_9ff6b7dfdd39_34 (f : Key → Fact) :
    evaluate check_9ff6b7dfdd39_34 f = .opposed ↔ Opposed check_9ff6b7dfdd39_34 f :=
  opposed_iff _ _
example : probes check_9ff6b7dfdd39_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第二十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_8cc1596624e5_24 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_8cc1596624e5_24 (f : Key → Fact) :
    evaluate check_8cc1596624e5_24 f = .opposed ↔ Opposed check_8cc1596624e5_24 f :=
  opposed_iff _ _
example : probes check_8cc1596624e5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第三十条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_8cc1596624e5_30 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_8cc1596624e5_30 (f : Key → Fact) :
    evaluate check_8cc1596624e5_30 f = .opposed ↔ Opposed check_8cc1596624e5_30 f :=
  opposed_iff _ _
example : probes check_8cc1596624e5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第五十六条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_8cc1596624e5_56 : Clause := .duty "地方性法规被修改的" "" "公布新的地方性法规文本"
theorem rule_8cc1596624e5_56 (f : Key → Fact) :
    evaluate check_8cc1596624e5_56 f = .opposed ↔ Opposed check_8cc1596624e5_56 f :=
  opposed_iff _ _
example : probes check_8cc1596624e5_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第五十九条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_8cc1596624e5_59 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_8cc1596624e5_59 (f : Key → Fact) :
    evaluate check_8cc1596624e5_59 f = .opposed ↔ Opposed check_8cc1596624e5_59 f :=
  opposed_iff _ _
example : probes check_8cc1596624e5_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第四十九条（节选）　保护责任人不具备维护和修缮能力的，县（市、区）人民政府应当采取维护、修缮等保护措施。
条件义务
-/
def check_3fcc33cad437_49 : Clause := .duty "保护责任人不具备维护和修缮能力的" "县（市、区）人民政府" "采取维护、修缮等保护措施"
theorem rule_3fcc33cad437_49 (f : Key → Fact) :
    evaluate check_3fcc33cad437_49 f = .opposed ↔ Opposed check_3fcc33cad437_49 f :=
  opposed_iff _ _
example : probes check_3fcc33cad437_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第五十一条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件义务
-/
def check_3fcc33cad437_51 : Clause := .duty "因特殊情况不能避开的" "" "尽可能实施原址保护"
theorem rule_3fcc33cad437_51 (f : Key → Fact) :
    evaluate check_3fcc33cad437_51 f = .opposed ↔ Opposed check_3fcc33cad437_51 f :=
  opposed_iff _ _
example : probes check_3fcc33cad437_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第十二条（节选）　市、县（市）人民政府自然资源和规划部门组织编制控制性详细规划涉及城镇开发边界内古树名木的，应当落实古树名木保护范围内的控制要求。
条件义务
-/
def check_2933b2590f2b_12 : Clause := .duty "市、县（市）人民政府自然资源和规划部门组织编制控制性详细规划涉及城镇开发边界内古树名木的" "" "落实古树名木保护范围内的控制要求"
theorem rule_2933b2590f2b_12 (f : Key → Fact) :
    evaluate check_2933b2590f2b_12 f = .opposed ↔ Opposed check_2933b2590f2b_12 f :=
  opposed_iff _ _
example : probes check_2933b2590f2b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第十三条（节选）　建设项目可能影响古树名木正常生长的，建设单位应当在项目选址、方案设计等环节采取避让措施。
条件义务
-/
def check_2933b2590f2b_13 : Clause := .duty "建设项目可能影响古树名木正常生长的" "建设单位" "在项目选址、方案设计等环节采取避让措施"
theorem rule_2933b2590f2b_13 (f : Key → Fact) :
    evaluate check_2933b2590f2b_13 f = .opposed ↔ Opposed check_2933b2590f2b_13 f :=
  opposed_iff _ _
example : probes check_2933b2590f2b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第十七条（节选）　市、县（市、区）人民政府古树名木主管部门应当无偿对养护责任人进行必要的养护知识技能培训，并为日常养护提供技术指导。
并列义务
-/
def check_2933b2590f2b_17 : Clause := .both "市、县（市、区）人民政府古树名木主管部门" "无偿对养护责任人进行必要的养护知识技能培训" "为日常养护提供技术指导"
theorem rule_2933b2590f2b_17 (f : Key → Fact) :
    evaluate check_2933b2590f2b_17 f = .opposed ↔ Opposed check_2933b2590f2b_17 f :=
  opposed_iff _ _
example : probes check_2933b2590f2b_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第十九条（节选）　巡查中发现古树名木以及保护名录中的古树后备资源生长环境、生长状况存在问题或者隐患的，应当及时采取相应的整改、养护措施。
条件义务
-/
def check_2933b2590f2b_19 : Clause := .duty "巡查中发现古树名木以及保护名录中的古树后备资源生长环境、生长状况存在问题或者隐患的" "" "及时采取相应的整改、养护措施"
theorem rule_2933b2590f2b_19 (f : Key → Fact) :
    evaluate check_2933b2590f2b_19 f = .opposed ↔ Opposed check_2933b2590f2b_19 f :=
  opposed_iff _ _
example : probes check_2933b2590f2b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第十九条（节选）　网格化服务管理事项在办结时限内未能办结的，办理部门、单位应当向分流、交办事项的网格化服务管理机构书面说明原因。
条件义务
-/
def check_2e5a840703cc_19 : Clause := .duty "网格化服务管理事项在办结时限内未能办结的" "办理部门、单位" "向分流、交办事项的网格化服务管理机构书面说明原因"
theorem rule_2e5a840703cc_19 (f : Key → Fact) :
    evaluate check_2e5a840703cc_19 f = .opposed ↔ Opposed check_2e5a840703cc_19 f :=
  opposed_iff _ _
example : probes check_2e5a840703cc_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第十八条（节选）　企业事业单位应当根据重污染天气应对预案的要求编制重污染天气应对响应操作方案，并按照规定执行相应的应对减排措施。
并列义务
-/
def check_f51297b3b9c9_18 : Clause := .both "企业事业单位" "根据重污染天气应对预案的要求编制重污染天气应对响应操作方案" "按照规定执行相应的应对减排措施"
theorem rule_f51297b3b9c9_18 (f : Key → Fact) :
    evaluate check_f51297b3b9c9_18 f = .opposed ↔ Opposed check_f51297b3b9c9_18 f :=
  opposed_iff _ _
example : probes check_f51297b3b9c9_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第四十一条（节选）　已建成的不符合规定的，应当由所在地县（市、区）人民政府责令限期搬迁或者关停。
条件义务
-/
def check_f51297b3b9c9_41 : Clause := .duty "已建成的不符合规定的" "" "由所在地县（市、区）人民政府责令限期搬迁或者关停"
theorem rule_f51297b3b9c9_41 (f : Key → Fact) :
    evaluate check_f51297b3b9c9_41 f = .opposed ↔ Opposed check_f51297b3b9c9_41 f :=
  opposed_iff _ _
example : probes check_f51297b3b9c9_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第四十五条（节选）　城区道路、国省干道、县乡公路路面破损的，应当及时进行修补。
条件义务
-/
def check_f51297b3b9c9_45 : Clause := .duty "城区道路、国省干道、县乡公路路面破损的" "" "及时进行修补"
theorem rule_f51297b3b9c9_45 (f : Key → Fact) :
    evaluate check_f51297b3b9c9_45 f = .opposed ↔ Opposed check_f51297b3b9c9_45 f :=
  opposed_iff _ _
example : probes check_f51297b3b9c9_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第四十六条（节选）　路面和露天停车场严重破损的，产权单位或者管理单位应当及时组织修复。
条件义务
-/
def check_f51297b3b9c9_46 : Clause := .duty "路面和露天停车场严重破损的" "产权单位或者管理单位" "及时组织修复"
theorem rule_f51297b3b9c9_46 (f : Key → Fact) :
    evaluate check_f51297b3b9c9_46 f = .opposed ↔ Opposed check_f51297b3b9c9_46 f :=
  opposed_iff _ _
example : probes check_f51297b3b9c9_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第十条（节选）　在大运河物质文化遗产保护范围和建设控制地带内进行工程建设的，应当遵守《中华人民共和国文物保护法》和有关法律法规的规定。
条件义务
-/
def check_3f97e241c666_10 : Clause := .duty "在大运河物质文化遗产保护范围和建设控制地带内进行工程建设的" "" "遵守《中华人民共和国文物保护法》和有关法律法规的规定"
theorem rule_3f97e241c666_10 (f : Key → Fact) :
    evaluate check_3f97e241c666_10 f = .opposed ↔ Opposed check_3f97e241c666_10 f :=
  opposed_iff _ _
example : probes check_3f97e241c666_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第三十条（节选）　市、县（市、区）人民政府民政、卫生健康、医疗保障、市场监督管理等部门应当及时受理失能老年人照护服务方面的投诉、举报，并按照职责分工及时核实处理。
并列义务
-/
def check_ce119d5a9910_30 : Clause := .both "市、县（市、区）人民政府民政、卫生健康、医疗保障、市场监督管理等部门" "及时受理失能老年人照护服务方面的投诉、举报" "按照职责分工及时核实处理"
theorem rule_ce119d5a9910_30 (f : Key → Fact) :
    evaluate check_ce119d5a9910_30 f = .opposed ↔ Opposed check_ce119d5a9910_30 f :=
  opposed_iff _ _
example : probes check_ce119d5a9910_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第十三条（节选）　涉及地名的，应当使用标准地名或者规范简称。
条件义务
-/
def check_6686af0e959d_13 : Clause := .duty "涉及地名的" "" "使用标准地名或者规范简称"
theorem rule_6686af0e959d_13 (f : Key → Fact) :
    evaluate check_6686af0e959d_13 f = .opposed ↔ Opposed check_6686af0e959d_13 f :=
  opposed_iff _ _
example : probes check_6686af0e959d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第十七条（节选）　行政审批服务部门对作出决定的期限公开向社会承诺的，应当在承诺的期限内作出决定。
条件义务
-/
def check_6686af0e959d_17 : Clause := .duty "行政审批服务部门对作出决定的期限公开向社会承诺的" "" "在承诺的期限内作出决定"
theorem rule_6686af0e959d_17 (f : Key → Fact) :
    evaluate check_6686af0e959d_17 f = .opposed ↔ Opposed check_6686af0e959d_17 f :=
  opposed_iff _ _
example : probes check_6686af0e959d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第十九条（节选）　法律、法规规定进行建设工程需要建设单位事先报请考古调查、勘探的，建设单位应当依法报请考古调查、勘探。
条件义务
-/
def check_306def16cd77_19 : Clause := .duty "法律、法规规定进行建设工程需要建设单位事先报请考古调查、勘探的" "建设单位" "依法报请考古调查、勘探"
theorem rule_306def16cd77_19 (f : Key → Fact) :
    evaluate check_306def16cd77_19 f = .opposed ↔ Opposed check_306def16cd77_19 f :=
  opposed_iff _ _
example : probes check_306def16cd77_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第二十二条（节选）　文物收藏单位应当及时完成对藏品的鉴选和定级，并报文物主管部门备案。
并列义务
-/
def check_306def16cd77_22 : Clause := .both "文物收藏单位" "及时完成对藏品的鉴选和定级" "报文物主管部门备案"
theorem rule_306def16cd77_22 (f : Key → Fact) :
    evaluate check_306def16cd77_22 f = .opposed ↔ Opposed check_306def16cd77_22 f :=
  opposed_iff _ _
example : probes check_306def16cd77_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第三十二条（节选）　未实行免费开放的，应当对持有效证件的未成年人、学生、教师、老年人、残疾人、军人、烈士遗属等给予减免门票费用优惠。
条件义务
-/
def check_306def16cd77_32 : Clause := .duty "未实行免费开放的" "" "对持有效证件的未成年人、学生、教师、老年人、残疾人、军人、烈士遗属等给予减免门票费用优惠"
theorem rule_306def16cd77_32 (f : Key → Fact) :
    evaluate check_306def16cd77_32 f = .opposed ↔ Opposed check_306def16cd77_32 f :=
  opposed_iff _ _
example : probes check_306def16cd77_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第四十条（节选）　文物主管部门应当建立举报奖励制度，并公布举报方式。
并列义务
-/
def check_306def16cd77_40 : Clause := .both "文物主管部门" "建立举报奖励制度" "公布举报方式"
theorem rule_306def16cd77_40 (f : Key → Fact) :
    evaluate check_306def16cd77_40 f = .opposed ↔ Opposed check_306def16cd77_40 f :=
  opposed_iff _ _
example : probes check_306def16cd77_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第十三条（节选）　涉及其他部门职责的，应当及时移交。
条件义务
-/
def check_c05b328b2e02_13 : Clause := .duty "涉及其他部门职责的" "" "及时移交"
theorem rule_c05b328b2e02_13 (f : Key → Fact) :
    evaluate check_c05b328b2e02_13 f = .opposed ↔ Opposed check_c05b328b2e02_13 f :=
  opposed_iff _ _
example : probes check_c05b328b2e02_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第十七条（节选）　举报事项经查证属实的，生态环境主管部门应当按照规定对举报人给予奖励。
条件义务
-/
def check_c05b328b2e02_17 : Clause := .duty "举报事项经查证属实的" "生态环境主管部门" "按照规定对举报人给予奖励"
theorem rule_c05b328b2e02_17 (f : Key → Fact) :
    evaluate check_c05b328b2e02_17 f = .opposed ↔ Opposed check_c05b328b2e02_17 f :=
  opposed_iff _ _
example : probes check_c05b328b2e02_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第二十条（节选）　发现排放废水达不到国家标准规范要求的，排放工业废水的企业应当立即关闭排污控制装置。
条件义务
-/
def check_c05b328b2e02_20 : Clause := .duty "发现排放废水达不到国家标准规范要求的" "排放工业废水的企业" "立即关闭排污控制装置"
theorem rule_c05b328b2e02_20 (f : Key → Fact) :
    evaluate check_c05b328b2e02_20 f = .opposed ↔ Opposed check_c05b328b2e02_20 f :=
  opposed_iff _ _
example : probes check_c05b328b2e02_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第四十六条（节选）　没有城镇污水管网并且不能自行处理达标排放的，不得开展餐饮加工经营活动。
条件禁止
-/
def check_c05b328b2e02_46 : Clause := .ban "没有城镇污水管网并且不能自行处理达标排放的" "" "开展餐饮加工经营活动"
theorem rule_c05b328b2e02_46 (f : Key → Fact) :
    evaluate check_c05b328b2e02_46 f = .opposed ↔ Opposed check_c05b328b2e02_46 f :=
  opposed_iff _ _
example : probes check_c05b328b2e02_46 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第十八条（节选）　消防专项规划不适应经济和社会发展需要的，应当及时调整。
条件义务
-/
def check_3c46f8904565_18 : Clause := .duty "消防专项规划不适应经济和社会发展需要的" "" "及时调整"
theorem rule_3c46f8904565_18 (f : Key → Fact) :
    evaluate check_3c46f8904565_18 f = .opposed ↔ Opposed check_3c46f8904565_18 f :=
  opposed_iff _ _
example : probes check_3c46f8904565_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第十九条（节选）　农村设有生产生活供水管网的，应当设置室外消火栓。
条件义务
-/
def check_3c46f8904565_19 : Clause := .duty "农村设有生产生活供水管网的" "" "设置室外消火栓"
theorem rule_3c46f8904565_19 (f : Key → Fact) :
    evaluate check_3c46f8904565_19 f = .opposed ↔ Opposed check_3c46f8904565_19 f :=
  opposed_iff _ _
example : probes check_3c46f8904565_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第二十七条（节选）　机关、团体、企业、事业等单位应当保障消防车通道畅通，并对消防车通道、消防登高操作面设置标志和标线标识。
并列义务
-/
def check_3c46f8904565_27 : Clause := .both "机关、团体、企业、事业等单位" "保障消防车通道畅通" "对消防车通道、消防登高操作面设置标志和标线标识"
theorem rule_3c46f8904565_27 (f : Key → Fact) :
    evaluate check_3c46f8904565_27 f = .opposed ↔ Opposed check_3c46f8904565_27 f :=
  opposed_iff _ _
example : probes check_3c46f8904565_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第三十九条（节选）　火灾事故发生地人民政府和相关部门、单位应当支持、配合火灾事故调查处理工作，并提供必要的便利条件。
并列义务
-/
def check_3c46f8904565_39 : Clause := .both "火灾事故发生地人民政府和相关部门、单位" "支持、配合火灾事故调查处理工作" "提供必要的便利条件"
theorem rule_3c46f8904565_39 (f : Key → Fact) :
    evaluate check_3c46f8904565_39 f = .opposed ↔ Opposed check_3c46f8904565_39 f :=
  opposed_iff _ _
example : probes check_3c46f8904565_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第五条（节选）　业主委员会应当支持、配合居民委员会、村民委员会依法履行自治管理职责，并接受其指导和监督。
并列义务
-/
def check_1d5ed61d42c6_5 : Clause := .both "业主委员会" "支持、配合居民委员会、村民委员会依法履行自治管理职责" "接受其指导和监督"
theorem rule_1d5ed61d42c6_5 (f : Key → Fact) :
    evaluate check_1d5ed61d42c6_5 f = .opposed ↔ Opposed check_1d5ed61d42c6_5 f :=
  opposed_iff _ _
example : probes check_1d5ed61d42c6_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第四十一条（节选）　专业性服务组织、环卫管理单位委托物业服务人代收费用的，应当签订代收协议。
条件义务
-/
def check_1d5ed61d42c6_41 : Clause := .duty "专业性服务组织、环卫管理单位委托物业服务人代收费用的" "" "签订代收协议"
theorem rule_1d5ed61d42c6_41 (f : Key → Fact) :
    evaluate check_1d5ed61d42c6_41 f = .opposed ↔ Opposed check_1d5ed61d42c6_41 f :=
  opposed_iff _ _
example : probes check_1d5ed61d42c6_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第四十五条（节选）　业主委托物业服务人就专有部分进行养护、维修、管理的，应当按照约定支付费用。
条件义务
-/
def check_1d5ed61d42c6_45 : Clause := .duty "业主委托物业服务人就专有部分进行养护、维修、管理的" "" "按照约定支付费用"
theorem rule_1d5ed61d42c6_45 (f : Key → Fact) :
    evaluate check_1d5ed61d42c6_45 f = .opposed ↔ Opposed check_1d5ed61d42c6_45 f :=
  opposed_iff _ _
example : probes check_1d5ed61d42c6_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第十九条（节选）　条件具备的，应当会同公安机关交通管理部门建设换乘枢纽、公共交通专用通道、公交港湾式停靠站台、出租车临时停靠点等设施。
条件义务
-/
def check_c558358b5288_19 : Clause := .duty "条件具备的" "" "会同公安机关交通管理部门建设换乘枢纽、公共交通专用通道、公交港湾式停靠站台、出租车临时停靠点等设施"
theorem rule_c558358b5288_19 (f : Key → Fact) :
    evaluate check_c558358b5288_19 f = .opposed ↔ Opposed check_c558358b5288_19 f :=
  opposed_iff _ _
example : probes check_c558358b5288_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第二十一条（节选）　对道路交通安全设施达不到规定标准的，不得通过竣工验收。
条件禁止
-/
def check_c558358b5288_21 : Clause := .ban "对道路交通安全设施达不到规定标准的" "" "通过竣工验收"
theorem rule_c558358b5288_21 (f : Key → Fact) :
    evaluate check_c558358b5288_21 f = .opposed ↔ Opposed check_c558358b5288_21 f :=
  opposed_iff _ _
example : probes check_c558358b5288_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第二十八条（节选）　需要绕行的，应当在绕行路口设置绕行标志。
条件义务
-/
def check_c558358b5288_28 : Clause := .duty "需要绕行的" "" "在绕行路口设置绕行标志"
theorem rule_c558358b5288_28 (f : Key → Fact) :
    evaluate check_c558358b5288_28 f = .opposed ↔ Opposed check_c558358b5288_28 f :=
  opposed_iff _ _
example : probes check_c558358b5288_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第三十三条（节选）　需要临时驶入的，应当向公安机关交通管理部门申请办理临时通行证。
条件义务
-/
def check_c558358b5288_33 : Clause := .duty "需要临时驶入的" "" "向公安机关交通管理部门申请办理临时通行证"
theorem rule_c558358b5288_33 (f : Key → Fact) :
    evaluate check_c558358b5288_33 f = .opposed ↔ Opposed check_c558358b5288_33 f :=
  opposed_iff _ _
example : probes check_c558358b5288_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第三十四条（节选）　使用场地发生变化需要转场（厂）的，应当使用运载车辆进行运输。
条件义务
-/
def check_c558358b5288_34 : Clause := .duty "使用场地发生变化需要转场（厂）的" "" "使用运载车辆进行运输"
theorem rule_c558358b5288_34 (f : Key → Fact) :
    evaluate check_c558358b5288_34 f = .opposed ↔ Opposed check_c558358b5288_34 f :=
  opposed_iff _ _
example : probes check_c558358b5288_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
