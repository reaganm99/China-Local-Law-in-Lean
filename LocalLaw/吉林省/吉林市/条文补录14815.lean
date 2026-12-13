import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第二十六条（节选）　鼓励化工、冶金、电力等行业企业、个人通过建设展览馆、博物馆等方式，对具有本市特色的工业遗产进行集中保护、展示和利用。
政策表述与事项
-/
def check_a215fae0fbd1_26 : Rule := ⟨"", [.encourage], .none, "化工、冶金、电力等行业企业、个人通过建设展览馆、博物馆等方式，对具有本市特色的工业遗产进行集中保护、展示和利用"⟩
theorem rule_a215fae0fbd1_26 (e : Evidence) (cs : List Claim) :
    review check_a215fae0fbd1_26 e cs = .matchesText ↔ applies check_a215fae0fbd1_26 e cs :=
  matches_iff check_a215fae0fbd1_26 e cs
example : tests check_a215fae0fbd1_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
