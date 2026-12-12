import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第十一条（节选）　鼓励和支持市场开办者按照国家、省、市等级（星级）农贸市场规范要求，建设和改造营业设施，提升服务管理水平。
政策表述与事项
-/
def check_e89975e9bbcb_11 : Rule := ⟨"", [.encourage, .support], .none, "市场开办者按照国家、省、市等级（星级）农贸市场规范要求，建设和改造营业设施，提升服务管理水平"⟩
theorem rule_e89975e9bbcb_11 (e : Evidence) (cs : List Claim) :
    review check_e89975e9bbcb_11 e cs = .matchesText ↔ applies check_e89975e9bbcb_11 e cs :=
  matches_iff check_e89975e9bbcb_11 e cs
example : tests check_e89975e9bbcb_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第二十五条（节选）　鼓励和支持市场开办者、场内经营者依法成立自治管理组织，通过民主协商、民主决策等方式共同管理农贸市场，促进农贸市场规范经营、健康发展。
政策表述与事项
-/
def check_e89975e9bbcb_25 : Rule := ⟨"", [.encourage, .support], .none, "市场开办者、场内经营者依法成立自治管理组织，通过民主协商、民主决策等方式共同管理农贸市场，促进农贸市场规范经营、健康发展"⟩
theorem rule_e89975e9bbcb_25 (e : Evidence) (cs : List Claim) :
    review check_e89975e9bbcb_25 e cs = .matchesText ↔ applies check_e89975e9bbcb_25 e cs :=
  matches_iff check_e89975e9bbcb_25 e cs
example : tests check_e89975e9bbcb_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第四十三条（节选）　倡导步行、自行车等绿色出行方式。
政策表述与事项
-/
def check_7a4e2b8569ae_43 : Rule := ⟨"", [.advocate], .none, "步行、自行车等绿色出行方式"⟩
theorem rule_7a4e2b8569ae_43 (e : Evidence) (cs : List Claim) :
    review check_7a4e2b8569ae_43 e cs = .matchesText ↔ applies check_7a4e2b8569ae_43 e cs :=
  matches_iff check_7a4e2b8569ae_43 e cs
example : tests check_7a4e2b8569ae_43 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
