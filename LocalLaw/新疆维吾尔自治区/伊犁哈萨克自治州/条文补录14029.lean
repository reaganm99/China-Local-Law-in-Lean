import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第九条（节选）　自治州鼓励、倡导单位和个人参加乡村爱国卫生劳动。
政策表述与事项
-/
def check_d069bc92b48a_9 : Rule := ⟨"自治州", [.encourage, .advocate], .none, "单位和个人参加乡村爱国卫生劳动"⟩
theorem rule_d069bc92b48a_9 (e : Evidence) (cs : List Claim) :
    review check_d069bc92b48a_9 e cs = .matchesText ↔ applies check_d069bc92b48a_9 e cs :=
  matches_iff check_d069bc92b48a_9 e cs
example : tests check_d069bc92b48a_9 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第十八条（节选）　鼓励支持企业、社会组织和个人依托野生果林资源，通过人工驯化等方式培育本土特色林产品。
政策表述与事项
-/
def check_11aac358acc0_18 : Rule := ⟨"", [.encourage, .support], .none, "企业、社会组织和个人依托野生果林资源，通过人工驯化等方式培育本土特色林产品"⟩
theorem rule_11aac358acc0_18 (e : Evidence) (cs : List Claim) :
    review check_11aac358acc0_18 e cs = .matchesText ↔ applies check_11aac358acc0_18 e cs :=
  matches_iff check_11aac358acc0_18 e cs
example : tests check_11aac358acc0_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
