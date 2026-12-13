import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第十五条（节选）　鼓励、引导单位和个人依托规划许可范围内的苗寨、土家吊脚楼，以及苗绣、土家织锦等文化遗产，在不破坏地质遗迹、生态环境和文化遗产原真性的前提下，开展宣传展示、文创开发等活动。
政策表述与事项
-/
def check_da424802ed23_15 : Rule := ⟨"", [.encourage, .guide], .none, "单位和个人依托规划许可范围内的苗寨、土家吊脚楼，以及苗绣、土家织锦等文化遗产，在不破坏地质遗迹、生态环境和文化遗产原真性的前提下，开展宣传展示、文创开发等活动"⟩
theorem rule_da424802ed23_15 (e : Evidence) (cs : List Claim) :
    review check_da424802ed23_15 e cs = .matchesText ↔ applies check_da424802ed23_15 e cs :=
  matches_iff check_da424802ed23_15 e cs
example : tests check_da424802ed23_15 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
