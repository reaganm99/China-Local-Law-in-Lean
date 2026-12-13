import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第六条（节选）　市、县级有关主管部门依据职责分工，共同做好物业监督管理工作：（一）民政部门负责指导无物业管理的小区依托居（村）民委员会实行自治管理；（二）城市管理综合行政执法部门负责查处物业管理区域内违规饲养家畜家禽，占用和毁坏绿地，擅自伐移树木，临街建筑物私自张贴广告等违法违规行为;依法对擅自改变建筑物、构筑物以及其他设施的用途、形式、色彩或者材质，擅自改变房屋外立面，私搭乱建等违法违规行为实施行政处罚；
按共同前提逐项核对前两项归属
-/
def check_499e39475d2a_6 : Rule :=
  ⟨"市、县级有关主管部门依据职责分工，共同做好物业监督管理工作", .member, "民政部门负责指导无物业管理的小区依托居（村）民委员会实行自治管理", "城市管理综合行政执法部门负责查处物业管理区域内违规饲养家畜家禽，占用和毁坏绿地，擅自伐移树木，临街建筑物私自张贴广告等违法违规行为;依法对擅自改变建筑物、构筑物以及其他设施的用途、形式、色彩或者材质，擅自改变房屋外立面，私搭乱建等违法违规行为实施行政处罚"⟩
theorem rule_499e39475d2a_6 (e : Evidence) (i : Position) :
    review check_499e39475d2a_6 e i = .listed ↔
    e.applies check_499e39475d2a_6 i (words check_499e39475d2a_6 i) = .yes ∧
    e.fact check_499e39475d2a_6 i (words check_499e39475d2a_6 i) = .yes :=
  positive_iff check_499e39475d2a_6 e i
example : tests check_499e39475d2a_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
