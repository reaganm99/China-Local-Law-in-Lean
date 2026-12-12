import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第八条（节选）　鼓励和支持城市绿化科学研究和先进技术的推广应用，加强本土特色优势品种的保护和培育，引进适应本市自然条件的植物，促进植物品种优良化。
政策表述与事项
-/
def check_4ab6886f219c_8 : Rule := ⟨"", [.encourage, .support], .none, "城市绿化科学研究和先进技术的推广应用，加强本土特色优势品种的保护和培育，引进适应本市自然条件的植物，促进植物品种优良化"⟩
theorem rule_4ab6886f219c_8 (e : Evidence) (cs : List Claim) :
    review check_4ab6886f219c_8 e cs = .matchesText ↔ applies check_4ab6886f219c_8 e cs :=
  matches_iff check_4ab6886f219c_8 e cs
example : tests check_4ab6886f219c_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第三十七条（节选）　鼓励和倡导居民使用通过节水产品认证的用水器具，合理用水、节约用水。
政策表述与事项
-/
def check_4e54edfe860c_37 : Rule := ⟨"", [.encourage, .advocate], .none, "居民使用通过节水产品认证的用水器具，合理用水、节约用水"⟩
theorem rule_4e54edfe860c_37 (e : Evidence) (cs : List Claim) :
    review check_4e54edfe860c_37 e cs = .matchesText ↔ applies check_4e54edfe860c_37 e cs :=
  matches_iff check_4e54edfe860c_37 e cs
example : tests check_4e54edfe860c_37 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
