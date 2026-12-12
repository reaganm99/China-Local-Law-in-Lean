import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第七条（节选）　鼓励社会各界以捐赠、资助、提供服务、提出建议等方式，参与古城保护工作。
政策表述与事项
-/
def check_be6abbd573cf_7 : Rule := ⟨"", [.encourage], .none, "社会各界以捐赠、资助、提供服务、提出建议等方式，参与古城保护工作"⟩
theorem rule_be6abbd573cf_7 (e : Evidence) (cs : List Claim) :
    review check_be6abbd573cf_7 e cs = .matchesText ↔ applies check_be6abbd573cf_7 e cs :=
  matches_iff check_be6abbd573cf_7 e cs
example : tests check_be6abbd573cf_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第三十一条（节选）　鼓励单位和个人维护停车秩序，对违法停车行为进行投诉和举报。
政策表述与事项
-/
def check_e7e4a3396f0b_31 : Rule := ⟨"", [.encourage], .none, "单位和个人维护停车秩序，对违法停车行为进行投诉和举报"⟩
theorem rule_e7e4a3396f0b_31 (e : Evidence) (cs : List Claim) :
    review check_e7e4a3396f0b_31 e cs = .matchesText ↔ applies check_e7e4a3396f0b_31 e cs :=
  matches_iff check_e7e4a3396f0b_31 e cs
example : tests check_e7e4a3396f0b_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第十四条（节选）　鼓励公民参加志愿服务组织，开展志愿服务活动。
政策表述与事项
-/
def check_de46115e1705_14 : Rule := ⟨"", [.encourage], .none, "公民参加志愿服务组织，开展志愿服务活动"⟩
theorem rule_de46115e1705_14 (e : Evidence) (cs : List Claim) :
    review check_de46115e1705_14 e cs = .matchesText ↔ applies check_de46115e1705_14 e cs :=
  matches_iff check_de46115e1705_14 e cs
example : tests check_de46115e1705_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第十五条（节选）　鼓励公民见义勇为、见义智为。
政策表述与事项
-/
def check_de46115e1705_15 : Rule := ⟨"", [.encourage], .none, "公民见义勇为、见义智为"⟩
theorem rule_de46115e1705_15 (e : Evidence) (cs : List Claim) :
    review check_de46115e1705_15 e cs = .matchesText ↔ applies check_de46115e1705_15 e cs :=
  matches_iff check_de46115e1705_15 e cs
example : tests check_de46115e1705_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
