import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第三十条（节选）　生活垃圾的收集和清运，应当方便居民、日产日清，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c7b31f3f7b5_30 : Rule :=
  ⟨"生活垃圾的收集和清运，", "本分句依上下文确定的适用主体", "", "方便居民、日产日清，防止污染环境", .duty⟩
theorem rule_8c7b31f3f7b5_30 (e : Evidence) :
    review check_8c7b31f3f7b5_30 e = outcome check_8c7b31f3f7b5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c7b31f3f7b5_30.context = .yes ∧ e.party check_8c7b31f3f7b5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c7b31f3f7b5_30.action = .yes ∧ qualification check_8c7b31f3f7b5_30 e = .yes :=
  review_iff check_8c7b31f3f7b5_30 e
example : tests check_8c7b31f3f7b5_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第十八条（节选）　市、县（市、区）人民政府应当组织有关部门，采取截污治污、底泥清淤、垃圾清理等措施对水库水生态系统进行综合治理，种植有利于净化水体的水生植物，放养有利于净化水体的鱼类和底栖动物，增强和改善水生态系统自我净化功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63b72d68c5c6_18 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "组织有关部门，采取截污治污、底泥清淤、垃圾清理等措施对水库水生态系统进行综合治理，种植有利于净化水体的水生植物，放养有利于净化水体的鱼类和底栖动物，增强和改善水生态系统自我净化功能", .duty⟩
theorem rule_63b72d68c5c6_18 (e : Evidence) :
    review check_63b72d68c5c6_18 e = outcome check_63b72d68c5c6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_63b72d68c5c6_18.context = .yes ∧ e.party check_63b72d68c5c6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63b72d68c5c6_18.action = .yes ∧ qualification check_63b72d68c5c6_18 e = .yes :=
  review_iff check_63b72d68c5c6_18 e
example : tests check_63b72d68c5c6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第七条（节选）　在本市立法权限内，市人民代表大会常务委员会制定除应当由市人民代表大会制定地方性法规以外的其他地方性法规。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66c67b599b06_7 : Rule :=
  ⟨"在本市立法权限内，市人民代表大会常务委员会制定除", "本分句依上下文确定的适用主体", "", "由市人民代表大会制定地方性法规以外的其他地方性法规", .duty⟩
theorem rule_66c67b599b06_7 (e : Evidence) :
    review check_66c67b599b06_7 e = outcome check_66c67b599b06_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_66c67b599b06_7.context = .yes ∧ e.party check_66c67b599b06_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66c67b599b06_7.action = .yes ∧ qualification check_66c67b599b06_7 e = .yes :=
  review_iff check_66c67b599b06_7 e
example : tests check_66c67b599b06_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
