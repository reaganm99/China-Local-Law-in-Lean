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

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第四十二条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_5da7cfe53458_42 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "予以反馈"
theorem rule_5da7cfe53458_42 (f : Key → Fact) :
    evaluate check_5da7cfe53458_42 f = .opposed ↔ Opposed check_5da7cfe53458_42 f :=
  opposed_iff _ _
example : probes check_5da7cfe53458_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第四十九条（节选）　召开听证会的，应当在听证会召开的十日以前将听证会的内容、时间、地点、参加听证会的组织和人员等在新闻媒体上予以公告。
条件义务
-/
def check_5da7cfe53458_49 : Clause := .duty "召开听证会的" "" "在听证会召开的十日以前将听证会的内容、时间、地点、参加听证会的组织和人员等在新闻媒体上予以公告"
theorem rule_5da7cfe53458_49 (f : Key → Fact) :
    evaluate check_5da7cfe53458_49 f = .opposed ↔ Opposed check_5da7cfe53458_49 f :=
  opposed_iff _ _
example : probes check_5da7cfe53458_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第七十四条（节选）　没有出现具体应用问题的，不得解释。
条件禁止
-/
def check_5da7cfe53458_74 : Clause := .ban "没有出现具体应用问题的" "" "解释"
theorem rule_5da7cfe53458_74 (f : Key → Fact) :
    evaluate check_5da7cfe53458_74 f = .opposed ↔ Opposed check_5da7cfe53458_74 f :=
  opposed_iff _ _
example : probes check_5da7cfe53458_74 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第七十五条（节选）　法规部分条文被修改或者法规被废止的，应当公布新的法规文本或者废止决定。
条件义务
-/
def check_5da7cfe53458_75 : Clause := .duty "法规部分条文被修改或者法规被废止的" "" "公布新的法规文本或者废止决定"
theorem rule_5da7cfe53458_75 (f : Key → Fact) :
    evaluate check_5da7cfe53458_75 f = .opposed ↔ Opposed check_5da7cfe53458_75 f :=
  opposed_iff _ _
example : probes check_5da7cfe53458_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第四条（节选）　市、县（市、区）人民政府应当将农村环境卫生管理工作纳入经济社会发展规划，并组织实施。
并列义务
-/
def check_d49ce57f65e5_4 : Clause := .both "市、县（市、区）人民政府" "将农村环境卫生管理工作纳入经济社会发展规划" "组织实施"
theorem rule_d49ce57f65e5_4 (f : Key → Fact) :
    evaluate check_d49ce57f65e5_4 f = .opposed ↔ Opposed check_d49ce57f65e5_4 f :=
  opposed_iff _ _
example : probes check_d49ce57f65e5_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文节选
第十五条（节选）　在古堆泉水资源保护范围内新建、改建、扩建建设项目的，建设单位应当在开工前取得市人民政府行政审批服务管理部门批准的的古堆泉水资源影响评价报告。
条件义务
-/
def check_a5a2842ebe55_15 : Clause := .duty "在古堆泉水资源保护范围内新建、改建、扩建建设项目的" "建设单位" "在开工前取得市人民政府行政审批服务管理部门批准的的古堆泉水资源影响评价报告"
theorem rule_a5a2842ebe55_15 (f : Key → Fact) :
    evaluate check_a5a2842ebe55_15 f = .opposed ↔ Opposed check_a5a2842ebe55_15 f :=
  opposed_iff _ _
example : probes check_a5a2842ebe55_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第八条（节选）　确需修改的，应当按照法定程序报批。
条件义务
-/
def check_e4ea228da7ef_8 : Clause := .duty "确需修改的" "" "按照法定程序报批"
theorem rule_e4ea228da7ef_8 (f : Key → Fact) :
    evaluate check_e4ea228da7ef_8 f = .opposed ↔ Opposed check_e4ea228da7ef_8 f :=
  opposed_iff _ _
example : probes check_e4ea228da7ef_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第十五条（节选）　建设项目涉及国家湿地公园的，建设单位应当在可行性研究报告、项目申请报告和初步设计文件中编制湿地保护、占有、使用、利用专篇。
条件义务
-/
def check_e4ea228da7ef_15 : Clause := .duty "建设项目涉及国家湿地公园的" "建设单位" "在可行性研究报告、项目申请报告和初步设计文件中编制湿地保护、占有、使用、利用专篇"
theorem rule_e4ea228da7ef_15 (f : Key → Fact) :
    evaluate check_e4ea228da7ef_15 f = .opposed ↔ Opposed check_e4ea228da7ef_15 f :=
  opposed_iff _ _
