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

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第八条（节选）　市、县人民政府应当将明中都城和明皇陵遗址保护列入本级国民经济和社会发展规划及国土空间规划，并与相关的生态环境、道路交通和旅游开发等专项规划相衔接。
并列义务
-/
def check_71b5291fa827_8 : Clause := .both "市、县人民政府" "将明中都城和明皇陵遗址保护列入本级国民经济和社会发展规划及国土空间规划" "与相关的生态环境、道路交通和旅游开发等专项规划相衔接"
theorem rule_71b5291fa827_8 (f : Key → Fact) :
    evaluate check_71b5291fa827_8 f = .opposed ↔ Opposed check_71b5291fa827_8 f :=
  opposed_iff _ _
example : probes check_71b5291fa827_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第十四条（节选）　按照保护规划迁出村民、组织改造或者整治村民住宅的，县人民政府应当依法予以补偿、补助。
条件义务
-/
def check_71b5291fa827_14 : Clause := .duty "按照保护规划迁出村民、组织改造或者整治村民住宅的" "县人民政府" "依法予以补偿、补助"
theorem rule_71b5291fa827_14 (f : Key → Fact) :
    evaluate check_71b5291fa827_14 f = .opposed ↔ Opposed check_71b5291fa827_14 f :=
  opposed_iff _ _
example : probes check_71b5291fa827_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第十六条（节选）　利用荒山、荒坡、荒滩、废弃矿山开发乡村旅游项目且符合生态环境保护和相关规划要求的，市、县（市、区）人民政府应当优先安排建设用地计划指标。
条件义务
-/
def check_6aea984817b4_16 : Clause := .duty "利用荒山、荒坡、荒滩、废弃矿山开发乡村旅游项目且符合生态环境保护和相关规划要求的" "市、县（市、区）人民政府" "优先安排建设用地计划指标"
theorem rule_6aea984817b4_16 (f : Key → Fact) :
    evaluate check_6aea984817b4_16 f = .opposed ↔ Opposed check_6aea984817b4_16 f :=
  opposed_iff _ _
example : probes check_6aea984817b4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_9138bc4f11fe_8 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_9138bc4f11fe_8 (f : Key → Fact) :
    evaluate check_9138bc4f11fe_8 f = .opposed ↔ Opposed check_9138bc4f11fe_8 f :=
  opposed_iff _ _
example : probes check_9138bc4f11fe_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第十七条（节选）　对有关专门委员会或者工作委员会的重要的审查意见没有采纳的，应当向有关专门委员会或者工作委员会反馈。
条件义务
-/
def check_9138bc4f11fe_17 : Clause := .duty "对有关专门委员会或者工作委员会的重要的审查意见没有采纳的" "" "向有关专门委员会或者工作委员会反馈"
theorem rule_9138bc4f11fe_17 (f : Key → Fact) :
    evaluate check_9138bc4f11fe_17 f = .opposed ↔ Opposed check_9138bc4f11fe_17 f :=
  opposed_iff _ _
example : probes check_9138bc4f11fe_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第二十八条（节选）　申请人未履行承诺的，审批部门应当依照国家相关规定办理。
条件义务
-/
def check_3a4a2cfe2c46_28 : Clause := .duty "申请人未履行承诺的" "审批部门" "依照国家相关规定办理"
theorem rule_3a4a2cfe2c46_28 (f : Key → Fact) :
    evaluate check_3a4a2cfe2c46_28 f = .opposed ↔ Opposed check_3a4a2cfe2c46_28 f :=
  opposed_iff _ _
