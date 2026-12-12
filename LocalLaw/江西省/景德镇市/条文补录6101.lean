import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第九条（节选）　御窑厂遗址保护范围和建设控制地带内的保护对象包括：（一）窑炉、作坊遗迹及其他反映当时瓷器生产活动的不可移动文物；（二）瓷器、制瓷工具、窑具及其残片等埋藏或者馆藏的可移动文物；
列举前两项归类核对
-/
def check_8e12f0863989_9 : Rule :=
  ⟨"御窑厂遗址保护范围和建设控制地带内的保护对象包括", .member, "窑炉、作坊遗迹及其他反映当时瓷器生产活动的不可移动文物", "瓷器、制瓷工具、窑具及其残片等埋藏或者馆藏的可移动文物"⟩
theorem rule_8e12f0863989_9 (e : Evidence) (i : Position) :
    review check_8e12f0863989_9 e i = .listed ↔
    e.applies check_8e12f0863989_9 i (words check_8e12f0863989_9 i) = .yes ∧
    e.fact check_8e12f0863989_9 i (words check_8e12f0863989_9 i) = .yes :=
  positive_iff check_8e12f0863989_9 e i
example : tests check_8e12f0863989_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
