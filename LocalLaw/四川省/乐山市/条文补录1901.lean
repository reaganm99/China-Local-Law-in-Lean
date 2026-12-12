import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第十条（节选）　鼓励采取合法、适当的方式实施见义勇为行为，弘扬见义勇为精神，尊重和保护见义勇为人员。
政策表述与事项
-/
def check_c7e8ba34d264_10 : Rule := ⟨"", [.encourage], .none, "采取合法、适当的方式实施见义勇为行为，弘扬见义勇为精神，尊重和保护见义勇为人员"⟩
theorem rule_c7e8ba34d264_10 (e : Evidence) (cs : List Claim) :
    review check_c7e8ba34d264_10 e cs = .matchesText ↔ applies check_c7e8ba34d264_10 e cs :=
  matches_iff check_c7e8ba34d264_10 e cs
example : tests check_c7e8ba34d264_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第十一条（节选）　鼓励水产养殖者通过配套藕塘、农田、园地、林地，或者与种植经营者签订协议等方式，在不造成环境污染的前提下对养殖尾水等养殖废弃物进行消纳利用。
政策表述与事项
-/
def check_5e7772b01814_11 : Rule := ⟨"", [.encourage], .none, "水产养殖者通过配套藕塘、农田、园地、林地，或者与种植经营者签订协议等方式，在不造成环境污染的前提下对养殖尾水等养殖废弃物进行消纳利用"⟩
theorem rule_5e7772b01814_11 (e : Evidence) (cs : List Claim) :
    review check_5e7772b01814_11 e cs = .matchesText ↔ applies check_5e7772b01814_11 e cs :=
  matches_iff check_5e7772b01814_11 e cs
example : tests check_5e7772b01814_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
