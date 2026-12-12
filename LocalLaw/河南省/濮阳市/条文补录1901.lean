import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第十五条（节选）　鼓励因地制宜利用现有绿地、广场等公共设施的地下空间，在不影响使用功能的前提下依法增建停车设施。
政策表述与事项
-/
def check_7ae6a03363fe_15 : Rule := ⟨"", [.encourage], .none, "因地制宜利用现有绿地、广场等公共设施的地下空间，在不影响使用功能的前提下依法增建停车设施"⟩
theorem rule_7ae6a03363fe_15 (e : Evidence) (cs : List Claim) :
    review check_7ae6a03363fe_15 e cs = .matchesText ↔ applies check_7ae6a03363fe_15 e cs :=
  matches_iff check_7ae6a03363fe_15 e cs
example : tests check_7ae6a03363fe_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第二十六条（节选）　鼓励国家机关、社会团体、企业事业单位在满足自身停车需求和安全管理的条件下向社会开放专用停车场，实行错时、限时共享停车。
政策表述与事项
-/
def check_7ae6a03363fe_26 : Rule := ⟨"", [.encourage], .none, "国家机关、社会团体、企业事业单位在满足自身停车需求和安全管理的条件下向社会开放专用停车场，实行错时、限时共享停车"⟩
theorem rule_7ae6a03363fe_26 (e : Evidence) (cs : List Claim) :
    review check_7ae6a03363fe_26 e cs = .matchesText ↔ applies check_7ae6a03363fe_26 e cs :=
  matches_iff check_7ae6a03363fe_26 e cs
example : tests check_7ae6a03363fe_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第十七条（节选）　支持农村集体经济组织、村民委员会、社会力量等依法使用集体土地建设非营利性村级养老服务设施，因地制宜为老年人提供互助养老、日间照料、托养居住、配餐送餐等养老服务。
政策表述与事项
-/
def check_5d1db6630303_17 : Rule := ⟨"", [.support], .none, "农村集体经济组织、村民委员会、社会力量等依法使用集体土地建设非营利性村级养老服务设施，因地制宜为老年人提供互助养老、日间照料、托养居住、配餐送餐等养老服务"⟩
theorem rule_5d1db6630303_17 (e : Evidence) (cs : List Claim) :
    review check_5d1db6630303_17 e cs = .matchesText ↔ applies check_5d1db6630303_17 e cs :=
  matches_iff check_5d1db6630303_17 e cs
example : tests check_5d1db6630303_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第十九条（节选）　支持机关、团体、企业事业单位和个体工商户开放所属场所，开办老年食堂、老年助餐点、老年学堂等，为附近的老年人提供就餐、配餐、学习和健身等居家养老服务。
政策表述与事项
-/
def check_5d1db6630303_19 : Rule := ⟨"", [.support], .none, "机关、团体、企业事业单位和个体工商户开放所属场所，开办老年食堂、老年助餐点、老年学堂等，为附近的老年人提供就餐、配餐、学习和健身等居家养老服务"⟩
theorem rule_5d1db6630303_19 (e : Evidence) (cs : List Claim) :
    review check_5d1db6630303_19 e cs = .matchesText ↔ applies check_5d1db6630303_19 e cs :=
  matches_iff check_5d1db6630303_19 e cs
example : tests check_5d1db6630303_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第二十四条（节选）　鼓励和支持志愿服务活动，推动依法建立各类志愿服务组织，拓宽志愿服务领域，创新志愿服务方式，推动全社会广泛参与志愿服务活动。
政策表述与事项
-/
def check_1c24497c05ff_24 : Rule := ⟨"", [.encourage, .support], .none, "志愿服务活动，推动依法建立各类志愿服务组织，拓宽志愿服务领域，创新志愿服务方式，推动全社会广泛参与志愿服务活动"⟩
theorem rule_1c24497c05ff_24 (e : Evidence) (cs : List Claim) :
    review check_1c24497c05ff_24 e cs = .matchesText ↔ applies check_1c24497c05ff_24 e cs :=
  matches_iff check_1c24497c05ff_24 e cs
example : tests check_1c24497c05ff_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
