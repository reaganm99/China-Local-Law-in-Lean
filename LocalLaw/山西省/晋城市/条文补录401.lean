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

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织编制全域旅游发展规划，并向社会公布。
并列义务
-/
def check_97b272618250_9 : Clause := .both "市、县（市、区）人民政府" "组织编制全域旅游发展规划" "向社会公布"
theorem rule_97b272618250_9 (f : Key → Fact) :
    evaluate check_97b272618250_9 f = .opposed ↔ Opposed check_97b272618250_9 f :=
  opposed_iff _ _
example : probes check_97b272618250_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第十一条（节选）　市、县（市、区）人民政府应当组织对本级政府编制的全域旅游发展规划的实施情况进行评估，并向社会公布。
并列义务
-/
def check_97b272618250_11 : Clause := .both "市、县（市、区）人民政府" "组织对本级政府编制的全域旅游发展规划的实施情况进行评估" "向社会公布"
theorem rule_97b272618250_11 (f : Key → Fact) :
    evaluate check_97b272618250_11 f = .opposed ↔ Opposed check_97b272618250_11 f :=
  opposed_iff _ _
example : probes check_97b272618250_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第十三条（节选）　确需占用农用地的，应当依法先行办理农用地转用审批手续。
条件义务
-/
def check_f22978287496_13 : Clause := .duty "确需占用农用地的" "" "依法先行办理农用地转用审批手续"
theorem rule_f22978287496_13 (f : Key → Fact) :
    evaluate check_f22978287496_13 f = .opposed ↔ Opposed check_f22978287496_13 f :=
  opposed_iff _ _
example : probes check_f22978287496_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第二十八条（节选）　未经鉴定或者鉴定不合格的，不得投入使用。
条件禁止
-/
def check_f22978287496_28 : Clause := .ban "未经鉴定或者鉴定不合格的" "" "投入使用"
theorem rule_f22978287496_28 (f : Key → Fact) :
    evaluate check_f22978287496_28 f = .opposed ↔ Opposed check_f22978287496_28 f :=
  opposed_iff _ _
example : probes check_f22978287496_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第十五条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请本级人民代表大会或者其常务委员会制定法规。
条件义务
-/
def check_a4984693d1e8_15 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请本级人民代表大会或者其常务委员会制定法规"
theorem rule_a4984693d1e8_15 (f : Key → Fact) :
    evaluate check_a4984693d1e8_15 f = .opposed ↔ Opposed check_a4984693d1e8_15 f :=
  opposed_iff _ _
example : probes check_a4984693d1e8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第四十六条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当向其反馈。
条件义务
-/
def check_a4984693d1e8_46 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "向其反馈"
theorem rule_a4984693d1e8_46 (f : Key → Fact) :
    evaluate check_a4984693d1e8_46 f = .opposed ↔ Opposed check_a4984693d1e8_46 f :=
  opposed_iff _ _
example : probes check_a4984693d1e8_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第五十三条（节选）　举行听证会的，应当在听证会举行的十日以前将听证会的内容、时间、地点、参加听证会的组织和人员等在媒体上予以公告。
条件义务
-/
def check_a4984693d1e8_53 : Clause := .duty "举行听证会的" "" "在听证会举行的十日以前将听证会的内容、时间、地点、参加听证会的组织和人员等在媒体上予以公告"
theorem rule_a4984693d1e8_53 (f : Key → Fact) :
    evaluate check_a4984693d1e8_53 f = .opposed ↔ Opposed check_a4984693d1e8_53 f :=
  opposed_iff _ _
example : probes check_a4984693d1e8_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第七十五条（节选）　没有出现具体应用问题的，不得解释。
条件禁止
-/
def check_a4984693d1e8_75 : Clause := .ban "没有出现具体应用问题的" "" "解释"
theorem rule_a4984693d1e8_75 (f : Key → Fact) :
    evaluate check_a4984693d1e8_75 f = .opposed ↔ Opposed check_a4984693d1e8_75 f :=
  opposed_iff _ _
