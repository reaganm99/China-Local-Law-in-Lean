import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第十二条（节选）　大沙河保护综合规划包括下列主要内容：（一）保护管理区、规划控制区的具体范围；（二）防洪排涝、水资源调配与利用、岸线保护与利用；
列举前两项归类核对
-/
def check_dbc64dfbe1ad_12 : Rule :=
  ⟨"大沙河保护综合规划包括下列主要内容", .member, "保护管理区、规划控制区的具体范围", "防洪排涝、水资源调配与利用、岸线保护与利用"⟩
theorem rule_dbc64dfbe1ad_12 (e : Evidence) (i : Position) :
    review check_dbc64dfbe1ad_12 e i = .listed ↔
    e.applies check_dbc64dfbe1ad_12 i (words check_dbc64dfbe1ad_12 i) = .yes ∧
    e.fact check_dbc64dfbe1ad_12 i (words check_dbc64dfbe1ad_12 i) = .yes :=
  positive_iff check_dbc64dfbe1ad_12 e i
example : tests check_dbc64dfbe1ad_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第三条（节选）　太极拳保护的对象包括：（一）太极拳的拳理、拳法、功法、套路；（二）太极拳的拳谱、图谱、传承谱系；
列举前两项归类核对
-/
def check_39c6edf11b33_3 : Rule :=
  ⟨"太极拳保护的对象包括", .member, "太极拳的拳理、拳法、功法、套路", "太极拳的拳谱、图谱、传承谱系"⟩
theorem rule_39c6edf11b33_3 (e : Evidence) (i : Position) :
    review check_39c6edf11b33_3 e i = .listed ↔
    e.applies check_39c6edf11b33_3 i (words check_39c6edf11b33_3 i) = .yes ∧
    e.fact check_39c6edf11b33_3 i (words check_39c6edf11b33_3 i) = .yes :=
  positive_iff check_39c6edf11b33_3 e i
example : tests check_39c6edf11b33_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
