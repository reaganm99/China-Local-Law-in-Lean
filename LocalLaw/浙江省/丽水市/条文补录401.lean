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

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第二十九条（节选）　传统村落村民经批准易地建造住宅的，应当与村民委员会或者农村集体经济组织依法就原宅基地上的传统建筑处置达成协议。
条件义务
-/
def check_7902e4e621f0_29 : Clause := .duty "传统村落村民经批准易地建造住宅的" "" "与村民委员会或者农村集体经济组织依法就原宅基地上的传统建筑处置达成协议"
theorem rule_7902e4e621f0_29 (f : Key → Fact) :
    evaluate check_7902e4e621f0_29 f = .opposed ↔ Opposed check_7902e4e621f0_29 f :=
  opposed_iff _ _
example : probes check_7902e4e621f0_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第六条（节选）　省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入立法计划的，市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_e412f7978218_6 : Clause := .duty "省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入立法计划的" "市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_e412f7978218_6 (f : Key → Fact) :
    evaluate check_e412f7978218_6 f = .opposed ↔ Opposed check_e412f7978218_6 f :=
  opposed_iff _ _
example : probes check_e412f7978218_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第七条（节选）　市有关部门和单位申报列入市人民代表大会常务委员会立法计划的立法项目的，应当按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料。
条件义务
-/
def check_e412f7978218_7 : Clause := .duty "市有关部门和单位申报列入市人民代表大会常务委员会立法计划的立法项目的" "" "按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料"
theorem rule_e412f7978218_7 (f : Key → Fact) :
    evaluate check_e412f7978218_7 f = .opposed ↔ Opposed check_e412f7978218_7 f :=
  opposed_iff _ _
example : probes check_e412f7978218_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第十一条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_e412f7978218_11 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_e412f7978218_11 (f : Key → Fact) :
    evaluate check_e412f7978218_11 f = .opposed ↔ Opposed check_e412f7978218_11 f :=
  opposed_iff _ _
example : probes check_e412f7978218_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第二十六条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_e412f7978218_26 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_e412f7978218_26 (f : Key → Fact) :
    evaluate check_e412f7978218_26 f = .opposed ↔ Opposed check_e412f7978218_26 f :=
  opposed_iff _ _
example : probes check_e412f7978218_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第三十七条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_e412f7978218_37 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_e412f7978218_37 (f : Key → Fact) :
    evaluate check_e412f7978218_37 f = .opposed ↔ Opposed check_e412f7978218_37 f :=
  opposed_iff _ _
example : probes check_e412f7978218_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第五十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_e412f7978218_53 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_e412f7978218_53 (f : Key → Fact) :
    evaluate check_e412f7978218_53 f = .opposed ↔ Opposed check_e412f7978218_53 f :=
  opposed_iff _ _
example : probes check_e412f7978218_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第八条（节选）　有关行政机关依法作出对南明湖保护管理有重大影响的行政处罚和行政强制措施的，应当将处理结果告知南明湖保护管理部门。
条件义务
-/
def check_2e6147f04e90_8 : Clause := .duty "有关行政机关依法作出对南明湖保护管理有重大影响的行政处罚和行政强制措施的" "" "将处理结果告知南明湖保护管理部门"
theorem rule_2e6147f04e90_8 (f : Key → Fact) :
    evaluate check_2e6147f04e90_8 f = .opposed ↔ Opposed check_2e6147f04e90_8 f :=
  opposed_iff _ _
example : probes check_2e6147f04e90_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第十五条（节选）　水行政、交通运输主管部门应当根据职责分工组织南明湖内河道、航道的疏浚，并建立健全管理制度。
并列义务
-/
def check_2e6147f04e90_15 : Clause := .both "水行政、交通运输主管部门" "根据职责分工组织南明湖内河道、航道的疏浚" "建立健全管理制度"
theorem rule_2e6147f04e90_15 (f : Key → Fact) :
    evaluate check_2e6147f04e90_15 f = .opposed ↔ Opposed check_2e6147f04e90_15 f :=
  opposed_iff _ _
example : probes check_2e6147f04e90_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第二十八条（节选）　市容环境卫生行政主管部门应当制定生活垃圾分类的具体标准和方法，并向社会公布后组织实施。
并列义务
-/
def check_a584eab4605a_28 : Clause := .both "市容环境卫生行政主管部门" "制定生活垃圾分类的具体标准和方法" "向社会公布后组织实施"
theorem rule_a584eab4605a_28 (f : Key → Fact) :
    evaluate check_a584eab4605a_28 f = .opposed ↔ Opposed check_a584eab4605a_28 f :=
  opposed_iff _ _
