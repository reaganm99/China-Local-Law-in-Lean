import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第九条（节选）　鼓励组织和个人以捐赠、投资、志愿服务等形式，参与名城保护工作。
政策表述与事项
-/
def check_f75aaeb10db0_9 : Rule := ⟨"", [.encourage], .none, "组织和个人以捐赠、投资、志愿服务等形式，参与名城保护工作"⟩
theorem rule_f75aaeb10db0_9 (e : Evidence) (cs : List Claim) :
    review check_f75aaeb10db0_9 e cs = .matchesText ↔ applies check_f75aaeb10db0_9 e cs :=
  matches_iff check_f75aaeb10db0_9 e cs
example : tests check_f75aaeb10db0_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第三十四条（节选）　鼓励利用历史文化街区和历史地段建设文化展示、传统居住、特色商业、休闲体验等特定功能区，完善城市功能，提升城市活力。
政策表述与事项
-/
def check_f75aaeb10db0_34 : Rule := ⟨"", [.encourage], .none, "利用历史文化街区和历史地段建设文化展示、传统居住、特色商业、休闲体验等特定功能区，完善城市功能，提升城市活力"⟩
theorem rule_f75aaeb10db0_34 (e : Evidence) (cs : List Claim) :
    review check_f75aaeb10db0_34 e cs = .matchesText ↔ applies check_f75aaeb10db0_34 e cs :=
  matches_iff check_f75aaeb10db0_34 e cs
example : tests check_f75aaeb10db0_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
