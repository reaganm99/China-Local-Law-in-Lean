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

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第七条（节选）　居民委员会、村民委员会、小区业主委员会应当就本区域内有关养犬事项依法制定公约，并组织实施。
并列义务
-/
def check_1d38b14489e8_7 : Clause := .both "居民委员会、村民委员会、小区业主委员会" "就本区域内有关养犬事项依法制定公约" "组织实施"
theorem rule_1d38b14489e8_7 (f : Key → Fact) :
    evaluate check_1d38b14489e8_7 f = .opposed ↔ Opposed check_1d38b14489e8_7 f :=
  opposed_iff _ _
example : probes check_1d38b14489e8_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第二十条（节选）　在重点管理区内养犬的，应当在办理养犬登记后告知所在物业服务企业。
条件义务
-/
def check_1d38b14489e8_20 : Clause := .duty "在重点管理区内养犬的" "" "在办理养犬登记后告知所在物业服务企业"
theorem rule_1d38b14489e8_20 (f : Key → Fact) :
    evaluate check_1d38b14489e8_20 f = .opposed ↔ Opposed check_1d38b14489e8_20 f :=
  opposed_iff _ _
example : probes check_1d38b14489e8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第四十条（节选）　犬只死亡的，犬只经营机构应当将犬只尸体送至有资质的场所进行无害化处理。
条件义务
-/
def check_1d38b14489e8_40 : Clause := .duty "犬只死亡的" "犬只经营机构" "将犬只尸体送至有资质的场所进行无害化处理"
theorem rule_1d38b14489e8_40 (f : Key → Fact) :
    evaluate check_1d38b14489e8_40 f = .opposed ↔ Opposed check_1d38b14489e8_40 f :=
  opposed_iff _ _
example : probes check_1d38b14489e8_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第二十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_0d01e7fd8e81_23 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_0d01e7fd8e81_23 (f : Key → Fact) :
    evaluate check_0d01e7fd8e81_23 f = .opposed ↔ Opposed check_0d01e7fd8e81_23 f :=
  opposed_iff _ _
example : probes check_0d01e7fd8e81_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第三十条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_0d01e7fd8e81_30 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_0d01e7fd8e81_30 (f : Key → Fact) :
    evaluate check_0d01e7fd8e81_30 f = .opposed ↔ Opposed check_0d01e7fd8e81_30 f :=
  opposed_iff _ _
example : probes check_0d01e7fd8e81_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第十八条（节选）　建设项目影响古树名木正常生长的，应当采取避让和保护措施。
条件义务
-/
def check_e692d64eda79_18 : Clause := .duty "建设项目影响古树名木正常生长的" "" "采取避让和保护措施"
theorem rule_e692d64eda79_18 (f : Key → Fact) :
    evaluate check_e692d64eda79_18 f = .opposed ↔ Opposed check_e692d64eda79_18 f :=
  opposed_iff _ _
example : probes check_e692d64eda79_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第九条（节选）　因城市绿线调整确需减少原规划绿地面积的，城乡规划行政主管部门应当会同城市绿化行政主管部门补足规划绿地面积。
条件义务
-/
def check_ff61b9dc1ac9_9 : Clause := .duty "因城市绿线调整确需减少原规划绿地面积的" "城乡规划行政主管部门" "会同城市绿化行政主管部门补足规划绿地面积"
theorem rule_ff61b9dc1ac9_9 (f : Key → Fact) :
    evaluate check_ff61b9dc1ac9_9 f = .opposed ↔ Opposed check_ff61b9dc1ac9_9 f :=
  opposed_iff _ _
example : probes check_ff61b9dc1ac9_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第三十四条（节选）　确需砍伐城市树木的，应当经依法审批。
条件义务
-/
def check_ff61b9dc1ac9_34 : Clause := .duty "确需砍伐城市树木的" "" "经依法审批"
theorem rule_ff61b9dc1ac9_34 (f : Key → Fact) :
    evaluate check_ff61b9dc1ac9_34 f = .opposed ↔ Opposed check_ff61b9dc1ac9_34 f :=
  opposed_iff _ _