example : probes check_a584eab4605a_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第四条（节选）　市、县（市）人民政府应当将大窑龙泉窑遗址保护纳入国民经济和社会发展规划及国土空间规划，并与相关的生态环境、道路交通和旅游开发等专项规划相衔接。
并列义务
-/
def check_81adc6cd3826_4 : Clause := .both "市、县（市）人民政府" "将大窑龙泉窑遗址保护纳入国民经济和社会发展规划及国土空间规划" "与相关的生态环境、道路交通和旅游开发等专项规划相衔接"
theorem rule_81adc6cd3826_4 (f : Key → Fact) :
    evaluate check_81adc6cd3826_4 f = .opposed ↔ Opposed check_81adc6cd3826_4 f :=
  opposed_iff _ _
example : probes check_81adc6cd3826_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第十四条（节选）　已有建筑物不符合遗址保护规划的，应当按照遗址保护规划的要求进行整治。
条件义务
-/
def check_81adc6cd3826_14 : Clause := .duty "已有建筑物不符合遗址保护规划的" "" "按照遗址保护规划的要求进行整治"
theorem rule_81adc6cd3826_14 (f : Key → Fact) :
    evaluate check_81adc6cd3826_14 f = .opposed ↔ Opposed check_81adc6cd3826_14 f :=
  opposed_iff _ _
example : probes check_81adc6cd3826_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第十二条（节选）　市、县（市、区）人民政府出让住宅用地涉及配建居家养老服务设施的，应当在土地使用权出让公告和合同中明确配建、移交的养老服务用房的建设要求、交付方式和产权归属等内容。
条件义务
-/
def check_30d928cca349_12 : Clause := .duty "市、县（市、区）人民政府出让住宅用地涉及配建居家养老服务设施的" "" "在土地使用权出让公告和合同中明确配建、移交的养老服务用房的建设要求、交付方式和产权归属等内容"
theorem rule_30d928cca349_12 (f : Key → Fact) :
    evaluate check_30d928cca349_12 f = .opposed ↔ Opposed check_30d928cca349_12 f :=
  opposed_iff _ _
example : probes check_30d928cca349_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文节选
第九条（节选）　工程监理合同中约定将扬尘污染防治纳入工程监理范围的，监理单位应当履行扬尘污染防治监理义务。
条件义务
-/
def check_dcc52cd1a220_9 : Clause := .duty "工程监理合同中约定将扬尘污染防治纳入工程监理范围的" "监理单位" "履行扬尘污染防治监理义务"
theorem rule_dcc52cd1a220_9 (f : Key → Fact) :
    evaluate check_dcc52cd1a220_9 f = .opposed ↔ Opposed check_dcc52cd1a220_9 f :=
  opposed_iff _ _
example : probes check_dcc52cd1a220_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第二十二条（节选）　获得县级以上道德模范、身边好人、最美志愿者等文明行为先进人物荣誉的，应当记入个人社会信用档案。
条件义务
-/
def check_7526da03158f_22 : Clause := .duty "获得县级以上道德模范、身边好人、最美志愿者等文明行为先进人物荣誉的" "" "记入个人社会信用档案"
theorem rule_7526da03158f_22 (f : Key → Fact) :
    evaluate check_7526da03158f_22 f = .opposed ↔ Opposed check_7526da03158f_22 f :=
  opposed_iff _ _
example : probes check_7526da03158f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第二十五条（节选）　不文明行为人对劝阻者进行辱骂、推搡、威胁的，相关行政执法部门应当对其不文明行为依法从重处罚。
条件义务
-/
def check_7526da03158f_25 : Clause := .duty "不文明行为人对劝阻者进行辱骂、推搡、威胁的" "相关行政执法部门" "对其不文明行为依法从重处罚"
theorem rule_7526da03158f_25 (f : Key → Fact) :
    evaluate check_7526da03158f_25 f = .opposed ↔ Opposed check_7526da03158f_25 f :=
  opposed_iff _ _
example : probes check_7526da03158f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
原文节选
第十二条（节选）　十四周岁以下未成年人燃放烟花爆竹的，应当由监护人或者其他成年人陪同看护。
条件义务
-/
def check_270a9c4cfc08_12 : Clause := .duty "十四周岁以下未成年人燃放烟花爆竹的" "" "由监护人或者其他成年人陪同看护"
theorem rule_270a9c4cfc08_12 (f : Key → Fact) :
    evaluate check_270a9c4cfc08_12 f = .opposed ↔ Opposed check_270a9c4cfc08_12 f :=
  opposed_iff _ _
example : probes check_270a9c4cfc08_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第三十条（节选）　设立业主监督委员会的，应当向县（市、区）物业主管部门备案。
条件义务
-/
def check_515ba591fc22_30 : Clause := .duty "设立业主监督委员会的" "" "向县（市、区）物业主管部门备案"
theorem rule_515ba591fc22_30 (f : Key → Fact) :
    evaluate check_515ba591fc22_30 f = .opposed ↔ Opposed check_515ba591fc22_30 f :=
  opposed_iff _ _
