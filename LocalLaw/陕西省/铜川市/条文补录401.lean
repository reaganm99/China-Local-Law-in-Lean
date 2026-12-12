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

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第二十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_75f8636c416e_22 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_75f8636c416e_22 (f : Key → Fact) :
    evaluate check_75f8636c416e_22 f = .opposed ↔ Opposed check_75f8636c416e_22 f :=
  opposed_iff _ _
example : probes check_75f8636c416e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第二十八条（节选）　对意见没有采纳的，应当向常务委员会组成人员和有关方面作出说明。
条件义务
-/
def check_75f8636c416e_28 : Clause := .duty "对意见没有采纳的" "" "向常务委员会组成人员和有关方面作出说明"
theorem rule_75f8636c416e_28 (f : Key → Fact) :
    evaluate check_75f8636c416e_28 f = .opposed ↔ Opposed check_75f8636c416e_28 f :=
  opposed_iff _ _
example : probes check_75f8636c416e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第三十九条（节选）　报请批准的市地方性法规与省人民政府规章相关规定不一致的，应当予以说明。
条件义务
-/
def check_75f8636c416e_39 : Clause := .duty "报请批准的市地方性法规与省人民政府规章相关规定不一致的" "" "予以说明"
theorem rule_75f8636c416e_39 (f : Key → Fact) :
    evaluate check_75f8636c416e_39 f = .opposed ↔ Opposed check_75f8636c416e_39 f :=
  opposed_iff _ _
example : probes check_75f8636c416e_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第六十条（节选）　市人民政府或者有关部门未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_75f8636c416e_60 : Clause := .duty "市人民政府或者有关部门未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_75f8636c416e_60 (f : Key → Fact) :
    evaluate check_75f8636c416e_60 f = .opposed ↔ Opposed check_75f8636c416e_60 f :=
  opposed_iff _ _
example : probes check_75f8636c416e_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第八条（节选）　二次供水设施属于建设项目配套工程的，应当与主体工程同时设计、同时施工、同时交付使用。
条件义务
-/
def check_08fe3243240e_8 : Clause := .duty "二次供水设施属于建设项目配套工程的" "" "与主体工程同时设计、同时施工、同时交付使用"
theorem rule_08fe3243240e_8 (f : Key → Fact) :
    evaluate check_08fe3243240e_8 f = .opposed ↔ Opposed check_08fe3243240e_8 f :=
  opposed_iff _ _
example : probes check_08fe3243240e_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第十二条（节选）　未经验收或者验收不合格的，不得擅自将二次供水设施与城市公共供水管网连接。
条件禁止
-/
def check_08fe3243240e_12 : Clause := .ban "未经验收或者验收不合格的" "" "擅自将二次供水设施与城市公共供水管网连接"
theorem rule_08fe3243240e_12 (f : Key → Fact) :
    evaluate check_08fe3243240e_12 f = .opposed ↔ Opposed check_08fe3243240e_12 f :=
  opposed_iff _ _
example : probes check_08fe3243240e_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第二十一条（节选）　卫生主管部门应当将二次供水水质卫生监督检测结果通报城市供水主管部门，并向社会公布。
并列义务
-/
def check_08fe3243240e_21 : Clause := .both "卫生主管部门" "将二次供水水质卫生监督检测结果通报城市供水主管部门" "向社会公布"
theorem rule_08fe3243240e_21 (f : Key → Fact) :
    evaluate check_08fe3243240e_21 f = .opposed ↔ Opposed check_08fe3243240e_21 f :=
  opposed_iff _ _
example : probes check_08fe3243240e_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第二十二条（节选）　水质不符合国家规定的生活饮用水卫生标准停止供水超过24小时的，应当向城市供水、卫生主管部门报告。
条件义务
-/
def check_08fe3243240e_22 : Clause := .duty "水质不符合国家规定的生活饮用水卫生标准停止供水超过24小时的" "" "向城市供水、卫生主管部门报告"
theorem rule_08fe3243240e_22 (f : Key → Fact) :
    evaluate check_08fe3243240e_22 f = .opposed ↔ Opposed check_08fe3243240e_22 f :=
  opposed_iff _ _
example : probes check_08fe3243240e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第十条（节选）　县（区）人民政府应当根据市人民政府的煤炭消费总量控制方案制定煤炭削减计划和清洁能源改造计划，并具体组织实施。
并列义务
-/
def check_4b13ea9cd0e2_10 : Clause := .both "县（区）人民政府" "根据市人民政府的煤炭消费总量控制方案制定煤炭削减计划和清洁能源改造计划" "具体组织实施"
theorem rule_4b13ea9cd0e2_10 (f : Key → Fact) :
    evaluate check_4b13ea9cd0e2_10 f = .opposed ↔ Opposed check_4b13ea9cd0e2_10 f :=
  opposed_iff _ _
example : probes check_4b13ea9cd0e2_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第十二条（节选）　未经行政审批部门审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_a8855950f0cf_12 : Clause := .ban "未经行政审批部门审查同意的" "建设单位" "开工建设"
theorem rule_a8855950f0cf_12 (f : Key → Fact) :
    evaluate check_a8855950f0cf_12 f = .opposed ↔ Opposed check_a8855950f0cf_12 f :=
  opposed_iff _ _
example : probes check_a8855950f0cf_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第二十五条（节选）　汛期影响防洪安全的，必须服从防汛指挥机构的紧急处理决定。
条件义务
-/
def check_a8855950f0cf_25 : Clause := .duty "汛期影响防洪安全的" "" "服从防汛指挥机构的紧急处理决定"
theorem rule_a8855950f0cf_25 (f : Key → Fact) :
    evaluate check_a8855950f0cf_25 f = .opposed ↔ Opposed check_a8855950f0cf_25 f :=
  opposed_iff _ _
example : probes check_a8855950f0cf_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第十九条（节选）　现有生活垃圾收集设施不符合生活垃圾分类标准的，应当予以改造。
条件义务
-/
def check_b3e9e3a88205_19 : Clause := .duty "现有生活垃圾收集设施不符合生活垃圾分类标准的" "" "予以改造"
theorem rule_b3e9e3a88205_19 (f : Key → Fact) :
    evaluate check_b3e9e3a88205_19 f = .opposed ↔ Opposed check_b3e9e3a88205_19 f :=
  opposed_iff _ _
example : probes check_b3e9e3a88205_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第十九条（节选）　照金革命旧址迁移异地保护、拆除或者灭失的，应当在原址设立必要的标志和说明。
条件义务
-/
def check_0b59817a509b_19 : Clause := .duty "照金革命旧址迁移异地保护、拆除或者灭失的" "" "在原址设立必要的标志和说明"
theorem rule_0b59817a509b_19 (f : Key → Fact) :
    evaluate check_0b59817a509b_19 f = .opposed ↔ Opposed check_0b59817a509b_19 f :=
  opposed_iff _ _
example : probes check_0b59817a509b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文节选
第十条（节选）　负有饮用水水源地监督管理职责的部门、单位应当建立举报奖励制度，并公布举报电话、电子邮箱和网络平台等。
并列义务
-/
def check_7cbd50ff406f_10 : Clause := .both "负有饮用水水源地监督管理职责的部门、单位" "建立举报奖励制度" "公布举报电话、电子邮箱和网络平台等"
theorem rule_7cbd50ff406f_10 (f : Key → Fact) :
    evaluate check_7cbd50ff406f_10 f = .opposed ↔ Opposed check_7cbd50ff406f_10 f :=
  opposed_iff _ _
example : probes check_7cbd50ff406f_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
