import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第二十三条（节选）　机动车、非机动车应当在规定区域定点规范停放。
适用语境与履行义务
-/
def check_c5a06f06bd49_23 : Rule :=
  ⟨"机动车、非机动车", "机动车、非机动车", "", "在规定区域定点规范停放", .duty⟩
theorem rule_c5a06f06bd49_23 (e : Evidence) :
    review check_c5a06f06bd49_23 e = outcome check_c5a06f06bd49_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5a06f06bd49_23.context = .yes ∧ e.party check_c5a06f06bd49_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5a06f06bd49_23.action = .yes ∧ qualification check_c5a06f06bd49_23 e = .yes :=
  review_iff check_c5a06f06bd49_23 e
example : tests check_c5a06f06bd49_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第十八条（节选）　新建住宅小区应当规划、设置电动车集中充电点。
适用语境与履行义务
-/
def check_8467c397cbfe_18 : Rule :=
  ⟨"新建住宅小区", "新建住宅小区", "", "规划、设置电动车集中充电点", .duty⟩
theorem rule_8467c397cbfe_18 (e : Evidence) :
    review check_8467c397cbfe_18 e = outcome check_8467c397cbfe_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8467c397cbfe_18.context = .yes ∧ e.party check_8467c397cbfe_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8467c397cbfe_18.action = .yes ∧ qualification check_8467c397cbfe_18 e = .yes :=
  review_iff check_8467c397cbfe_18 e
example : tests check_8467c397cbfe_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第二十九条（节选）　公民有权对不文明行为进行劝阻，并向有关行政主管部门投诉、举报。
适用语境与行使权利
-/
def check_8467c397cbfe_29 : Rule :=
  ⟨"公民", "公民", "", "对不文明行为进行劝阻，并向有关行政主管部门投诉、举报", .right⟩
theorem rule_8467c397cbfe_29 (e : Evidence) :
    review check_8467c397cbfe_29 e = outcome check_8467c397cbfe_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_8467c397cbfe_29.context = .yes ∧ e.party check_8467c397cbfe_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8467c397cbfe_29.action = .yes ∧ qualification check_8467c397cbfe_29 e = .yes :=
  review_iff check_8467c397cbfe_29 e
example : tests check_8467c397cbfe_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第三十条（节选）　有关部门根据文明行为促进工作需要，可以对违反本条例规定的不文明行为以适当形式予以曝光。
适用语境与选择办理
-/
def check_8467c397cbfe_30 : Rule :=
  ⟨"有关部门根据文明行为促进工作需要", "有关部门根据文明行为促进工作需要", "", "对违反本条例规定的不文明行为以适当形式予以曝光", .choice⟩
theorem rule_8467c397cbfe_30 (e : Evidence) :
    review check_8467c397cbfe_30 e = outcome check_8467c397cbfe_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8467c397cbfe_30.context = .yes ∧ e.party check_8467c397cbfe_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8467c397cbfe_30.action = .yes ∧ qualification check_8467c397cbfe_30 e = .yes :=
  review_iff check_8467c397cbfe_30 e
example : tests check_8467c397cbfe_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
