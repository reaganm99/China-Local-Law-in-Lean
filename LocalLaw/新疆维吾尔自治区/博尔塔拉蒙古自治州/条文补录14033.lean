import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第七条（节选）　鼓励公民、法人和其他组织参与博河流域生态环境治理、保护工作。
政策表述与事项
-/
def check_eb6ce32262eb_7 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织参与博河流域生态环境治理、保护工作"⟩
theorem rule_eb6ce32262eb_7 (e : Evidence) (cs : List Claim) :
    review check_eb6ce32262eb_7 e cs = .matchesText ↔ applies check_eb6ce32262eb_7 e cs :=
  matches_iff check_eb6ce32262eb_7 e cs
example : tests check_eb6ce32262eb_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第十九条（节选）　鼓励和支持高等院校、科研机构、企业及个人依法建立精河枸杞优质品种资源繁育基地，开展品种资源科学研究。
政策表述与事项
-/
def check_f9c3cbbd5bd4_19 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构、企业及个人依法建立精河枸杞优质品种资源繁育基地，开展品种资源科学研究"⟩
theorem rule_f9c3cbbd5bd4_19 (e : Evidence) (cs : List Claim) :
    review check_f9c3cbbd5bd4_19 e cs = .matchesText ↔ applies check_f9c3cbbd5bd4_19 e cs :=
  matches_iff check_f9c3cbbd5bd4_19 e cs
example : tests check_f9c3cbbd5bd4_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第五条（节选）　鼓励引入多元化资金以多种形式参与赛里木湖的保护和建设。
政策表述与事项
-/
def check_3f5eb158991d_5 : Rule := ⟨"", [.encourage], .none, "引入多元化资金以多种形式参与赛里木湖的保护和建设"⟩
theorem rule_3f5eb158991d_5 (e : Evidence) (cs : List Claim) :
    review check_3f5eb158991d_5 e cs = .matchesText ↔ applies check_3f5eb158991d_5 e cs :=
  matches_iff check_3f5eb158991d_5 e cs
example : tests check_3f5eb158991d_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
