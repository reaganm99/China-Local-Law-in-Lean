import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第十八条（节选）　鼓励机关、企事业单位在加强安全管理的前提下，向社会开放专用停车场。
政策表述与事项
-/
def check_93cc26c20709_18 : Rule := ⟨"", [.encourage], .none, "机关、企事业单位在加强安全管理的前提下，向社会开放专用停车场"⟩
theorem rule_93cc26c20709_18 (e : Evidence) (cs : List Claim) :
    review check_93cc26c20709_18 e cs = .matchesText ↔ applies check_93cc26c20709_18 e cs :=
  matches_iff check_93cc26c20709_18 e cs
example : tests check_93cc26c20709_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