example : probes check_ff61b9dc1ac9_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第三十八条（节选）　公安机关应当根据城市绿化行政主管部门移送的案件线索及时查办毁绿案件，并向城市绿化行政主管部门书面反馈办理结果。
并列义务
-/
def check_ff61b9dc1ac9_38 : Clause := .both "公安机关" "根据城市绿化行政主管部门移送的案件线索及时查办毁绿案件" "向城市绿化行政主管部门书面反馈办理结果"
theorem rule_ff61b9dc1ac9_38 (f : Key → Fact) :
    evaluate check_ff61b9dc1ac9_38 f = .opposed ↔ Opposed check_ff61b9dc1ac9_38 f :=
  opposed_iff _ _
example : probes check_ff61b9dc1ac9_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第十七条（节选）　市、县（市、区）人民政府城镇容貌和环境卫生主管部门应当加强对责任区城镇容貌和环境卫生的监督，并定期组织检查。
并列义务
-/
def check_4142b0dcd456_17 : Clause := .both "市、县（市、区）人民政府城镇容貌和环境卫生主管部门" "加强对责任区城镇容貌和环境卫生的监督" "定期组织检查"
theorem rule_4142b0dcd456_17 (f : Key → Fact) :
    evaluate check_4142b0dcd456_17 f = .opposed ↔ Opposed check_4142b0dcd456_17 f :=
  opposed_iff _ _
example : probes check_4142b0dcd456_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第二十二条（节选）　城镇道路两侧建筑物需要进行外立面装修或者改建临街门窗的，应当符合城镇容貌标准。
条件义务
-/
def check_4142b0dcd456_22 : Clause := .duty "城镇道路两侧建筑物需要进行外立面装修或者改建临街门窗的" "" "符合城镇容貌标准"
theorem rule_4142b0dcd456_22 (f : Key → Fact) :
    evaluate check_4142b0dcd456_22 f = .opposed ↔ Opposed check_4142b0dcd456_22 f :=
  opposed_iff _ _
example : probes check_4142b0dcd456_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第五十条（节选）　村民、居民应当将装饰装修房屋产生的建筑垃圾与生活垃圾分别收集，并堆放到指定地点。
并列义务
-/
def check_4142b0dcd456_50 : Clause := .both "村民、居民" "将装饰装修房屋产生的建筑垃圾与生活垃圾分别收集" "堆放到指定地点"
theorem rule_4142b0dcd456_50 (f : Key → Fact) :
    evaluate check_4142b0dcd456_50 f = .opposed ↔ Opposed check_4142b0dcd456_50 f :=
  opposed_iff _ _
example : probes check_4142b0dcd456_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第十一条（节选）　确需修改的，应当按照法定程序进行。
条件义务
-/
def check_461c8651c8b6_11 : Clause := .duty "确需修改的" "" "按照法定程序进行"
theorem rule_461c8651c8b6_11 (f : Key → Fact) :
    evaluate check_461c8651c8b6_11 f = .opposed ↔ Opposed check_461c8651c8b6_11 f :=
  opposed_iff _ _
example : probes check_461c8651c8b6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第四十八条（节选）　行为人拒不提供的，公安机关应当依据法律规定提供协助。
条件义务
-/
def check_cc49fe915bac_48 : Clause := .duty "行为人拒不提供的" "公安机关" "依据法律规定提供协助"
theorem rule_cc49fe915bac_48 (f : Key → Fact) :
    evaluate check_cc49fe915bac_48 f = .opposed ↔ Opposed check_cc49fe915bac_48 f :=
  opposed_iff _ _
example : probes check_cc49fe915bac_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第六十一条（节选）　市、县（市、区）人民政府应当按照有关规定统一购买云计算服务，并实施集中管理。
并列义务
-/
def check_9749cb09df81_61 : Clause := .both "市、县（市、区）人民政府" "按照有关规定统一购买云计算服务" "实施集中管理"
theorem rule_9749cb09df81_61 (f : Key → Fact) :
    evaluate check_9749cb09df81_61 f = .opposed ↔ Opposed check_9749cb09df81_61 f :=
  opposed_iff _ _
