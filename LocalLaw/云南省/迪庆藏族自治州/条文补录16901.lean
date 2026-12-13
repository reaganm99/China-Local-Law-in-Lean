import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第十二条（节选）　自治州、县（市）人民政府及其文化主管部门对非物质文化遗产实行分类保护：（一）对没有传承人、客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，通过开展调查、建立档案、记录保存等方式，实行记忆性保护；（二）对濒临消失、活态传承困难的非物质文化遗产代表性项目及代表性传承人，优先安排保护经费，通过真实、完整记录代表性传承人掌握的技艺流程，征集和保存相关资料、实物，保护相关场所等方式，实行抢救性保护；
按共同前提逐项核对前两项归属
-/
def check_5ec0b2def8e8_12 : Rule :=
  ⟨"自治州、县（市）人民政府及其文化主管部门对非物质文化遗产实行分类保护", .member, "对没有传承人、客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，通过开展调查、建立档案、记录保存等方式，实行记忆性保护", "对濒临消失、活态传承困难的非物质文化遗产代表性项目及代表性传承人，优先安排保护经费，通过真实、完整记录代表性传承人掌握的技艺流程，征集和保存相关资料、实物，保护相关场所等方式，实行抢救性保护"⟩
theorem rule_5ec0b2def8e8_12 (e : Evidence) (i : Position) :
    review check_5ec0b2def8e8_12 e i = .listed ↔
    e.applies check_5ec0b2def8e8_12 i (words check_5ec0b2def8e8_12 i) = .yes ∧
    e.fact check_5ec0b2def8e8_12 i (words check_5ec0b2def8e8_12 i) = .yes :=
  positive_iff check_5ec0b2def8e8_12 e i
example : tests check_5ec0b2def8e8_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
