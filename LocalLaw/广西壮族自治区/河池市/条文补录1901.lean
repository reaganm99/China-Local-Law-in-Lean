import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第二十九条（节选）　鼓励新建、改建、扩建的各类建筑工程项目在保证工程质量和人体健康的前提下，优先使用建筑垃圾综合利用产品。
政策表述与事项
-/
def check_409349986b61_29 : Rule := ⟨"", [.encourage], .none, "新建、改建、扩建的各类建筑工程项目在保证工程质量和人体健康的前提下，优先使用建筑垃圾综合利用产品"⟩
theorem rule_409349986b61_29 (e : Evidence) (cs : List Claim) :
    review check_409349986b61_29 e cs = .matchesText ↔ applies check_409349986b61_29 e cs :=
  matches_iff check_409349986b61_29 e cs
example : tests check_409349986b61_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第十四条（节选）　支持企业技术升级，推广秸秆燃料化利用技术。
政策表述与事项
-/
def check_fff945b99c09_14 : Rule := ⟨"", [.support], .none, "企业技术升级，推广秸秆燃料化利用技术"⟩
theorem rule_fff945b99c09_14 (e : Evidence) (cs : List Claim) :
    review check_fff945b99c09_14 e cs = .matchesText ↔ applies check_fff945b99c09_14 e cs :=
  matches_iff check_fff945b99c09_14 e cs
example : tests check_fff945b99c09_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
