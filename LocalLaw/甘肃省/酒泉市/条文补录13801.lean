import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第十五条（节选）　尚未取得号牌、行驶证的电动车，需要临时上道路行驶的，应当取得临时通行号牌。
适用语境与履行义务
-/
def check_dd769864939c_15 : Rule :=
  ⟨"尚未取得号牌、行驶证的电动车，需要临时上道路行驶的", "尚未取得号牌、行驶证的电动车，需要临时上道路行驶的", "", "取得临时通行号牌", .duty⟩
theorem rule_dd769864939c_15 (e : Evidence) :
    review check_dd769864939c_15 e = outcome check_dd769864939c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd769864939c_15.context = .yes ∧ e.party check_dd769864939c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd769864939c_15.action = .yes ∧ qualification check_dd769864939c_15 e = .yes :=
  review_iff check_dd769864939c_15 e
example : tests check_dd769864939c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第二十条（节选）　本条例施行前购买的不符合国家安全技术标准的电动自行车和未经国家机动车产品主管部门许可生产或者不符合国家安全技术标准的电动普通摩托车、电动轻便摩托车实行过渡期管理，过渡期限为三年，自本条例施行之日起算，过渡期满不得上道路行驶。
适用语境与禁止行为
-/
def check_dd769864939c_20 : Rule :=
  ⟨"本条例施行前购买的不符合国家安全技术标准的电动自行车和未经国家机动车产品主管部门许可生产或者不符合国家安全技术标准的电动普通摩托车、电动轻便摩托车实行过渡期管理，过渡期限为三年，自本条例施行之日起算", "过渡期满", "", "上道路行驶", .ban⟩
theorem rule_dd769864939c_20 (e : Evidence) :
    review check_dd769864939c_20 e = outcome check_dd769864939c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd769864939c_20.context = .yes ∧ e.party check_dd769864939c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd769864939c_20.action = .yes ∧ qualification check_dd769864939c_20 e = .yes :=
  review_iff check_dd769864939c_20 e
example : tests check_dd769864939c_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第十九条（节选）　在饮用水水源准保护区内改建建设项目，不得增加排污量。
适用语境与禁止行为
-/
def check_0d34ae0a35ec_19 : Rule :=
  ⟨"在饮用水水源准保护区内改建建设项目", "在饮用水水源准保护区内改建建设项目", "", "增加排污量", .ban⟩
theorem rule_0d34ae0a35ec_19 (e : Evidence) :
    review check_0d34ae0a35ec_19 e = outcome check_0d34ae0a35ec_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34ae0a35ec_19.context = .yes ∧ e.party check_0d34ae0a35ec_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34ae0a35ec_19.action = .yes ∧ qualification check_0d34ae0a35ec_19 e = .yes :=
  review_iff check_0d34ae0a35ec_19 e
example : tests check_0d34ae0a35ec_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
