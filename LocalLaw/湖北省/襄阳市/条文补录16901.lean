import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第十条（节选）　文化主管部门应当会同有关部门，根据非物质文化遗产代表性项目的属性、特点以及存续状况，实行分类保护：（一）对丧失传承人、客观存续条件已经消失或者基本消失的代表性项目，应当列入记忆性项目保护名录，收集、制作文字、图片、音像等相关资料和实物，建立档案库、数据库，实行记忆性保护；（二）对濒临消失、活态传承困难的代表性项目，应当列入濒危项目保护名录，优先安排保护经费，提供和改善传承条件，记录并保存传承人技艺和项目技艺流程，实行抢救性保护；
按共同前提逐项核对前两项归属
-/
def check_0211900403ca_10 : Rule :=
  ⟨"文化主管部门应当会同有关部门，根据非物质文化遗产代表性项目的属性、特点以及存续状况，实行分类保护", .member, "对丧失传承人、客观存续条件已经消失或者基本消失的代表性项目，应当列入记忆性项目保护名录，收集、制作文字、图片、音像等相关资料和实物，建立档案库、数据库，实行记忆性保护", "对濒临消失、活态传承困难的代表性项目，应当列入濒危项目保护名录，优先安排保护经费，提供和改善传承条件，记录并保存传承人技艺和项目技艺流程，实行抢救性保护"⟩
theorem rule_0211900403ca_10 (e : Evidence) (i : Position) :
    review check_0211900403ca_10 e i = .listed ↔
    e.applies check_0211900403ca_10 i (words check_0211900403ca_10 i) = .yes ∧
    e.fact check_0211900403ca_10 i (words check_0211900403ca_10 i) = .yes :=
  positive_iff check_0211900403ca_10 e i
example : tests check_0211900403ca_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