example : probes check_515ba591fc22_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第三十九条（节选）　业主对公布内容有异议的，物业服务人应当予以答复。
条件义务
-/
def check_515ba591fc22_39 : Clause := .duty "业主对公布内容有异议的" "物业服务人" "予以答复"
theorem rule_515ba591fc22_39 (f : Key → Fact) :
    evaluate check_515ba591fc22_39 f = .opposed ↔ Opposed check_515ba591fc22_39 f :=
  opposed_iff _ _
example : probes check_515ba591fc22_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第四十条（节选）　市物业主管部门应当会同相关部门制定物业服务等级标准，并向社会公布。
并列义务
-/
def check_515ba591fc22_40 : Clause := .both "市物业主管部门" "会同相关部门制定物业服务等级标准" "向社会公布"
theorem rule_515ba591fc22_40 (f : Key → Fact) :
    evaluate check_515ba591fc22_40 f = .opposed ↔ Opposed check_515ba591fc22_40 f :=
  opposed_iff _ _
example : probes check_515ba591fc22_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第四十八条（节选）　在物业管理区域内停放车辆的，应当在依法设置或者划定的车位内按照标示有序停放。
条件义务
-/
def check_515ba591fc22_48 : Clause := .duty "在物业管理区域内停放车辆的" "" "在依法设置或者划定的车位内按照标示有序停放"
theorem rule_515ba591fc22_48 (f : Key → Fact) :
    evaluate check_515ba591fc22_48 f = .opposed ↔ Opposed check_515ba591fc22_48 f :=
  opposed_iff _ _
example : probes check_515ba591fc22_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第十二条（节选）　电梯制造单位委托其他单位进行电梯安装、改造、修理的，受委托单位不得转委托或者变相转委托电梯安装、改造、修理业务。
条件禁止
-/
def check_3a127ea42977_12 : Clause := .ban "电梯制造单位委托其他单位进行电梯安装、改造、修理的" "受委托单位" "转委托或者变相转委托电梯安装、改造、修理业务"
theorem rule_3a127ea42977_12 (f : Key → Fact) :
    evaluate check_3a127ea42977_12 f = .opposed ↔ Opposed check_3a127ea42977_12 f :=
  opposed_iff _ _
example : probes check_3a127ea42977_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第十八条（节选）　修改革命遗址保护利用规划的，应当按照原申报程序报送审批和公布。
条件义务
-/
def check_73fbb7c1012e_18 : Clause := .duty "修改革命遗址保护利用规划的" "" "按照原申报程序报送审批和公布"
theorem rule_73fbb7c1012e_18 (f : Key → Fact) :
    evaluate check_73fbb7c1012e_18 f = .opposed ↔ Opposed check_73fbb7c1012e_18 f :=
  opposed_iff _ _
example : probes check_73fbb7c1012e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第二十三条（节选）　非国有革命遗址保护管理人对革命遗址进行修缮的，市、县（市、区）人民政府应当根据修缮情况给予补助。
条件义务
-/
def check_73fbb7c1012e_23 : Clause := .duty "非国有革命遗址保护管理人对革命遗址进行修缮的" "市、县（市、区）人民政府" "根据修缮情况给予补助"
theorem rule_73fbb7c1012e_23 (f : Key → Fact) :
    evaluate check_73fbb7c1012e_23 f = .opposed ↔ Opposed check_73fbb7c1012e_23 f :=
  opposed_iff _ _
example : probes check_73fbb7c1012e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第二十九条（节选）　制作电影、电视、公益广告等需要使用革命遗址的，应当征得革命遗址保护管理人的同意。
条件义务
-/
def check_73fbb7c1012e_29 : Clause := .duty "制作电影、电视、公益广告等需要使用革命遗址的" "" "征得革命遗址保护管理人的同意"
theorem rule_73fbb7c1012e_29 (f : Key → Fact) :
    evaluate check_73fbb7c1012e_29 f = .opposed ↔ Opposed check_73fbb7c1012e_29 f :=
  opposed_iff _ _
example : probes check_73fbb7c1012e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第二十七条（节选）　生态环境主管部门应当会同住房城乡建设、水行政等部门每年组织开展对饮用水水源水质、水量和水源保护情况的综合评估，并将评估结果报告本级人民政府。
并列义务
-/
def check_e73df4ca2105_27 : Clause := .both "生态环境主管部门" "会同住房城乡建设、水行政等部门每年组织开展对饮用水水源水质、水量和水源保护情况的综合评估" "将评估结果报告本级人民政府"
theorem rule_e73df4ca2105_27 (f : Key → Fact) :
    evaluate check_e73df4ca2105_27 f = .opposed ↔ Opposed check_e73df4ca2105_27 f :=
  opposed_iff _ _
example : probes check_e73df4ca2105_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
