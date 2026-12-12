import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第六条（节选）　支持开展城市市容和环境卫生领域的科技创新，积极引进、推广、应用先进技术，建设智慧城市，提高治理水平。
政策表述与事项
-/
def check_aa906319a45d_6 : Rule := ⟨"", [.support], .none, "开展城市市容和环境卫生领域的科技创新，积极引进、推广、应用先进技术，建设智慧城市，提高治理水平"⟩
theorem rule_aa906319a45d_6 (e : Evidence) (cs : List Claim) :
    review check_aa906319a45d_6 e cs = .matchesText ↔ applies check_aa906319a45d_6 e cs :=
  matches_iff check_aa906319a45d_6 e cs
example : tests check_aa906319a45d_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第十七条（节选）　鼓励公民采取合法、适当的方式实施见义勇为行为。
政策表述与事项
-/
def check_6158e2e1cca6_17 : Rule := ⟨"", [.encourage], .none, "公民采取合法、适当的方式实施见义勇为行为"⟩
theorem rule_6158e2e1cca6_17 (e : Evidence) (cs : List Claim) :
    review check_6158e2e1cca6_17 e cs = .matchesText ↔ applies check_6158e2e1cca6_17 e cs :=
  matches_iff check_6158e2e1cca6_17 e cs
example : tests check_6158e2e1cca6_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第二十条（节选）　鼓励公民参加志愿服务活动，加入依法设立的志愿服务组织。
政策表述与事项
-/
def check_6158e2e1cca6_20 : Rule := ⟨"", [.encourage], .none, "公民参加志愿服务活动，加入依法设立的志愿服务组织"⟩
theorem rule_6158e2e1cca6_20 (e : Evidence) (cs : List Claim) :
    review check_6158e2e1cca6_20 e cs = .matchesText ↔ applies check_6158e2e1cca6_20 e cs :=
  matches_iff check_6158e2e1cca6_20 e cs
example : tests check_6158e2e1cca6_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第二十六条（节选）　鼓励单位和个人利用其工作或者营业场所设立爱心服务点，为环卫工人和其他户外工作人员提供便利服务。
政策表述与事项
-/
def check_6158e2e1cca6_26 : Rule := ⟨"", [.encourage], .none, "单位和个人利用其工作或者营业场所设立爱心服务点，为环卫工人和其他户外工作人员提供便利服务"⟩
theorem rule_6158e2e1cca6_26 (e : Evidence) (cs : List Claim) :
    review check_6158e2e1cca6_26 e cs = .matchesText ↔ applies check_6158e2e1cca6_26 e cs :=
  matches_iff check_6158e2e1cca6_26 e cs
example : tests check_6158e2e1cca6_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第六条（节选）　鼓励和支持社会组织和个人依法投资、捐资、捐赠、兴建、经营、维护公共卫生基础设施和提供爱国卫生服务，其合法权益受法律保护。
政策表述与事项
-/
def check_a3af22f897c6_6 : Rule := ⟨"", [.encourage, .support], .none, "社会组织和个人依法投资、捐资、捐赠、兴建、经营、维护公共卫生基础设施和提供爱国卫生服务，其合法权益受法律保护"⟩
theorem rule_a3af22f897c6_6 (e : Evidence) (cs : List Claim) :
    review check_a3af22f897c6_6 e cs = .matchesText ↔ applies check_a3af22f897c6_6 e cs :=
  matches_iff check_a3af22f897c6_6 e cs
example : tests check_a3af22f897c6_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