example : probes check_a4984693d1e8_75 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第七十六条（节选）　法规部分条文被修改或者法规被废止的，应当公布新的法规文本或者废止决定。
条件义务
-/
def check_a4984693d1e8_76 : Clause := .duty "法规部分条文被修改或者法规被废止的" "" "公布新的法规文本或者废止决定"
theorem rule_a4984693d1e8_76 (f : Key → Fact) :
    evaluate check_a4984693d1e8_76 f = .opposed ↔ Opposed check_a4984693d1e8_76 f :=
  opposed_iff _ _
example : probes check_a4984693d1e8_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第十条（节选）　卫生健康行政管理部门应当加强生活饮用水的卫生监督监测工作，并建立居民生活饮用水卫生监测信息公示制度。
并列义务
-/
def check_5800c291cb21_10 : Clause := .both "卫生健康行政管理部门" "加强生活饮用水的卫生监督监测工作" "建立居民生活饮用水卫生监测信息公示制度"
theorem rule_5800c291cb21_10 (f : Key → Fact) :
    evaluate check_5800c291cb21_10 f = .opposed ↔ Opposed check_5800c291cb21_10 f :=
  opposed_iff _ _
example : probes check_5800c291cb21_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_5800c291cb21_13 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_5800c291cb21_13 (f : Key → Fact) :
    evaluate check_5800c291cb21_13 f = .opposed ↔ Opposed check_5800c291cb21_13 f :=
  opposed_iff _ _
example : probes check_5800c291cb21_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第二十九条（节选）　城市公共供水管网结算水表发生损毁、停行、逆行、滞行的，公共供水单位应当予以维修或者更换。
条件义务
-/
def check_5800c291cb21_29 : Clause := .duty "城市公共供水管网结算水表发生损毁、停行、逆行、滞行的" "公共供水单位" "予以维修或者更换"
theorem rule_5800c291cb21_29 (f : Key → Fact) :
    evaluate check_5800c291cb21_29 f = .opposed ↔ Opposed check_5800c291cb21_29 f :=
  opposed_iff _ _
example : probes check_5800c291cb21_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第三十六条（节选）　单位或者个人发现供水水质受污染或者不符合国家生活饮用水卫生标准的，应当及时向城市供水、卫生健康、生态环境行政主管部门或者公共供水单位报告。
条件义务
-/
def check_5800c291cb21_36 : Clause := .duty "单位或者个人发现供水水质受污染或者不符合国家生活饮用水卫生标准的" "" "及时向城市供水、卫生健康、生态环境行政主管部门或者公共供水单位报告"
theorem rule_5800c291cb21_36 (f : Key → Fact) :
    evaluate check_5800c291cb21_36 f = .opposed ↔ Opposed check_5800c291cb21_36 f :=
  opposed_iff _ _
example : probes check_5800c291cb21_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第三十八条（节选）　新建、改建、扩建的建筑物对供水水压要求超过公共供水管网正常服务压力的，应当配套设置居民二次供水设施。
条件义务
-/
def check_5800c291cb21_38 : Clause := .duty "新建、改建、扩建的建筑物对供水水压要求超过公共供水管网正常服务压力的" "" "配套设置居民二次供水设施"
theorem rule_5800c291cb21_38 (f : Key → Fact) :
    evaluate check_5800c291cb21_38 f = .opposed ↔ Opposed check_5800c291cb21_38 f :=
  opposed_iff _ _
example : probes check_5800c291cb21_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第四十一条（节选）　居民二次供水设施改造需要使用住宅专项维修资金的，应当按照住宅专项维修资金的相关规定执行。
条件义务
-/
def check_5800c291cb21_41 : Clause := .duty "居民二次供水设施改造需要使用住宅专项维修资金的" "" "按照住宅专项维修资金的相关规定执行"
theorem rule_5800c291cb21_41 (f : Key → Fact) :
    evaluate check_5800c291cb21_41 f = .opposed ↔ Opposed check_5800c291cb21_41 f :=
  opposed_iff _ _
example : probes check_5800c291cb21_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第二十三条（节选）　因特殊原因迁移的，应当按照法定程序进行审批。
条件义务
-/
def check_2d6f0502d85c_23 : Clause := .duty "因特殊原因迁移的" "" "按照法定程序进行审批"
theorem rule_2d6f0502d85c_23 (f : Key → Fact) :
    evaluate check_2d6f0502d85c_23 f = .opposed ↔ Opposed check_2d6f0502d85c_23 f :=
  opposed_iff _ _
