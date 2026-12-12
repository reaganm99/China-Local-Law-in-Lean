import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第八条（节选）　鼓励和支持那曲冬虫夏草产业相关企业和个人按照资源保护的需求，推进技术、产品、管理模式、生态保护措施等创新。
政策表述与事项
-/
def check_5972f075a288_8 : Rule := ⟨"", [.encourage, .support], .none, "那曲冬虫夏草产业相关企业和个人按照资源保护的需求，推进技术、产品、管理模式、生态保护措施等创新"⟩
theorem rule_5972f075a288_8 (e : Evidence) (cs : List Claim) :
    review check_5972f075a288_8 e cs = .matchesText ↔ applies check_5972f075a288_8 e cs :=
  matches_iff check_5972f075a288_8 e cs
example : tests check_5972f075a288_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
