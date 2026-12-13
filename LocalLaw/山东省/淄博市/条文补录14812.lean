import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第十条（节选）　从事城乡建设档案工作的人员应当具备相应的专业知识。
适用语境与履行义务
-/
def check_acc2d22a4989_10 : Rule :=
  ⟨"从事城乡建设档案工作的人员", "从事城乡建设档案工作的人员", "", "具备相应的专业知识", .duty⟩
theorem rule_acc2d22a4989_10 (e : Evidence) :
    review check_acc2d22a4989_10 e = outcome check_acc2d22a4989_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_acc2d22a4989_10.context = .yes ∧ e.party check_acc2d22a4989_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acc2d22a4989_10.action = .yes ∧ qualification check_acc2d22a4989_10 e = .yes :=
  review_iff check_acc2d22a4989_10 e
example : tests check_acc2d22a4989_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第八条（节选）　市、区县人民政府应当对捐赠文物、发现文物及时上报上交、与文物违法犯罪行为作斗争、追缴文物等作出突出贡献的单位和个人给予表扬或者奖励。
适用语境与履行义务
-/
def check_da961abc1585_8 : Rule :=
  ⟨"市、区县人民政府", "市、区县人民政府", "", "对捐赠文物、发现文物及时上报上交、与文物违法犯罪行为作斗争、追缴文物等作出突出贡献的单位和个人给予表扬或者奖励", .duty⟩
theorem rule_da961abc1585_8 (e : Evidence) :
    review check_da961abc1585_8 e = outcome check_da961abc1585_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_da961abc1585_8.context = .yes ∧ e.party check_da961abc1585_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da961abc1585_8.action = .yes ∧ qualification check_da961abc1585_8 e = .yes :=
  review_iff check_da961abc1585_8 e
example : tests check_da961abc1585_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第七条（节选）　新闻媒体应当加强对燃气安全和节约用气的公益性宣传。
适用语境与履行义务
-/
def check_01e3bef050d1_7 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "加强对燃气安全和节约用气的公益性宣传", .duty⟩
theorem rule_01e3bef050d1_7 (e : Evidence) :
    review check_01e3bef050d1_7 e = outcome check_01e3bef050d1_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_01e3bef050d1_7.context = .yes ∧ e.party check_01e3bef050d1_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01e3bef050d1_7.action = .yes ∧ qualification check_01e3bef050d1_7 e = .yes :=
  review_iff check_01e3bef050d1_7 e
example : tests check_01e3bef050d1_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
