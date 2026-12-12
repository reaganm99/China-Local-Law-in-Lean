import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第七条（节选）　鼓励广播、电视、报刊、网络等媒体开展海绵城市建设管理的公益宣传，普及海绵城市知识。
政策表述与事项
-/
def check_a7647e004743_7 : Rule := ⟨"", [.encourage], .none, "广播、电视、报刊、网络等媒体开展海绵城市建设管理的公益宣传，普及海绵城市知识"⟩
theorem rule_a7647e004743_7 (e : Evidence) (cs : List Claim) :
    review check_a7647e004743_7 e cs = .matchesText ↔ applies check_a7647e004743_7 e cs :=
  matches_iff check_a7647e004743_7 e cs
example : tests check_a7647e004743_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第六条（节选）　鼓励单位和个人在公安机关交通管理部门组织下，开展电动自行车道路交通安全志愿活动。
政策表述与事项
-/
def check_0e10219e9434_6 : Rule := ⟨"", [.encourage], .none, "单位和个人在公安机关交通管理部门组织下，开展电动自行车道路交通安全志愿活动"⟩
theorem rule_0e10219e9434_6 (e : Evidence) (cs : List Claim) :
    review check_0e10219e9434_6 e cs = .matchesText ↔ applies check_0e10219e9434_6 e cs :=
  matches_iff check_0e10219e9434_6 e cs
example : tests check_0e10219e9434_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
