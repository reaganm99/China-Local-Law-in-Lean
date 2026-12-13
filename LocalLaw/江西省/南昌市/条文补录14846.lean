import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第五条（节选）　鼓励投资者在本市投资，其合法权益受法律保护。
政策表述与事项
-/
def check_f9422a839238_5 : Rule := ⟨"", [.encourage], .none, "投资者在本市投资，其合法权益受法律保护"⟩
theorem rule_f9422a839238_5 (e : Evidence) (cs : List Claim) :
    review check_f9422a839238_5 e cs = .matchesText ↔ applies check_f9422a839238_5 e cs :=
  matches_iff check_f9422a839238_5 e cs
example : tests check_f9422a839238_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第二十一条（节选）　鼓励和支持公民采取合法、适当的方式实施见义勇为行为。
政策表述与事项
-/
def check_ba6bf778f9ca_21 : Rule := ⟨"", [.encourage, .support], .none, "公民采取合法、适当的方式实施见义勇为行为"⟩
theorem rule_ba6bf778f9ca_21 (e : Evidence) (cs : List Claim) :
    review check_ba6bf778f9ca_21 e cs = .matchesText ↔ applies check_ba6bf778f9ca_21 e cs :=
  matches_iff check_ba6bf778f9ca_21 e cs
example : tests check_ba6bf778f9ca_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
