import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文节选
第十一条（节选）　鼓励和支持先进材料产业行业协会搭建产业发展交流平台，开展经贸洽谈、投资合作、专业论坛等交流合作活动。
政策表述与事项
-/
def check_ef897582b37c_11 : Rule := ⟨"", [.encourage, .support], .none, "先进材料产业行业协会搭建产业发展交流平台，开展经贸洽谈、投资合作、专业论坛等交流合作活动"⟩
theorem rule_ef897582b37c_11 (e : Evidence) (cs : List Claim) :
    review check_ef897582b37c_11 e cs = .matchesText ↔ applies check_ef897582b37c_11 e cs :=
  matches_iff check_ef897582b37c_11 e cs
example : tests check_ef897582b37c_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文节选
第十条（节选）　鼓励机关、国有企事业单位在加强本单位安全管理的前提下，在非工作日向社会免费开放停车场。
政策表述与事项
-/
def check_a03aa7bff4ff_10 : Rule := ⟨"", [.encourage], .none, "机关、国有企事业单位在加强本单位安全管理的前提下，在非工作日向社会免费开放停车场"⟩
theorem rule_a03aa7bff4ff_10 (e : Evidence) (cs : List Claim) :
    review check_a03aa7bff4ff_10 e cs = .matchesText ↔ applies check_a03aa7bff4ff_10 e cs :=
  matches_iff check_a03aa7bff4ff_10 e cs
example : tests check_a03aa7bff4ff_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
