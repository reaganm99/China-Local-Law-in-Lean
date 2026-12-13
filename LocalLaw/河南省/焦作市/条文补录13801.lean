import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第二十一条（节选）　学校应当在学校门口设置硬质防冲撞设施。
适用语境与履行义务
-/
def check_f3cca04da104_21 : Rule :=
  ⟨"学校", "学校", "", "在学校门口设置硬质防冲撞设施", .duty⟩
theorem rule_f3cca04da104_21 (e : Evidence) :
    review check_f3cca04da104_21 e = outcome check_f3cca04da104_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3cca04da104_21.context = .yes ∧ e.party check_f3cca04da104_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3cca04da104_21.action = .yes ∧ qualification check_f3cca04da104_21 e = .yes :=
  review_iff check_f3cca04da104_21 e
example : tests check_f3cca04da104_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第二十四条（节选）　公园内建筑物、高大游乐设施、供配电和信息系统等应当安装雷电防控装置。
适用语境与履行义务
-/
def check_d5c8356ed507_24 : Rule :=
  ⟨"公园内建筑物、高大游乐设施、供配电和信息系统等", "公园内建筑物、高大游乐设施、供配电和信息系统等", "", "安装雷电防控装置", .duty⟩
theorem rule_d5c8356ed507_24 (e : Evidence) :
    review check_d5c8356ed507_24 e = outcome check_d5c8356ed507_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5c8356ed507_24.context = .yes ∧ e.party check_d5c8356ed507_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5c8356ed507_24.action = .yes ∧ qualification check_d5c8356ed507_24 e = .yes :=
  review_iff check_d5c8356ed507_24 e
example : tests check_d5c8356ed507_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第三十一条（节选）　在公园内开展游泳、水上运动等活动，应当在指定的水域和时段内进行，并佩戴相应的救生装备，确保安全。
适用语境与履行义务
-/
def check_d5c8356ed507_31 : Rule :=
  ⟨"在公园内开展游泳、水上运动等活动", "在公园内开展游泳、水上运动等活动", "", "在指定的水域和时段内进行，并佩戴相应的救生装备，确保安全", .duty⟩
theorem rule_d5c8356ed507_31 (e : Evidence) :
    review check_d5c8356ed507_31 e = outcome check_d5c8356ed507_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5c8356ed507_31.context = .yes ∧ e.party check_d5c8356ed507_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5c8356ed507_31.action = .yes ∧ qualification check_d5c8356ed507_31 e = .yes :=
  review_iff check_d5c8356ed507_31 e
example : tests check_d5c8356ed507_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第二十九条（节选）　城镇危房解危工程、建筑面积在五百平方米以下且高度十米以下的建（构）筑物以及道路和管线开口等建设工程项目，自然资源和规划主管部门可以适当简化规划许可程序。
适用语境与选择办理
-/
def check_ad3f4c51018f_29 : Rule :=
  ⟨"城镇危房解危工程、建筑面积在五百平方米以下且高度十米以下的建（构）筑物以及道路和管线开口等建设工程项目", "自然资源和规划主管部门", "", "适当简化规划许可程序", .choice⟩
theorem rule_ad3f4c51018f_29 (e : Evidence) :
    review check_ad3f4c51018f_29 e = outcome check_ad3f4c51018f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad3f4c51018f_29.context = .yes ∧ e.party check_ad3f4c51018f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad3f4c51018f_29.action = .yes ∧ qualification check_ad3f4c51018f_29 e = .yes :=
  review_iff check_ad3f4c51018f_29 e
example : tests check_ad3f4c51018f_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第十五条（节选）　市、县（市）、区人民政府及其有关部门，乡镇人民政府、街道办事处应当以社会主义核心价值观为引领，加强爱国主义、集体主义、社会主义教育，组织开展群众性精神文明创建和新时代文明实践活动，引导村（居）民崇德向善、助人为乐、诚实守信、孝老爱亲，弘扬中华优秀传统文化，倡导家庭家教家风建设，营造文明和谐邻里关系，促进城乡社区德治建设。
适用语境与履行义务
-/
def check_0adaa575d7d1_15 : Rule :=
  ⟨"市、县（市）、区人民政府及其有关部门", "乡镇人民政府、街道办事处", "", "以社会主义核心价值观为引领，加强爱国主义、集体主义、社会主义教育，组织开展群众性精神文明创建和新时代文明实践活动，引导村（居）民崇德向善、助人为乐、诚实守信、孝老爱亲，弘扬中华优秀传统文化，倡导家庭家教家风建设，营造文明和谐邻里关系，促进城乡社区德治建设", .duty⟩
theorem rule_0adaa575d7d1_15 (e : Evidence) :
    review check_0adaa575d7d1_15 e = outcome check_0adaa575d7d1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0adaa575d7d1_15.context = .yes ∧ e.party check_0adaa575d7d1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0adaa575d7d1_15.action = .yes ∧ qualification check_0adaa575d7d1_15 e = .yes :=
  review_iff check_0adaa575d7d1_15 e
example : tests check_0adaa575d7d1_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第二十条（节选）　市、沿河县（区）人民政府应当加快推进调蓄工程和水系连通工程建设，构建水网体系，增强大沙河抵御旱涝灾害和调蓄水资源能力。
适用语境与履行义务
-/
def check_dbc64dfbe1ad_20 : Rule :=
  ⟨"市、沿河县（区）人民政府", "市、沿河县（区）人民政府", "", "加快推进调蓄工程和水系连通工程建设，构建水网体系，增强大沙河抵御旱涝灾害和调蓄水资源能力", .duty⟩
theorem rule_dbc64dfbe1ad_20 (e : Evidence) :
    review check_dbc64dfbe1ad_20 e = outcome check_dbc64dfbe1ad_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbc64dfbe1ad_20.context = .yes ∧ e.party check_dbc64dfbe1ad_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbc64dfbe1ad_20.action = .yes ∧ qualification check_dbc64dfbe1ad_20 e = .yes :=
  review_iff check_dbc64dfbe1ad_20 e
example : tests check_dbc64dfbe1ad_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
