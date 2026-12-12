import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第三条（节选）　鼓励和支持业主委员会、物业服务企业按照党的章程设立党的组织，发挥党建引领作用。
政策表述与事项
-/
def check_a7d2d527fada_3 : Rule := ⟨"", [.encourage, .support], .none, "业主委员会、物业服务企业按照党的章程设立党的组织，发挥党建引领作用"⟩
theorem rule_a7d2d527fada_3 (e : Evidence) (cs : List Claim) :
    review check_a7d2d527fada_3 e cs = .matchesText ↔ applies check_a7d2d527fada_3 e cs :=
  matches_iff check_a7d2d527fada_3 e cs
example : tests check_a7d2d527fada_3 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第二十五条（节选）　鼓励和支持农贸市场开办者、场内经营者依法利用现代化信息技术，加强交易溯源、计量监管、价格监测等智慧经营和管理。
政策表述与事项
-/
def check_b3ff1089132b_25 : Rule := ⟨"", [.encourage, .support], .none, "农贸市场开办者、场内经营者依法利用现代化信息技术，加强交易溯源、计量监管、价格监测等智慧经营和管理"⟩
theorem rule_b3ff1089132b_25 (e : Evidence) (cs : List Claim) :
    review check_b3ff1089132b_25 e cs = .matchesText ↔ applies check_b3ff1089132b_25 e cs :=
  matches_iff check_b3ff1089132b_25 e cs
example : tests check_b3ff1089132b_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第二十条（节选）　鼓励、支持单位和个人开展扶老、济困、助残、助学、优抚、救孤、赈灾和医疗救助等慈善公益活动，依法保护慈善组织和从事慈善活动人员的合法权益。
政策表述与事项
-/
def check_380079c54302_20 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人开展扶老、济困、助残、助学、优抚、救孤、赈灾和医疗救助等慈善公益活动，依法保护慈善组织和从事慈善活动人员的合法权益"⟩
theorem rule_380079c54302_20 (e : Evidence) (cs : List Claim) :
    review check_380079c54302_20 e cs = .matchesText ↔ applies check_380079c54302_20 e cs :=
  matches_iff check_380079c54302_20 e cs
example : tests check_380079c54302_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第七条（节选）　倡导单位、家庭开展卫生清洁日、周末大扫除等活动。
政策表述与事项
-/
def check_1657d9fc1d42_7 : Rule := ⟨"", [.advocate], .none, "单位、家庭开展卫生清洁日、周末大扫除等活动"⟩
theorem rule_1657d9fc1d42_7 (e : Evidence) (cs : List Claim) :
    review check_1657d9fc1d42_7 e cs = .matchesText ↔ applies check_1657d9fc1d42_7 e cs :=
  matches_iff check_1657d9fc1d42_7 e cs
example : tests check_1657d9fc1d42_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第十条（节选）　鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处置设施的建设和运营。
政策表述与事项
-/
def check_7f6cc3eec192_10 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与生活垃圾分类投放、收集、运输、处置设施的建设和运营"⟩
theorem rule_7f6cc3eec192_10 (e : Evidence) (cs : List Claim) :
    review check_7f6cc3eec192_10 e cs = .matchesText ↔ applies check_7f6cc3eec192_10 e cs :=
  matches_iff check_7f6cc3eec192_10 e cs
example : tests check_7f6cc3eec192_10 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