example : probes check_2d6f0502d85c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第十七条（节选）　基层医疗卫生机构应当为其开展服务提供便利，并给予相应的补助。
并列义务
-/
def check_e566fd6e885a_17 : Clause := .both "基层医疗卫生机构" "为其开展服务提供便利" "给予相应的补助"
theorem rule_e566fd6e885a_17 (f : Key → Fact) :
    evaluate check_e566fd6e885a_17 f = .opposed ↔ Opposed check_e566fd6e885a_17 f :=
  opposed_iff _ _
example : probes check_e566fd6e885a_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第十六条（节选）　县（市、区）人民政府应当开展古堡的调查初审工作，并将审核通过名单向市文物行政主管部门进行申请认定。
并列义务
-/
def check_ac4325271650_16 : Clause := .both "县（市、区）人民政府" "开展古堡的调查初审工作" "将审核通过名单向市文物行政主管部门进行申请认定"
theorem rule_ac4325271650_16 (f : Key → Fact) :
    evaluate check_ac4325271650_16 f = .opposed ↔ Opposed check_ac4325271650_16 f :=
  opposed_iff _ _
example : probes check_ac4325271650_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第十条（节选）　在泉域保护范围内新建、改建、扩建建设项目的，建设单位应当在开工前取得市人民政府行政审批服务管理部门批准的泉域水资源影响评价报告。
条件义务
-/
def check_9391715c42a3_10 : Clause := .duty "在泉域保护范围内新建、改建、扩建建设项目的" "建设单位" "在开工前取得市人民政府行政审批服务管理部门批准的泉域水资源影响评价报告"
theorem rule_9391715c42a3_10 (f : Key → Fact) :
    evaluate check_9391715c42a3_10 f = .opposed ↔ Opposed check_9391715c42a3_10 f :=
  opposed_iff _ _
example : probes check_9391715c42a3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第十七条（节选）　因突发事件需临时启用自备水井的，应当遵守国家相关规定。
条件义务
-/
def check_9391715c42a3_17 : Clause := .duty "因突发事件需临时启用自备水井的" "" "遵守国家相关规定"
theorem rule_9391715c42a3_17 (f : Key → Fact) :
    evaluate check_9391715c42a3_17 f = .opposed ↔ Opposed check_9391715c42a3_17 f :=
  opposed_iff _ _
example : probes check_9391715c42a3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第十八条（节选）　取水权、取水用途确需变更的，应当办理变更手续。
条件义务
-/
def check_9391715c42a3_18 : Clause := .duty "取水权、取水用途确需变更的" "" "办理变更手续"
theorem rule_9391715c42a3_18 (f : Key → Fact) :
    evaluate check_9391715c42a3_18 f = .opposed ↔ Opposed check_9391715c42a3_18 f :=
  opposed_iff _ _
example : probes check_9391715c42a3_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第十九条（节选）　确需变更的，应当向人民政府行政审批部门提出书面申请。
条件义务
-/
def check_f1fafba5e8d3_19 : Clause := .duty "确需变更的" "" "向人民政府行政审批部门提出书面申请"
theorem rule_f1fafba5e8d3_19 (f : Key → Fact) :
    evaluate check_f1fafba5e8d3_19 f = .opposed ↔ Opposed check_f1fafba5e8d3_19 f :=
  opposed_iff _ _
example : probes check_f1fafba5e8d3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第十八条（节选）　对不符合国土空间用途管制要求的，市、县（市、区）人民政府规划许可审批主管部门不得办理规划许可。
条件禁止
-/
def check_597826c4111f_18 : Clause := .ban "对不符合国土空间用途管制要求的" "市、县（市、区）人民政府规划许可审批主管部门" "办理规划许可"
theorem rule_597826c4111f_18 (f : Key → Fact) :
    evaluate check_597826c4111f_18 f = .opposed ↔ Opposed check_597826c4111f_18 f :=
  opposed_iff _ _
example : probes check_597826c4111f_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第二十六条（节选）　排污单位应当按照法律、行政法规和国务院环境保护、水行政主管部门的规定设置河湖排污口，并安装标志牌。
并列义务
-/
def check_597826c4111f_26 : Clause := .both "排污单位" "按照法律、行政法规和国务院环境保护、水行政主管部门的规定设置河湖排污口" "安装标志牌"
theorem rule_597826c4111f_26 (f : Key → Fact) :
    evaluate check_597826c4111f_26 f = .opposed ↔ Opposed check_597826c4111f_26 f :=
  opposed_iff _ _
