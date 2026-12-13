import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第三十一条（节选）　生活垃圾应当由经批准设立的生活垃圾处理场站处理。
适用语境与履行义务
-/
def check_d60bbb56fa37_31 : Rule :=
  ⟨"生活垃圾", "生活垃圾", "", "由经批准设立的生活垃圾处理场站处理", .duty⟩
theorem rule_d60bbb56fa37_31 (e : Evidence) :
    review check_d60bbb56fa37_31 e = outcome check_d60bbb56fa37_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d60bbb56fa37_31.context = .yes ∧ e.party check_d60bbb56fa37_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d60bbb56fa37_31.action = .yes ∧ qualification check_d60bbb56fa37_31 e = .yes :=
  review_iff check_d60bbb56fa37_31 e
example : tests check_d60bbb56fa37_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第十二条（节选）　归侨、侨眷有权继承或者接受境外亲友的遗产、遗赠或者赠与。
适用语境与行使权利
-/
def check_7d9ddf058f06_12 : Rule :=
  ⟨"归侨、侨眷", "归侨、侨眷", "", "继承或者接受境外亲友的遗产、遗赠或者赠与", .right⟩
theorem rule_7d9ddf058f06_12 (e : Evidence) :
    review check_7d9ddf058f06_12 e = outcome check_7d9ddf058f06_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d9ddf058f06_12.context = .yes ∧ e.party check_7d9ddf058f06_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d9ddf058f06_12.action = .yes ∧ qualification check_7d9ddf058f06_12 e = .yes :=
  review_iff check_7d9ddf058f06_12 e
example : tests check_7d9ddf058f06_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第三十三条（节选）　进避风坞避风的船舶应当按照指令分类停泊。
适用语境与履行义务
-/
def check_476dde04e2fc_33 : Rule :=
  ⟨"进避风坞避风的船舶", "进避风坞避风的船舶", "", "按照指令分类停泊", .duty⟩
theorem rule_476dde04e2fc_33 (e : Evidence) :
    review check_476dde04e2fc_33 e = outcome check_476dde04e2fc_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_476dde04e2fc_33.context = .yes ∧ e.party check_476dde04e2fc_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_476dde04e2fc_33.action = .yes ∧ qualification check_476dde04e2fc_33 e = .yes :=
  review_iff check_476dde04e2fc_33 e
example : tests check_476dde04e2fc_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第五条（节选）　经确定具有保护价值的孤石、奇石等岩体不得破坏。
适用语境与禁止行为
-/
def check_ec0c86a69adf_5 : Rule :=
  ⟨"经确定具有保护价值的孤石、奇石等岩体", "经确定具有保护价值的孤石、奇石等岩体", "", "破坏", .ban⟩
theorem rule_ec0c86a69adf_5 (e : Evidence) :
    review check_ec0c86a69adf_5 e = outcome check_ec0c86a69adf_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec0c86a69adf_5.context = .yes ∧ e.party check_ec0c86a69adf_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec0c86a69adf_5.action = .yes ∧ qualification check_ec0c86a69adf_5 e = .yes :=
  review_iff check_ec0c86a69adf_5 e
example : tests check_ec0c86a69adf_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