example : probes check_9749cb09df81_61 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第二十二条（节选）　举报事项经查证属实的，应当按照规定对举报人给予奖励。
条件义务
-/
def check_037a28b8c8f0_22 : Clause := .duty "举报事项经查证属实的" "" "按照规定对举报人给予奖励"
theorem rule_037a28b8c8f0_22 (f : Key → Fact) :
    evaluate check_037a28b8c8f0_22 f = .opposed ↔ Opposed check_037a28b8c8f0_22 f :=
  opposed_iff _ _
example : probes check_037a28b8c8f0_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第三十四条（节选）　城乡水务主管部门应当会同有关部门组织开展应急备用水源的规划和建设，并对应急备用水源进行保护。
并列义务
-/
def check_037a28b8c8f0_34 : Clause := .both "城乡水务主管部门" "会同有关部门组织开展应急备用水源的规划和建设" "对应急备用水源进行保护"
theorem rule_037a28b8c8f0_34 (f : Key → Fact) :
    evaluate check_037a28b8c8f0_34 f = .opposed ↔ Opposed check_037a28b8c8f0_34 f :=
  opposed_iff _ _
example : probes check_037a28b8c8f0_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第五十三条（节选）　企业事业单位和其他生产经营者排放污染物的，应当依照法律法规和国务院生态环境主管部门的规定设置、使用排污口。
条件义务
-/
def check_037a28b8c8f0_53 : Clause := .duty "企业事业单位和其他生产经营者排放污染物的" "" "依照法律法规和国务院生态环境主管部门的规定设置、使用排污口"
theorem rule_037a28b8c8f0_53 (f : Key → Fact) :
    evaluate check_037a28b8c8f0_53 f = .opposed ↔ Opposed check_037a28b8c8f0_53 f :=
  opposed_iff _ _
example : probes check_037a28b8c8f0_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第六十一条（节选）　自行综合利用的，不得产生二次污染。
条件禁止
-/
def check_037a28b8c8f0_61 : Clause := .ban "自行综合利用的" "" "产生二次污染"
theorem rule_037a28b8c8f0_61 (f : Key → Fact) :
    evaluate check_037a28b8c8f0_61 f = .opposed ↔ Opposed check_037a28b8c8f0_61 f :=
  opposed_iff _ _
example : probes check_037a28b8c8f0_61 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第六十四条（节选）　从事海洋航运的船舶进入内河和港口的，应当遵守内河的船舶污染物排放标准。
条件义务
-/
def check_037a28b8c8f0_64 : Clause := .duty "从事海洋航运的船舶进入内河和港口的" "" "遵守内河的船舶污染物排放标准"
theorem rule_037a28b8c8f0_64 (f : Key → Fact) :
    evaluate check_037a28b8c8f0_64 f = .opposed ↔ Opposed check_037a28b8c8f0_64 f :=
  opposed_iff _ _
example : probes check_037a28b8c8f0_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第十一条（节选）　总体规划和专项规划需要修改的，应当经原批准机关批准。
条件义务
-/
def check_e4bb4907277a_11 : Clause := .duty "总体规划和专项规划需要修改的" "" "经原批准机关批准"
theorem rule_e4bb4907277a_11 (f : Key → Fact) :
    evaluate check_e4bb4907277a_11 f = .opposed ↔ Opposed check_e4bb4907277a_11 f :=
  opposed_iff _ _
example : probes check_e4bb4907277a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第三十六条（节选）　有关单位和个人应当予以配合，并提供相关资料。
并列义务
-/
def check_63a70e1be7d2_36 : Clause := .both "有关单位和个人" "予以配合" "提供相关资料"
theorem rule_63a70e1be7d2_36 (f : Key → Fact) :
    evaluate check_63a70e1be7d2_36 f = .opposed ↔ Opposed check_63a70e1be7d2_36 f :=
  opposed_iff _ _
