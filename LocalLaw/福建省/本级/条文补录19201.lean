import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第三条（节选）　妇女享有同男子平等的权利，
明文权利的行使记录
-/
def check_6b6067f62677_3 : Rule :=
  ⟨"妇女", "本分句依上下文确定的适用主体", "", "同男子平等", .right⟩
theorem rule_6b6067f62677_3 (e : Evidence) :
    review check_6b6067f62677_3 e = outcome check_6b6067f62677_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b6067f62677_3.context = .yes ∧ e.party check_6b6067f62677_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b6067f62677_3.action = .yes ∧ qualification check_6b6067f62677_3 e = .yes :=
  review_iff check_6b6067f62677_3 e
example : tests check_6b6067f62677_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第四条（节选）　海上遇险人员依法享有获得生命救助的权利，
明文权利的行使记录
-/
def check_f310a655a25c_4 : Rule :=
  ⟨"本条适用范围与共同条件", "海上遇险人员", "", "获得生命救助", .right⟩
theorem rule_f310a655a25c_4 (e : Evidence) :
    review check_f310a655a25c_4 e = outcome check_f310a655a25c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f310a655a25c_4.context = .yes ∧ e.party check_f310a655a25c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f310a655a25c_4.action = .yes ∧ qualification check_f310a655a25c_4 e = .yes :=
  review_iff check_f310a655a25c_4 e
example : tests check_f310a655a25c_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第十五条（节选）　探矿权人在登记的勘查区域内，享有勘查有关矿产资源并依法取得采矿权的权利。
明文权利的行使记录
-/
def check_db10386e0afb_15 : Rule :=
  ⟨"探矿权人在登记的勘查区域内，", "本分句依上下文确定的适用主体", "", "勘查有关矿产资源并依法取得采矿权", .right⟩
theorem rule_db10386e0afb_15 (e : Evidence) :
    review check_db10386e0afb_15 e = outcome check_db10386e0afb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_db10386e0afb_15.context = .yes ∧ e.party check_db10386e0afb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db10386e0afb_15.action = .yes ∧ qualification check_db10386e0afb_15 e = .yes :=
  review_iff check_db10386e0afb_15 e
example : tests check_db10386e0afb_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
