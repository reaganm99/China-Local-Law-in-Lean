import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
原文节选
第十四条（节选）　鼓励依法从轻或者减轻行政处罚的当事人，自愿参加社会服务。
政策表述与事项
-/
def check_f006f1565eb7_14 : Rule := ⟨"", [.encourage], .none, "依法从轻或者减轻行政处罚的当事人，自愿参加社会服务"⟩
theorem rule_f006f1565eb7_14 (e : Evidence) (cs : List Claim) :
    review check_f006f1565eb7_14 e cs = .matchesText ↔ applies check_f006f1565eb7_14 e cs :=
  matches_iff check_f006f1565eb7_14 e cs
example : tests check_f006f1565eb7_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第二十二条（节选）　鼓励和支持社会力量参与煤矸石污染环境防治工作，并按照国家有关规定给予政策扶持。
政策表述与事项
-/
def check_4ebd1e790f6a_22 : Rule := ⟨"", [.encourage, .support], .none, "社会力量参与煤矸石污染环境防治工作，并按照国家有关规定给予政策扶持"⟩
theorem rule_4ebd1e790f6a_22 (e : Evidence) (cs : List Claim) :
    review check_4ebd1e790f6a_22 e cs = .matchesText ↔ applies check_4ebd1e790f6a_22 e cs :=
  matches_iff check_4ebd1e790f6a_22 e cs
example : tests check_4ebd1e790f6a_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