example : probes check_63a70e1be7d2_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第十条（节选）　其他部门编制专项规划涉及湿地保护的，应当征求自然资源主管部门的意见。
条件义务
-/
def check_868d250f2187_10 : Clause := .duty "其他部门编制专项规划涉及湿地保护的" "" "征求自然资源主管部门的意见"
theorem rule_868d250f2187_10 (f : Key → Fact) :
    evaluate check_868d250f2187_10 f = .opposed ↔ Opposed check_868d250f2187_10 f :=
  opposed_iff _ _
example : probes check_868d250f2187_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第十六条（节选）　建设项目选址、选线方案发生变更导致涉及一般湿地情形变更的，应当就涉及发生变更的部分重新按照程序征求意见。
条件义务
-/
def check_868d250f2187_16 : Clause := .duty "建设项目选址、选线方案发生变更导致涉及一般湿地情形变更的" "" "就涉及发生变更的部分重新按照程序征求意见"
theorem rule_868d250f2187_16 (f : Key → Fact) :
    evaluate check_868d250f2187_16 f = .opposed ↔ Opposed check_868d250f2187_16 f :=
  opposed_iff _ _
example : probes check_868d250f2187_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第二十四条（节选）　在湿地范围内依法新建、改建、扩建建筑物、构筑物的，应当符合有关规划要求。
条件义务
-/
def check_868d250f2187_24 : Clause := .duty "在湿地范围内依法新建、改建、扩建建筑物、构筑物的" "" "符合有关规划要求"
theorem rule_868d250f2187_24 (f : Key → Fact) :
    evaluate check_868d250f2187_24 f = .opposed ↔ Opposed check_868d250f2187_24 f :=
  opposed_iff _ _
example : probes check_868d250f2187_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文节选
第五条（节选）　各级人民政府及有关部门、单位、派出机构应当定期组织开展依法燃放烟花爆竹的宣传，并在重大节日期间加大宣传力度。
并列义务
-/
def check_99903a929475_5 : Clause := .both "各级人民政府及有关部门、单位、派出机构" "定期组织开展依法燃放烟花爆竹的宣传" "在重大节日期间加大宣传力度"
theorem rule_99903a929475_5 (f : Key → Fact) :
    evaluate check_99903a929475_5 f = .opposed ↔ Opposed check_99903a929475_5 f :=
  opposed_iff _ _
example : probes check_99903a929475_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文节选
第七条（节选）　无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当在其监护人或者其他完全民事行为能力人监护下进行。
条件义务
-/
def check_99903a929475_7 : Clause := .duty "无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的" "" "在其监护人或者其他完全民事行为能力人监护下进行"
theorem rule_99903a929475_7 (f : Key → Fact) :
    evaluate check_99903a929475_7 f = .opposed ↔ Opposed check_99903a929475_7 f :=
  opposed_iff _ _
example : probes check_99903a929475_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第二十一条（节选）　街道办事处、乡镇人民政府应当派员参加业主大会会议，并做好指导和监督工作。
并列义务
-/
def check_c8b7975faa86_21 : Clause := .both "街道办事处、乡镇人民政府" "派员参加业主大会会议" "做好指导和监督工作"
theorem rule_c8b7975faa86_21 (f : Key → Fact) :
    evaluate check_c8b7975faa86_21 f = .opposed ↔ Opposed check_c8b7975faa86_21 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第三十条（节选）　业主委员会未按期组织换届选举的，街道办事处、乡镇人民政府应当组建换届小组组织换届工作。
条件义务
-/
def check_c8b7975faa86_30 : Clause := .duty "业主委员会未按期组织换届选举的" "街道办事处、乡镇人民政府" "组建换届小组组织换届工作"
theorem rule_c8b7975faa86_30 (f : Key → Fact) :
    evaluate check_c8b7975faa86_30 f = .opposed ↔ Opposed check_c8b7975faa86_30 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第三十八条（节选）　业主对公示内容提出异议的，物业服务人应当予以答复。
