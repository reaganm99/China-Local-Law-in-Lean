import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第二十四条（节选）　鼓励采取清淤疏浚、植被种植与恢复、生态廊道建设等相关措施对受损岸线进行修复。
政策表述与事项
-/
def check_bb2e60a752e5_24 : Rule := ⟨"", [.encourage], .none, "采取清淤疏浚、植被种植与恢复、生态廊道建设等相关措施对受损岸线进行修复"⟩
theorem rule_bb2e60a752e5_24 (e : Evidence) (cs : List Claim) :
    review check_bb2e60a752e5_24 e cs = .matchesText ↔ applies check_bb2e60a752e5_24 e cs :=
  matches_iff check_bb2e60a752e5_24 e cs
example : tests check_bb2e60a752e5_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
