import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第四十一条（节选）　本条例所称城市道路包括：（一）道路：车行道、人行道、路肩、边坡、边沟、公共广场、公共停车场以及已经征用的城市道路建设用地；（二）道路附属设施：道路照明、路名牌、人行道护栏、车行道隔离栏、安全岛等，不包括：交通指示灯、交通岗亭、交通标线、交通指示牌；
按共同前提逐项核对前两项归属
-/
def check_a8236ae3b22d_41 : Rule :=
  ⟨"本条例所称城市道路包括", .member, "道路：车行道、人行道、路肩、边坡、边沟、公共广场、公共停车场以及已经征用的城市道路建设用地", "道路附属设施：道路照明、路名牌、人行道护栏、车行道隔离栏、安全岛等，不包括：交通指示灯、交通岗亭、交通标线、交通指示牌"⟩
theorem rule_a8236ae3b22d_41 (e : Evidence) (i : Position) :
    review check_a8236ae3b22d_41 e i = .listed ↔
    e.applies check_a8236ae3b22d_41 i (words check_a8236ae3b22d_41 i) = .yes ∧
    e.fact check_a8236ae3b22d_41 i (words check_a8236ae3b22d_41 i) = .yes :=
  positive_iff check_a8236ae3b22d_41 e i
example : tests check_a8236ae3b22d_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