条件义务
-/
def check_c8b7975faa86_38 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "予以答复"
theorem rule_c8b7975faa86_38 (f : Key → Fact) :
    evaluate check_c8b7975faa86_38 f = .opposed ↔ Opposed check_c8b7975faa86_38 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第五十条（节选）　没有物业服务人的，业主、物业使用人应当事先告知房屋所在地的社区居民委员会。
条件义务
-/
def check_c8b7975faa86_50 : Clause := .duty "没有物业服务人的" "业主、物业使用人" "事先告知房屋所在地的社区居民委员会"
theorem rule_c8b7975faa86_50 (f : Key → Fact) :
    evaluate check_c8b7975faa86_50 f = .opposed ↔ Opposed check_c8b7975faa86_50 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第五十一条（节选）　任何单位和个人因维护、更新、改造、运营等原因确需占用和挖掘物业服务区域内的道路、场地的，应当提前征得业主委员会、物业服务人的同意。
条件义务
-/
def check_c8b7975faa86_51 : Clause := .duty "任何单位和个人因维护、更新、改造、运营等原因确需占用和挖掘物业服务区域内的道路、场地的" "" "提前征得业主委员会、物业服务人的同意"
theorem rule_c8b7975faa86_51 (f : Key → Fact) :
    evaluate check_c8b7975faa86_51 f = .opposed ↔ Opposed check_c8b7975faa86_51 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第五十三条（节选）　经督促拒不改正的，物业服务人应当根据实际情况报告公安机关、消防救援机构等部门依法处理。
条件义务
-/
def check_c8b7975faa86_53 : Clause := .duty "经督促拒不改正的" "物业服务人" "根据实际情况报告公安机关、消防救援机构等部门依法处理"
theorem rule_c8b7975faa86_53 (f : Key → Fact) :
    evaluate check_c8b7975faa86_53 f = .opposed ↔ Opposed check_c8b7975faa86_53 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第五十四条（节选）　新建或者改扩建物业项目的，应当建设相对集中的公共充电基础设施或者预留建设安装条件。
条件义务
-/
def check_c8b7975faa86_54 : Clause := .duty "新建或者改扩建物业项目的" "" "建设相对集中的公共充电基础设施或者预留建设安装条件"
theorem rule_c8b7975faa86_54 (f : Key → Fact) :
    evaluate check_c8b7975faa86_54 f = .opposed ↔ Opposed check_c8b7975faa86_54 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第五十七条（节选）　一次或者单项应急使用维修资金金额较大的，应当经过工程造价咨询机构的审核。
条件义务
-/
def check_c8b7975faa86_57 : Clause := .duty "一次或者单项应急使用维修资金金额较大的" "" "经过工程造价咨询机构的审核"
theorem rule_c8b7975faa86_57 (f : Key → Fact) :
    evaluate check_c8b7975faa86_57 f = .opposed ↔ Opposed check_c8b7975faa86_57 f :=
  opposed_iff _ _
example : probes check_c8b7975faa86_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第二十八条（节选）　电梯使用单位和维护保养单位应当制定电梯事故应急专项预案，并定期开展应急处置演练。
并列义务
-/
def check_a42c22527636_28 : Clause := .both "电梯使用单位和维护保养单位" "制定电梯事故应急专项预案" "定期开展应急处置演练"
theorem rule_a42c22527636_28 (f : Key → Fact) :
    evaluate check_a42c22527636_28 f = .opposed ↔ Opposed check_a42c22527636_28 f :=
  opposed_iff _ _
example : probes check_a42c22527636_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文节选
第十一条（节选）　市、鱼台县人民政府应当加强对鱼台大米文化的宣传，并对具有历史、文学、艺术、科学价值的传统文化予以保护。
并列义务
-/
def check_5592ea641fa4_11 : Clause := .both "市、鱼台县人民政府" "加强对鱼台大米文化的宣传" "对具有历史、文学、艺术、科学价值的传统文化予以保护"
theorem rule_5592ea641fa4_11 (f : Key → Fact) :
    evaluate check_5592ea641fa4_11 f = .opposed ↔ Opposed check_5592ea641fa4_11 f :=
  opposed_iff _ _
example : probes check_5592ea641fa4_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
