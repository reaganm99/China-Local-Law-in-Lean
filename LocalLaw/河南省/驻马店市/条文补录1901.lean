import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第十五条（节选）　鼓励在学校、广场、公园、车站、图书馆、体育场（馆）等公共场所建设管道直饮水设施，并加强管理。
政策表述与事项
-/
def check_065526bfbc6a_15 : Rule := ⟨"", [.encourage], .none, "在学校、广场、公园、车站、图书馆、体育场（馆）等公共场所建设管道直饮水设施，并加强管理"⟩
theorem rule_065526bfbc6a_15 (e : Evidence) (cs : List Claim) :
    review check_065526bfbc6a_15 e cs = .matchesText ↔ applies check_065526bfbc6a_15 e cs :=
  matches_iff check_065526bfbc6a_15 e cs
example : tests check_065526bfbc6a_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第七条（节选）　鼓励居民自行安装智能烟雾报警等装置，配备必要的灭火和疏散逃生器材。
政策表述与事项
-/
def check_3a3abd587f2f_7 : Rule := ⟨"", [.encourage], .none, "居民自行安装智能烟雾报警等装置，配备必要的灭火和疏散逃生器材"⟩
theorem rule_3a3abd587f2f_7 (e : Evidence) (cs : List Claim) :
    review check_3a3abd587f2f_7 e cs = .matchesText ↔ applies check_3a3abd587f2f_7 e cs :=
  matches_iff check_3a3abd587f2f_7 e cs
example : tests check_3a3abd587f2f_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第三十四条（节选）　鼓励燃气经营者投保燃气安全生产责任险，燃气用户投保燃气意外伤害险。
政策表述与事项
-/
def check_7a125f218c58_34 : Rule := ⟨"", [.encourage], .none, "燃气经营者投保燃气安全生产责任险，燃气用户投保燃气意外伤害险"⟩
theorem rule_7a125f218c58_34 (e : Evidence) (cs : List Claim) :
    review check_7a125f218c58_34 e cs = .matchesText ↔ applies check_7a125f218c58_34 e cs :=
  matches_iff check_7a125f218c58_34 e cs
example : tests check_7a125f218c58_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
