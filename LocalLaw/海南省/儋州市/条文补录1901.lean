import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第十一条（节选）　鼓励社会力量通过投资、捐赠、资助、志愿服务、提供技术服务或者提出建议等方式参与东坡文化资源保护利用，建立健全东坡文化资源保护利用多元投入机制。
政策表述与事项
-/
def check_8065ca860bdc_11 : Rule := ⟨"", [.encourage], .none, "社会力量通过投资、捐赠、资助、志愿服务、提供技术服务或者提出建议等方式参与东坡文化资源保护利用，建立健全东坡文化资源保护利用多元投入机制"⟩
theorem rule_8065ca860bdc_11 (e : Evidence) (cs : List Claim) :
    review check_8065ca860bdc_11 e cs = .matchesText ↔ applies check_8065ca860bdc_11 e cs :=
  matches_iff check_8065ca860bdc_11 e cs
example : tests check_8065ca860bdc_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第十六条（节选）　市人民政府支持建立东坡文化数字展示系统、数据库共享平台，将东坡文化遗址遗迹、可移动文物、非物质文化遗产代表性项目等以数字化呈现，推动东坡文化数字资源共享。
政策表述与事项
-/
def check_8065ca860bdc_16 : Rule := ⟨"市人民政府", [.support], .none, "建立东坡文化数字展示系统、数据库共享平台，将东坡文化遗址遗迹、可移动文物、非物质文化遗产代表性项目等以数字化呈现，推动东坡文化数字资源共享"⟩
theorem rule_8065ca860bdc_16 (e : Evidence) (cs : List Claim) :
    review check_8065ca860bdc_16 e cs = .matchesText ↔ applies check_8065ca860bdc_16 e cs :=
  matches_iff check_8065ca860bdc_16 e cs
example : tests check_8065ca860bdc_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第八条（节选）　支持实施更加高效开放的船舶检验制度，推动船舶检验机构简化船舶检验手续，提升船舶检验便利度。
政策表述与事项
-/
def check_ad6a04e1e67a_8 : Rule := ⟨"", [.support], .none, "实施更加高效开放的船舶检验制度，推动船舶检验机构简化船舶检验手续，提升船舶检验便利度"⟩
theorem rule_ad6a04e1e67a_8 (e : Evidence) (cs : List Claim) :
    review check_ad6a04e1e67a_8 e cs = .matchesText ↔ applies check_ad6a04e1e67a_8 e cs :=
  matches_iff check_ad6a04e1e67a_8 e cs
example : tests check_ad6a04e1e67a_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第三十二条（节选）　鼓励和支持市镇人民政府、办事处及有关部门结合实际情况，在海南自由贸易港法治框架内积极探索原创性、差异化的优化营商环境具体措施；
政策表述与事项
-/
def check_ad6a04e1e67a_32 : Rule := ⟨"", [.encourage, .support], .none, "市镇人民政府、办事处及有关部门结合实际情况，在海南自由贸易港法治框架内积极探索原创性、差异化的优化营商环境具体措施"⟩
theorem rule_ad6a04e1e67a_32 (e : Evidence) (cs : List Claim) :
    review check_ad6a04e1e67a_32 e cs = .matchesText ↔ applies check_ad6a04e1e67a_32 e cs :=
  matches_iff check_ad6a04e1e67a_32 e cs
example : tests check_ad6a04e1e67a_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
