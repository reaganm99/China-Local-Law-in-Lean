import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第七条（节选）　鼓励和引导社会力量参与历史文化名城保护，建立健全多元化保护投资融资渠道；
政策表述与事项
-/
def check_a2c899b65792_7 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量参与历史文化名城保护，建立健全多元化保护投资融资渠道"⟩
theorem rule_a2c899b65792_7 (e : Evidence) (cs : List Claim) :
    review check_a2c899b65792_7 e cs = .matchesText ↔ applies check_a2c899b65792_7 e cs :=
  matches_iff check_a2c899b65792_7 e cs
example : tests check_a2c899b65792_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第三十条（节选）　鼓励成立专门研究机构，与高等院校和科研单位建立合作机制，挖掘、传承同仁传统技艺和历史文化资源。
政策表述与事项
-/
def check_a2c899b65792_30 : Rule := ⟨"", [.encourage], .none, "成立专门研究机构，与高等院校和科研单位建立合作机制，挖掘、传承同仁传统技艺和历史文化资源"⟩
theorem rule_a2c899b65792_30 (e : Evidence) (cs : List Claim) :
    review check_a2c899b65792_30 e cs = .matchesText ↔ applies check_a2c899b65792_30 e cs :=
  matches_iff check_a2c899b65792_30 e cs
example : tests check_a2c899b65792_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第四十二条（节选）　鼓励和支持社会组织、行业协会等发挥行业自律功能，参与平安建设。
政策表述与事项
-/
def check_f6c8d4063a37_42 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、行业协会等发挥行业自律功能，参与平安建设"⟩
theorem rule_f6c8d4063a37_42 (e : Evidence) (cs : List Claim) :
    review check_f6c8d4063a37_42 e cs = .matchesText ↔ applies check_f6c8d4063a37_42 e cs :=
  matches_iff check_f6c8d4063a37_42 e cs
example : tests check_f6c8d4063a37_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