example : probes check_597826c4111f_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第十七条（节选）　海绵城市建设项目未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_018d9e7c0ba6_17 : Clause := .ban "海绵城市建设项目未经验收或者验收不合格的" "" "交付使用"
theorem rule_018d9e7c0ba6_17 (f : Key → Fact) :
    evaluate check_018d9e7c0ba6_17 f = .opposed ↔ Opposed check_018d9e7c0ba6_17 f :=
  opposed_iff _ _
example : probes check_018d9e7c0ba6_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第八条（节选）　确需修改的，应当按照法定程序报批。
条件义务
-/
def check_2b42f313ba9f_8 : Clause := .duty "确需修改的" "" "按照法定程序报批"
theorem rule_2b42f313ba9f_8 (f : Key → Fact) :
    evaluate check_2b42f313ba9f_8 f = .opposed ↔ Opposed check_2b42f313ba9f_8 f :=
  opposed_iff _ _
example : probes check_2b42f313ba9f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第十三条（节选）　确需在湿地公园内采集植物、植物繁殖材料和其他林副产品的，应当遵守湿地公园的管理规定。
条件义务
-/
def check_2b42f313ba9f_13 : Clause := .duty "确需在湿地公园内采集植物、植物繁殖材料和其他林副产品的" "" "遵守湿地公园的管理规定"
theorem rule_2b42f313ba9f_13 (f : Key → Fact) :
    evaluate check_2b42f313ba9f_13 f = .opposed ↔ Opposed check_2b42f313ba9f_13 f :=
  opposed_iff _ _
example : probes check_2b42f313ba9f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第八条（节选）　有关部门应当对投诉举报的内容及时调查核实、依法处理，并按照规定予以回复。
并列义务
-/
def check_c1de956f4ed7_8 : Clause := .both "有关部门" "对投诉举报的内容及时调查核实、依法处理" "按照规定予以回复"
theorem rule_c1de956f4ed7_8 (f : Key → Fact) :
    evaluate check_c1de956f4ed7_8 f = .opposed ↔ Opposed check_c1de956f4ed7_8 f :=
  opposed_iff _ _
example : probes check_c1de956f4ed7_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第四十四条（节选）　物业服务人利用物业管理区域内的共用部位、共用设施设备进行经营的，应当经相关业主和业主大会同意并按照规定办理有关手续。
条件义务
-/
def check_c1de956f4ed7_44 : Clause := .duty "物业服务人利用物业管理区域内的共用部位、共用设施设备进行经营的" "" "经相关业主和业主大会同意并按照规定办理有关手续"
theorem rule_c1de956f4ed7_44 (f : Key → Fact) :
    evaluate check_c1de956f4ed7_44 f = .opposed ↔ Opposed check_c1de956f4ed7_44 f :=
  opposed_iff _ _
example : probes check_c1de956f4ed7_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第二十八条（节选）　停放区域有停车方向指示的，应当按停车方向指示停车。
条件义务
-/
def check_148d9875ddd9_28 : Clause := .duty "停放区域有停车方向指示的" "" "按停车方向指示停车"
theorem rule_148d9875ddd9_28 (f : Key → Fact) :
    evaluate check_148d9875ddd9_28 f = .opposed ↔ Opposed check_148d9875ddd9_28 f :=
  opposed_iff _ _
example : probes check_148d9875ddd9_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第十二条（节选）　使用财政性资金的建设项目设置电梯的，应当将电梯故障率和电梯制造单位、经营单位的售后服务、信用状况等纳入采购或者招标评定内容。
条件义务
-/
def check_902c95b2f951_12 : Clause := .duty "使用财政性资金的建设项目设置电梯的" "" "将电梯故障率和电梯制造单位、经营单位的售后服务、信用状况等纳入采购或者招标评定内容"
theorem rule_902c95b2f951_12 (f : Key → Fact) :
    evaluate check_902c95b2f951_12 f = .opposed ↔ Opposed check_902c95b2f951_12 f :=
  opposed_iff _ _
example : probes check_902c95b2f951_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
