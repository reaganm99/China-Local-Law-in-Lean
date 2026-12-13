import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第三十六条（节选）　蔬菜、农副产品的生产者应当在蔬菜、农副产品上市前，去除蔬菜、农副产品的枯叶、黄叶和杂物，实现净菜上市、洁净农副产品进城。
同一事项的主体范围与履行义务
-/
def check_6a263c1c4962_36 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "蔬菜、农副产品的生产者", "", "在蔬菜、农副产品上市前，去除蔬菜、农副产品的枯叶、黄叶和杂物，实现净菜上市、洁净农副产品进城", .duty⟩
theorem rule_6a263c1c4962_36 (e : Evidence) :
    review check_6a263c1c4962_36 e = outcome check_6a263c1c4962_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a263c1c4962_36.context = .yes ∧ e.party check_6a263c1c4962_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a263c1c4962_36.action = .yes ∧ qualification check_6a263c1c4962_36 e = .yes :=
  review_iff check_6a263c1c4962_36 e
example : tests check_6a263c1c4962_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第十九条（节选）　邕江滨水区域公共空间内应当合理配置防汛、治安、消防、医疗急救以及安全防护、近岸水上救助等安全保障设施，按照规定设置统一、规范的警示标识或者其他安全标识。
同一事项的主体范围与履行义务
-/
def check_720546f42490_19 : Rule :=
  ⟨"邕江滨水区域公共空间内", "依原条核实的行为主体或事项", "合理", "配置防汛、治安、消防、医疗急救以及安全防护、近岸水上救助等安全保障设施，按照规定设置统一、规范的警示标识或者其他安全标识", .duty⟩
theorem rule_720546f42490_19 (e : Evidence) :
    review check_720546f42490_19 e = outcome check_720546f42490_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_720546f42490_19.context = .yes ∧ e.party check_720546f42490_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_720546f42490_19.action = .yes ∧ qualification check_720546f42490_19 e = .yes :=
  review_iff check_720546f42490_19 e
example : tests check_720546f42490_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
