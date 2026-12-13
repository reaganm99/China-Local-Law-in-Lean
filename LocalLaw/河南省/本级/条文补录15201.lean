import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第二十三条（节选）　国民经济和社会发展规划纲要、计划的调整方案应当在省人大常委会举行全体会议审查的四十五日前，交财政经济委员会进行初步审查。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_eeb93629a5ec_23 : Rule :=
  ⟨"国民经济和社会发展规划纲要、计划的调整方案", "国民经济和社会发展规划纲要、计划的调整方案", "", "在省人大常委会举行全体会议审查的四十五日前，交财政经济委员会进行初步审查", .duty⟩
theorem rule_eeb93629a5ec_23 (e : Evidence) :
    review check_eeb93629a5ec_23 e = outcome check_eeb93629a5ec_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_eeb93629a5ec_23.context = .yes ∧ e.party check_eeb93629a5ec_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eeb93629a5ec_23.action = .yes ∧ qualification check_eeb93629a5ec_23 e = .yes :=
  review_iff check_eeb93629a5ec_23 e
example : tests check_eeb93629a5ec_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第十八条（节选）　失业保险金标准按照全省一类行政区域最低工资标准的百分之九十确定，省人民政府根据国家规定可以适当调整失业保险金标准。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_7cb307de9bd4_18 : Rule :=
  ⟨"失业保险金标准按照全省一类行政区域最低工资标准的百分之九十确定", "省人民政府根据国家规定", "", "适当调整失业保险金标准", .choice⟩
theorem rule_7cb307de9bd4_18 (e : Evidence) :
    review check_7cb307de9bd4_18 e = outcome check_7cb307de9bd4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cb307de9bd4_18.context = .yes ∧ e.party check_7cb307de9bd4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cb307de9bd4_18.action = .yes ∧ qualification check_7cb307de9bd4_18 e = .yes :=
  review_iff check_7cb307de9bd4_18 e
example : tests check_7cb307de9bd4_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
