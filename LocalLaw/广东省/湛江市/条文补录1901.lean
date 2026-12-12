import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第三十八条（节选）　鼓励和支持企业自主研发和自主创新，加大知识产权的投入和奖励。
政策表述与事项
-/
def check_5f37970b3d5d_38 : Rule := ⟨"", [.encourage, .support], .none, "企业自主研发和自主创新，加大知识产权的投入和奖励"⟩
theorem rule_5f37970b3d5d_38 (e : Evidence) (cs : List Claim) :
    review check_5f37970b3d5d_38 e cs = .matchesText ↔ applies check_5f37970b3d5d_38 e cs :=
  matches_iff check_5f37970b3d5d_38 e cs
example : tests check_5f37970b3d5d_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第二十五条（节选）　鼓励和支持生活垃圾处理的科技创新，推动生活垃圾源头减量、分类投放、无害化处理以及再生资源利用等新技术、新工艺的引进、研发与应用。
政策表述与事项
-/
def check_2c29fa8beeac_25 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾处理的科技创新，推动生活垃圾源头减量、分类投放、无害化处理以及再生资源利用等新技术、新工艺的引进、研发与应用"⟩
theorem rule_2c29fa8beeac_25 (e : Evidence) (cs : List Claim) :
    review check_2c29fa8beeac_25 e cs = .matchesText ↔ applies check_2c29fa8beeac_25 e cs :=
  matches_iff check_2c29fa8beeac_25 e cs
example : tests check_2c29fa8beeac_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第六条（节选）　鼓励单位和个人在公安机关交通管理部门组织下，开展电动自行车道路交通安全志愿活动。
政策表述与事项
-/
def check_78d00f07eaef_6 : Rule := ⟨"", [.encourage], .none, "单位和个人在公安机关交通管理部门组织下，开展电动自行车道路交通安全志愿活动"⟩
theorem rule_78d00f07eaef_6 (e : Evidence) (cs : List Claim) :
    review check_78d00f07eaef_6 e cs = .matchesText ↔ applies check_78d00f07eaef_6 e cs :=
  matches_iff check_78d00f07eaef_6 e cs
example : tests check_78d00f07eaef_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文节选
第十四条（节选）　鼓励因地制宜开展红树林种植和生态养殖耦合，探索产业和生态融合发展模式。
政策表述与事项
-/
def check_40ff8699c5b7_14 : Rule := ⟨"", [.encourage], .none, "因地制宜开展红树林种植和生态养殖耦合，探索产业和生态融合发展模式"⟩
theorem rule_40ff8699c5b7_14 (e : Evidence) (cs : List Claim) :
    review check_40ff8699c5b7_14 e cs = .matchesText ↔ applies check_40ff8699c5b7_14 e cs :=
  matches_iff check_40ff8699c5b7_14 e cs
example : tests check_40ff8699c5b7_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