example : probes check_3a4a2cfe2c46_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第十二条（节选）　已建成住宅小区没有配套建设养老服务设施或者养老服务设施未达到规划要求和建设标准的，所在地县（市、区）人民政府应当通过新建、改建、购买、置换、租赁等方式逐步配置到位。
条件义务
-/
def check_0b0baaf00115_12 : Clause := .duty "已建成住宅小区没有配套建设养老服务设施或者养老服务设施未达到规划要求和建设标准的" "所在地县（市、区）人民政府" "通过新建、改建、购买、置换、租赁等方式逐步配置到位"
theorem rule_0b0baaf00115_12 (f : Key → Fact) :
    evaluate check_0b0baaf00115_12 f = .opposed ↔ Opposed check_0b0baaf00115_12 f :=
  opposed_iff _ _
example : probes check_0b0baaf00115_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第十一条（节选）　历史文化名城所在地的市、县（市、区）人民政府应当依法编制保护规划，并按法定程序报批。
并列义务
-/
def check_1ee4ce11d046_11 : Clause := .both "历史文化名城所在地的市、县（市、区）人民政府" "依法编制保护规划" "按法定程序报批"
theorem rule_1ee4ce11d046_11 (f : Key → Fact) :
    evaluate check_1ee4ce11d046_11 f = .opposed ↔ Opposed check_1ee4ce11d046_11 f :=
  opposed_iff _ _
example : probes check_1ee4ce11d046_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第十条（节选）　因城市规划调整或者城市基础设施建设等公共利益确需调整的，应当按照原审批程序重新审批。
条件义务
-/
def check_49cd2bc0ffd3_10 : Clause := .duty "因城市规划调整或者城市基础设施建设等公共利益确需调整的" "" "按照原审批程序重新审批"
theorem rule_49cd2bc0ffd3_10 (f : Key → Fact) :
    evaluate check_49cd2bc0ffd3_10 f = .opposed ↔ Opposed check_49cd2bc0ffd3_10 f :=
  opposed_iff _ _
example : probes check_49cd2bc0ffd3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第二十三条（节选）　城市绿化行政主管部门应当对绿化养护管理责任人履行养护管理责任情况进行监督，并给予技术指导。
并列义务
-/
def check_49cd2bc0ffd3_23 : Clause := .both "城市绿化行政主管部门" "对绿化养护管理责任人履行养护管理责任情况进行监督" "给予技术指导"
theorem rule_49cd2bc0ffd3_23 (f : Key → Fact) :
    evaluate check_49cd2bc0ffd3_23 f = .opposed ↔ Opposed check_49cd2bc0ffd3_23 f :=
  opposed_iff _ _
example : probes check_49cd2bc0ffd3_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第二十四条（节选）　树木生长影响市政管线、交通安全以及居民采光、通风和居住安全的，绿化养护管理责任人应当及时组织修剪。
条件义务
-/
def check_49cd2bc0ffd3_24 : Clause := .duty "树木生长影响市政管线、交通安全以及居民采光、通风和居住安全的" "绿化养护管理责任人" "及时组织修剪"
theorem rule_49cd2bc0ffd3_24 (f : Key → Fact) :
    evaluate check_49cd2bc0ffd3_24 f = .opposed ↔ Opposed check_49cd2bc0ffd3_24 f :=
  opposed_iff _ _
example : probes check_49cd2bc0ffd3_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第二十八条（节选）　确需在城市道路绿化带增设出入口的，审批部门应当征求城市绿化行政主管部门意见。
条件义务
-/
def check_49cd2bc0ffd3_28 : Clause := .duty "确需在城市道路绿化带增设出入口的" "审批部门" "征求城市绿化行政主管部门意见"
theorem rule_49cd2bc0ffd3_28 (f : Key → Fact) :
    evaluate check_49cd2bc0ffd3_28 f = .opposed ↔ Opposed check_49cd2bc0ffd3_28 f :=
  opposed_iff _ _
example : probes check_49cd2bc0ffd3_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第三十条（节选）　举报内容经查证属实的，应当给予举报人奖励。
条件义务
-/
def check_ad7f44e6dc70_30 : Clause := .duty "举报内容经查证属实的" "" "给予举报人奖励"
theorem rule_ad7f44e6dc70_30 (f : Key → Fact) :
    evaluate check_ad7f44e6dc70_30 f = .opposed ↔ Opposed check_ad7f44e6dc70_30 f :=
  opposed_iff _ _