example : probes check_e4ea228da7ef_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第二十一条（节选）　申请在上述区域从事餐饮服务的，市、县（市、区）人民政府市场监督管理部门不得核发食品经营许可证和营业执照。
条件禁止
-/
def check_d04c33921bfa_21 : Clause := .ban "申请在上述区域从事餐饮服务的" "市、县（市、区）人民政府市场监督管理部门" "核发食品经营许可证和营业执照"
theorem rule_d04c33921bfa_21 (f : Key → Fact) :
    evaluate check_d04c33921bfa_21 f = .opposed ↔ Opposed check_d04c33921bfa_21 f :=
  opposed_iff _ _
example : probes check_d04c33921bfa_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第二十条（节选）　没有给水管网的，应当利用天然水源或者设置消防水池作为消防水源。
条件义务
-/
def check_f236c8fc8fb0_20 : Clause := .duty "没有给水管网的" "" "利用天然水源或者设置消防水池作为消防水源"
theorem rule_f236c8fc8fb0_20 (f : Key → Fact) :
    evaluate check_f236c8fc8fb0_20 f = .opposed ↔ Opposed check_f236c8fc8fb0_20 f :=
  opposed_iff _ _
example : probes check_f236c8fc8fb0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第五条（节选）　市人民政府和流域内县（市、区）人民政府应当将涑水河流域生态修复与保护工作纳入国民经济和社会发展规划，并组织实施。
并列义务
-/
def check_9e1b5bf1216a_5 : Clause := .both "市人民政府和流域内县（市、区）人民政府" "将涑水河流域生态修复与保护工作纳入国民经济和社会发展规划" "组织实施"
theorem rule_9e1b5bf1216a_5 (f : Key → Fact) :
    evaluate check_9e1b5bf1216a_5 f = .opposed ↔ Opposed check_9e1b5bf1216a_5 f :=
  opposed_iff _ _
example : probes check_9e1b5bf1216a_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第十五条（节选）　新登记或者补办的，应当使用市人民政府公安机关交通管理部门统一监制的电动自行车号牌或者临时号牌。
条件义务
-/
def check_d2a646298fb4_15 : Clause := .duty "新登记或者补办的" "" "使用市人民政府公安机关交通管理部门统一监制的电动自行车号牌或者临时号牌"
theorem rule_d2a646298fb4_15 (f : Key → Fact) :
    evaluate check_d2a646298fb4_15 f = .opposed ↔ Opposed check_d2a646298fb4_15 f :=
  opposed_iff _ _
example : probes check_d2a646298fb4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第二十五条（节选）　在电梯轿厢内安装电子显示屏等广告设施的，不得影响电梯安全运行。
条件禁止
-/
def check_06d3b005f081_25 : Clause := .ban "在电梯轿厢内安装电子显示屏等广告设施的" "" "影响电梯安全运行"
theorem rule_06d3b005f081_25 (f : Key → Fact) :
    evaluate check_06d3b005f081_25 f = .opposed ↔ Opposed check_06d3b005f081_25 f :=
  opposed_iff _ _
example : probes check_06d3b005f081_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第二十七条（节选）　学龄前儿童、行动不便人员等不宜单独乘用电梯的，应当在成年人陪同下乘用电梯。
条件义务
-/
def check_06d3b005f081_27 : Clause := .duty "学龄前儿童、行动不便人员等不宜单独乘用电梯的" "" "在成年人陪同下乘用电梯"
theorem rule_06d3b005f081_27 (f : Key → Fact) :
    evaluate check_06d3b005f081_27 f = .opposed ↔ Opposed check_06d3b005f081_27 f :=
  opposed_iff _ _
example : probes check_06d3b005f081_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第十九条（节选）　永济市人民政府应当将遗址保护范围内原有村民逐步迁出安置，并依法给予公平、合理的补偿。
并列义务
-/
def check_66cb47dcb11d_19 : Clause := .both "永济市人民政府" "将遗址保护范围内原有村民逐步迁出安置" "依法给予公平、合理的补偿"
theorem rule_66cb47dcb11d_19 (f : Key → Fact) :
    evaluate check_66cb47dcb11d_19 f = .opposed ↔ Opposed check_66cb47dcb11d_19 f :=
  opposed_iff _ _
example : probes check_66cb47dcb11d_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
