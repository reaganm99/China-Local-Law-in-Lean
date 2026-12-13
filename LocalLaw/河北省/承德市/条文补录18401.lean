import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第二十条（节选）　向市人民代表大会提出的法规案，市人民代表大会闭会期间，向市人民代表大会提出法规案时，可以先向常务委员会提出，
首项明确行为的选择办理
-/
def check_76f97ed2bf2d_20 : Rule :=
  ⟨"向市人民代表大会提出的法规案，市人民代表大会闭会期间，向市人民代表大会提出法规案时，", "本分句依上下文确定的适用主体", "", "先向常务委员会提出", .choice⟩
theorem rule_76f97ed2bf2d_20 (e : Evidence) :
    review check_76f97ed2bf2d_20 e = outcome check_76f97ed2bf2d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_76f97ed2bf2d_20.context = .yes ∧ e.party check_76f97ed2bf2d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76f97ed2bf2d_20.action = .yes ∧ qualification check_76f97ed2bf2d_20 e = .yes :=
  review_iff check_76f97ed2bf2d_20 e
example : tests check_76f97ed2bf2d_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第二十九条（节选）　村民委员会、居民委员会应当落实网格治理措施，
首项明确行为的履行义务
-/
def check_c6a337a87b6d_29 : Rule :=
  ⟨"本条适用范围与共同条件", "村民委员会、居民委员会", "", "落实网格治理措施", .duty⟩
theorem rule_c6a337a87b6d_29 (e : Evidence) :
    review check_c6a337a87b6d_29 e = outcome check_c6a337a87b6d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6a337a87b6d_29.context = .yes ∧ e.party check_c6a337a87b6d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6a337a87b6d_29.action = .yes ∧ qualification check_c6a337a87b6d_29 e = .yes :=
  review_iff check_c6a337a87b6d_29 e
example : tests check_c6a337a87b6d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第十二条（节选）　公民应当文明使用网络，
首项明确行为的履行义务
-/
def check_f63ef00251ed_12 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "文明使用网络", .duty⟩
theorem rule_f63ef00251ed_12 (e : Evidence) :
    review check_f63ef00251ed_12 e = outcome check_f63ef00251ed_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f63ef00251ed_12.context = .yes ∧ e.party check_f63ef00251ed_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f63ef00251ed_12.action = .yes ∧ qualification check_f63ef00251ed_12 e = .yes :=
  review_iff check_f63ef00251ed_12 e
example : tests check_f63ef00251ed_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第十三条（节选）　村民应当遵守村规民约，
首项明确行为的履行义务
-/
def check_f63ef00251ed_13 : Rule :=
  ⟨"本条适用范围与共同条件", "村民", "", "遵守村规民约", .duty⟩
theorem rule_f63ef00251ed_13 (e : Evidence) :
    review check_f63ef00251ed_13 e = outcome check_f63ef00251ed_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f63ef00251ed_13.context = .yes ∧ e.party check_f63ef00251ed_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f63ef00251ed_13.action = .yes ∧ qualification check_f63ef00251ed_13 e = .yes :=
  review_iff check_f63ef00251ed_13 e
example : tests check_f63ef00251ed_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第二十六条（节选）　卫生健康主管部门、医疗卫生机构应当加强医护人员职业道德建设，
首项明确行为的履行义务
-/
def check_f63ef00251ed_26 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康主管部门、医疗卫生机构", "", "加强医护人员职业道德建设", .duty⟩
theorem rule_f63ef00251ed_26 (e : Evidence) :
    review check_f63ef00251ed_26 e = outcome check_f63ef00251ed_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f63ef00251ed_26.context = .yes ∧ e.party check_f63ef00251ed_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f63ef00251ed_26.action = .yes ∧ qualification check_f63ef00251ed_26 e = .yes :=
  review_iff check_f63ef00251ed_26 e
example : tests check_f63ef00251ed_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第十九条（节选）　公布个人信息，应当经其本人同意并约定用途，
首项明确行为的履行义务
-/
def check_c9bfc578c8ab_19 : Rule :=
  ⟨"公布个人信息，", "本分句依上下文确定的适用主体", "", "经其本人同意并约定用途", .duty⟩
theorem rule_c9bfc578c8ab_19 (e : Evidence) :
    review check_c9bfc578c8ab_19 e = outcome check_c9bfc578c8ab_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9bfc578c8ab_19.context = .yes ∧ e.party check_c9bfc578c8ab_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9bfc578c8ab_19.action = .yes ∧ qualification check_c9bfc578c8ab_19 e = .yes :=
  review_iff check_c9bfc578c8ab_19 e
example : tests check_c9bfc578c8ab_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