example : probes check_ad7f44e6dc70_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473
原文节选
第八条（节选）　由此给已经取得许可销售烟花爆竹的经营者造成财产损失的，应当依法给予补偿。
条件义务
-/
def check_6d8230d008d2_8 : Clause := .duty "由此给已经取得许可销售烟花爆竹的经营者造成财产损失的" "" "依法给予补偿"
theorem rule_6d8230d008d2_8 (f : Key → Fact) :
    evaluate check_6d8230d008d2_8 f = .opposed ↔ Opposed check_6d8230d008d2_8 f :=
  opposed_iff _ _
example : probes check_6d8230d008d2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473
原文节选
第十三条（节选）　各级人民政府及其有关部门、单位应当加强依法燃放烟花爆竹的宣传、教育，并在重大节日、重污染天气期间加大宣传力度。
并列义务
-/
def check_6d8230d008d2_13 : Clause := .both "各级人民政府及其有关部门、单位" "加强依法燃放烟花爆竹的宣传、教育" "在重大节日、重污染天气期间加大宣传力度"
theorem rule_6d8230d008d2_13 (f : Key → Fact) :
    evaluate check_6d8230d008d2_13 f = .opposed ↔ Opposed check_6d8230d008d2_13 f :=
  opposed_iff _ _
example : probes check_6d8230d008d2_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第十二条（节选）　确需修改的，应当依法报请批准或者备案。
条件义务
-/
def check_a247c38206bb_12 : Clause := .duty "确需修改的" "" "依法报请批准或者备案"
theorem rule_a247c38206bb_12 (f : Key → Fact) :
    evaluate check_a247c38206bb_12 f = .opposed ↔ Opposed check_a247c38206bb_12 f :=
  opposed_iff _ _
example : probes check_a247c38206bb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第十六条（节选）　对列入国家级、省级、市级、县级非物质文化遗产代表性项目名录的，应当按照项目保护规划要求实行保护。
条件义务
-/
def check_a13211c19c37_16 : Clause := .duty "对列入国家级、省级、市级、县级非物质文化遗产代表性项目名录的" "" "按照项目保护规划要求实行保护"
theorem rule_a13211c19c37_16 (f : Key → Fact) :
    evaluate check_a13211c19c37_16 f = .opposed ↔ Opposed check_a13211c19c37_16 f :=
  opposed_iff _ _
example : probes check_a13211c19c37_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第二十七条（节选）　未取得代表性项目保护单位和代表性传承人资格的，不得以保护单位、代表性传承人的名义开展传承、传播活动。
条件禁止
-/
def check_a13211c19c37_27 : Clause := .ban "未取得代表性项目保护单位和代表性传承人资格的" "" "以保护单位、代表性传承人的名义开展传承、传播活动"
theorem rule_a13211c19c37_27 (f : Key → Fact) :
    evaluate check_a13211c19c37_27 f = .opposed ↔ Opposed check_a13211c19c37_27 f :=
  opposed_iff _ _
example : probes check_a13211c19c37_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第十二条（节选）　县（市、区）人民政府农业农村主管部门应当在政府组织建设的高标准农田项目验收合格后一个月内与项目所在乡镇人民政府办理高标准农田建设工程移交手续，并通告有关部门。
并列义务
-/
def check_3e5cfa2a25a7_12 : Clause := .both "县（市、区）人民政府农业农村主管部门" "在政府组织建设的高标准农田项目验收合格后一个月内与项目所在乡镇人民政府办理高标准农田建设工程移交手续" "通告有关部门"
theorem rule_3e5cfa2a25a7_12 (f : Key → Fact) :
    evaluate check_3e5cfa2a25a7_12 f = .opposed ↔ Opposed check_3e5cfa2a25a7_12 f :=
  opposed_iff _ _
example : probes check_3e5cfa2a25a7_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
