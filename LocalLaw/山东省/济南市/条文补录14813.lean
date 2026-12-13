import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文节选
第十一条（节选）　鼓励、倡导酒店、宾馆、婚庆公司等承办婚庆、典礼的单位，对违反本规定的行为进行提示和劝阻。
政策表述与事项
-/
def check_ce7f697be9e7_11 : Rule := ⟨"", [.encourage, .advocate], .none, "酒店、宾馆、婚庆公司等承办婚庆、典礼的单位，对违反本规定的行为进行提示和劝阻"⟩
theorem rule_ce7f697be9e7_11 (e : Evidence) (cs : List Claim) :
    review check_ce7f697be9e7_11 e cs = .matchesText ↔ applies check_ce7f697be9e7_11 e cs :=
  matches_iff check_ce7f697be9e7_11 e cs
example : tests check_ce7f697be9e7_11 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
