import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第十二条（节选）　鼓励和引导社会资本参与畜禽养殖废弃物处理设施的建设与运营。
政策表述与事项
-/
def check_8141e4b42705_12 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与畜禽养殖废弃物处理设施的建设与运营"⟩
theorem rule_8141e4b42705_12 (e : Evidence) (cs : List Claim) :
    review check_8141e4b42705_12 e cs = .matchesText ↔ applies check_8141e4b42705_12 e cs :=
  matches_iff check_8141e4b42705_12 e cs
example : tests check_8141e4b42705_12 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第二十四条（节选）　鼓励文艺团体、文艺工作者、演出经营单位，开展红色主题文艺作品创作、展演展映展播等活动。
政策表述与事项
-/
def check_5de7790272c4_24 : Rule := ⟨"", [.encourage], .none, "文艺团体、文艺工作者、演出经营单位，开展红色主题文艺作品创作、展演展映展播等活动"⟩
theorem rule_5de7790272c4_24 (e : Evidence) (cs : List Claim) :
    review check_5de7790272c4_24 e cs = .matchesText ↔ applies check_5de7790272c4_24 e cs :=
  matches_iff check_5de7790272c4_24 e cs
example : tests check_5de7790272c4_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第二十七条（节选）　鼓励旅游企业、景区景点依托红色资源，开发红色旅游线路和旅游产品，推进红色文化与旅游产业深度融合发展。
政策表述与事项
-/
def check_5de7790272c4_27 : Rule := ⟨"", [.encourage], .none, "旅游企业、景区景点依托红色资源，开发红色旅游线路和旅游产品，推进红色文化与旅游产业深度融合发展"⟩
theorem rule_5de7790272c4_27 (e : Evidence) (cs : List Claim) :
    review check_5de7790272c4_27 e cs = .matchesText ↔ applies check_5de7790272c4_27 e cs :=
  matches_iff check_5de7790272c4_27 e cs
example : tests check_5de7790272c4_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
