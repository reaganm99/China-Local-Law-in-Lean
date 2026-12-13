import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第十二条（节选）　自然资源和规划部门编制控制性详细规划应当征求教育行政部门意见，根据中小学校、幼儿园布局专项规划预留建设用地，核定用地位置和界线。
适用语境与履行义务
-/
def check_1854fdbb75aa_12 : Rule :=
  ⟨"自然资源和规划部门编制控制性详细规划", "自然资源和规划部门编制控制性详细规划", "", "征求教育行政部门意见，根据中小学校、幼儿园布局专项规划预留建设用地，核定用地位置和界线", .duty⟩
theorem rule_1854fdbb75aa_12 (e : Evidence) :
    review check_1854fdbb75aa_12 e = outcome check_1854fdbb75aa_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1854fdbb75aa_12.context = .yes ∧ e.party check_1854fdbb75aa_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1854fdbb75aa_12.action = .yes ∧ qualification check_1854fdbb75aa_12 e = .yes :=
  review_iff check_1854fdbb75aa_12 e
example : tests check_1854fdbb75aa_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第四条（节选）　城镇居民二次供水应当遵循统筹规划、统一管理、安全卫生、节能环保的原则。
适用语境与履行义务
-/
def check_2d399d8d95c9_4 : Rule :=
  ⟨"城镇居民二次供水", "城镇居民二次供水", "", "遵循统筹规划、统一管理、安全卫生、节能环保的原则", .duty⟩
theorem rule_2d399d8d95c9_4 (e : Evidence) :
    review check_2d399d8d95c9_4 e = outcome check_2d399d8d95c9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d399d8d95c9_4.context = .yes ∧ e.party check_2d399d8d95c9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d399d8d95c9_4.action = .yes ∧ qualification check_2d399d8d95c9_4 e = .yes :=
  review_iff check_2d399d8d95c9_4 e
example : tests check_2d399d8d95c9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第十条（节选）　城镇居民二次供水设施的设计、施工应当由具有相应资质证书的单位承担，并严格执行国家、行业以及地方有关技术标准、规范和规程。
适用语境与履行义务
-/
def check_2d399d8d95c9_10 : Rule :=
  ⟨"城镇居民二次供水设施的设计、施工", "城镇居民二次供水设施的设计、施工", "", "由具有相应资质证书的单位承担，并严格执行国家、行业以及地方有关技术标准、规范和规程", .duty⟩
theorem rule_2d399d8d95c9_10 (e : Evidence) :
    review check_2d399d8d95c9_10 e = outcome check_2d399d8d95c9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d399d8d95c9_10.context = .yes ∧ e.party check_2d399d8d95c9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d399d8d95c9_10.action = .yes ∧ qualification check_2d399d8d95c9_10 e = .yes :=
  review_iff check_2d399d8d95c9_10 e
example : tests check_2d399d8d95c9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第十一条（节选）　城镇居民二次供水设施应当设置防倒流污染措施及其他安全措施。
适用语境与履行义务
-/
def check_2d399d8d95c9_11 : Rule :=
  ⟨"城镇居民二次供水设施", "城镇居民二次供水设施", "", "设置防倒流污染措施及其他安全措施", .duty⟩
theorem rule_2d399d8d95c9_11 (e : Evidence) :
    review check_2d399d8d95c9_11 e = outcome check_2d399d8d95c9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d399d8d95c9_11.context = .yes ∧ e.party check_2d399d8d95c9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d399d8d95c9_11.action = .yes ∧ qualification check_2d399d8d95c9_11 e = .yes :=
  review_iff check_2d399d8d95c9_11 e
example : tests check_2d399d8d95c9_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第十四条（节选）　组织竣工验收时，应当通知城镇公共供水企业参加。
适用语境与履行义务
-/
def check_2d399d8d95c9_14 : Rule :=
  ⟨"组织竣工验收时", "组织竣工验收时", "", "通知城镇公共供水企业参加", .duty⟩
theorem rule_2d399d8d95c9_14 (e : Evidence) :
    review check_2d399d8d95c9_14 e = outcome check_2d399d8d95c9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d399d8d95c9_14.context = .yes ∧ e.party check_2d399d8d95c9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d399d8d95c9_14.action = .yes ∧ qualification check_2d399d8d95c9_14 e = .yes :=
  review_iff check_2d399d8d95c9_14 e
example : tests check_2d399d8d95c9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第二十二条（节选）　城镇居民二次供水水质应当符合国家生活饮用水卫生标准。
适用语境与履行义务
-/
def check_2d399d8d95c9_22 : Rule :=
  ⟨"城镇居民二次供水水质", "城镇居民二次供水水质", "", "符合国家生活饮用水卫生标准", .duty⟩
theorem rule_2d399d8d95c9_22 (e : Evidence) :
    review check_2d399d8d95c9_22 e = outcome check_2d399d8d95c9_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d399d8d95c9_22.context = .yes ∧ e.party check_2d399d8d95c9_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d399d8d95c9_22.action = .yes ∧ qualification check_2d399d8d95c9_22 e = .yes :=
  review_iff check_2d399d8d95c9_22 e
example : tests check_2d399d8d95c9_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第二十四条（节选）　城镇居民二次供水设施受法律保护，任何单位和个人不得擅自停用、改动、拆除、损坏或者侵占。
适用语境与禁止行为
-/
def check_2d399d8d95c9_24 : Rule :=
  ⟨"城镇居民二次供水设施受法律保护", "任何单位和个人", "", "擅自停用、改动、拆除、损坏或者侵占", .ban⟩
theorem rule_2d399d8d95c9_24 (e : Evidence) :
    review check_2d399d8d95c9_24 e = outcome check_2d399d8d95c9_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d399d8d95c9_24.context = .yes ∧ e.party check_2d399d8d95c9_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d399d8d95c9_24.action = .yes ∧ qualification check_2d399d8d95c9_24 e = .yes :=
  review_iff check_2d399d8d95c9_24 e
example : tests check_2d399d8d95c9_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
