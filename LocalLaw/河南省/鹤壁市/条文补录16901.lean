import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第十一条（节选）　公民应当文明出行，遵守以下规定：（一）乘坐公共交通工具先下后上，主动为有需要的人让座，不得辱骂、拉拽、殴打或者以其他方式故意伤害驾驶人，不得抢夺方向盘、变速杆等操纵装置；（二）行人按照交通信号指示行走，不跨越道路隔离设施；
按共同前提逐项核对前两项归属
-/
def check_7ba15b4c85b7_11 : Rule :=
  ⟨"公民应当文明出行，遵守以下规定", .member, "乘坐公共交通工具先下后上，主动为有需要的人让座，不得辱骂、拉拽、殴打或者以其他方式故意伤害驾驶人，不得抢夺方向盘、变速杆等操纵装置", "行人按照交通信号指示行走，不跨越道路隔离设施"⟩
theorem rule_7ba15b4c85b7_11 (e : Evidence) (i : Position) :
    review check_7ba15b4c85b7_11 e i = .listed ↔
    e.applies check_7ba15b4c85b7_11 i (words check_7ba15b4c85b7_11 i) = .yes ∧
    e.fact check_7ba15b4c85b7_11 i (words check_7ba15b4c85b7_11 i) = .yes :=
  positive_iff check_7ba15b4c85b7_11 e i
example : tests check_7ba15b4c85b7_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
