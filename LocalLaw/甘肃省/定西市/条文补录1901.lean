import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第二十五条（节选）　鼓励高等院校、科研院所、其他单位和个人开展红色资源学术研究，创作相关文学、影视、音乐、美术及其他艺术作品，开发红色创意产品，促进红色文化传播。
政策表述与事项
-/
def check_36b7e20ad8e0_25 : Rule := ⟨"", [.encourage], .none, "高等院校、科研院所、其他单位和个人开展红色资源学术研究，创作相关文学、影视、音乐、美术及其他艺术作品，开发红色创意产品，促进红色文化传播"⟩
theorem rule_36b7e20ad8e0_25 (e : Evidence) (cs : List Claim) :
    review check_36b7e20ad8e0_25 e cs = .matchesText ↔ applies check_36b7e20ad8e0_25 e cs :=
  matches_iff check_36b7e20ad8e0_25 e cs
example : tests check_36b7e20ad8e0_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第二十六条（节选）　鼓励档案馆、博物馆、纪念馆、陈列馆、图书馆以及其他单位和个人将所有或者保管的红色资源，向社会开放或者公布。
政策表述与事项
-/
def check_36b7e20ad8e0_26 : Rule := ⟨"", [.encourage], .none, "档案馆、博物馆、纪念馆、陈列馆、图书馆以及其他单位和个人将所有或者保管的红色资源，向社会开放或者公布"⟩
theorem rule_36b7e20ad8e0_26 (e : Evidence) (cs : List Claim) :
    review check_36b7e20ad8e0_26 e cs = .matchesText ↔ applies check_36b7e20ad8e0_26 e cs :=
  matches_iff check_36b7e20ad8e0_26 e cs
example : tests check_36b7e20ad8e0_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
