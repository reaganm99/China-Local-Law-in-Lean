import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第十三条（节选）　对列入非物质文化遗产代表性项目名录的项目实行分级保护：（一）对国家级非物质文化遗产代表性项目实行重点保护，国家级非物质文化遗产代表性项目所在镇人民政府（街道办事处）应当根据国务院文化主管部门组织制定的保护规划编制专项计划，设立专题展示、传习场所或者非物质文化遗产馆，为国家级代表性传承人设立工作室；（二）对省级非物质文化遗产代表性项目，支持设立展示场所或者非物质文化遗产馆，可以为省级代表性传承人设立工作室；
按共同前提逐项核对前两项归属
-/
def check_3dc571c50201_13 : Rule :=
  ⟨"对列入非物质文化遗产代表性项目名录的项目实行分级保护", .member, "对国家级非物质文化遗产代表性项目实行重点保护，国家级非物质文化遗产代表性项目所在镇人民政府（街道办事处）应当根据国务院文化主管部门组织制定的保护规划编制专项计划，设立专题展示、传习场所或者非物质文化遗产馆，为国家级代表性传承人设立工作室", "对省级非物质文化遗产代表性项目，支持设立展示场所或者非物质文化遗产馆，可以为省级代表性传承人设立工作室"⟩
theorem rule_3dc571c50201_13 (e : Evidence) (i : Position) :
    review check_3dc571c50201_13 e i = .listed ↔
    e.applies check_3dc571c50201_13 i (words check_3dc571c50201_13 i) = .yes ∧
    e.fact check_3dc571c50201_13 i (words check_3dc571c50201_13 i) = .yes :=
  positive_iff check_3dc571c50201_13 e i
example : tests check_3dc571c50201_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
