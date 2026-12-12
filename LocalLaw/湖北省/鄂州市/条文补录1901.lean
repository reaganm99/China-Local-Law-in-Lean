import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第十六条（节选）　鼓励和支持扶贫济困、扶幼救孤、养老敬老、助残助学、赈灾救灾、医疗救助等慈善公益活动，依法保护慈善活动当事人的合法权益。
政策表述与事项
-/
def check_abfb1bdaf2ed_16 : Rule := ⟨"", [.encourage, .support], .none, "扶贫济困、扶幼救孤、养老敬老、助残助学、赈灾救灾、医疗救助等慈善公益活动，依法保护慈善活动当事人的合法权益"⟩
theorem rule_abfb1bdaf2ed_16 (e : Evidence) (cs : List Claim) :
    review check_abfb1bdaf2ed_16 e cs = .matchesText ↔ applies check_abfb1bdaf2ed_16 e cs :=
  matches_iff check_abfb1bdaf2ed_16 e cs
example : tests check_abfb1bdaf2ed_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第十七条（节选）　鼓励和支持公民为需要紧急救助的人员拨打急救电话，并提供必要帮助。
政策表述与事项
-/
def check_abfb1bdaf2ed_17 : Rule := ⟨"", [.encourage, .support], .none, "公民为需要紧急救助的人员拨打急救电话，并提供必要帮助"⟩
theorem rule_abfb1bdaf2ed_17 (e : Evidence) (cs : List Claim) :
    review check_abfb1bdaf2ed_17 e cs = .matchesText ↔ applies check_abfb1bdaf2ed_17 e cs :=
  matches_iff check_abfb1bdaf2ed_17 e cs
example : tests check_abfb1bdaf2ed_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第六条（节选）　鼓励物流行业协会加强行业自律，推进行业诚信体系建设，提供技术交流、人才培训、信息咨询、权益保障等服务。
政策表述与事项
-/
def check_f56d63836b01_6 : Rule := ⟨"", [.encourage], .none, "物流行业协会加强行业自律，推进行业诚信体系建设，提供技术交流、人才培训、信息咨询、权益保障等服务"⟩
theorem rule_f56d63836b01_6 (e : Evidence) (cs : List Claim) :
    review check_f56d63836b01_6 e cs = .matchesText ↔ applies check_f56d63836b01_6 e cs :=
  matches_iff check_f56d63836b01_6 e cs
example : tests check_f56d63836b01_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第十三条（节选）　鼓励物流企业、物流园区推广使用无人车、无人装卸等技术装备，加强仓储、配送、运输智能一体化、数字孪生等技术应用。
政策表述与事项
-/
def check_f56d63836b01_13 : Rule := ⟨"", [.encourage], .none, "物流企业、物流园区推广使用无人车、无人装卸等技术装备，加强仓储、配送、运输智能一体化、数字孪生等技术应用"⟩
theorem rule_f56d63836b01_13 (e : Evidence) (cs : List Claim) :
    review check_f56d63836b01_13 e cs = .matchesText ↔ applies check_f56d63836b01_13 e cs :=
  matches_iff check_f56d63836b01_13 e cs
example : tests check_f56d63836b01_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第二十七条（节选）　鼓励物流企业引进现代物流高级技术、管理人才，按照人才引进政策落实待遇。
政策表述与事项
-/
def check_f56d63836b01_27 : Rule := ⟨"", [.encourage], .none, "物流企业引进现代物流高级技术、管理人才，按照人才引进政策落实待遇"⟩
theorem rule_f56d63836b01_27 (e : Evidence) (cs : List Claim) :
    review check_f56d63836b01_27 e cs = .matchesText ↔ applies check_f56d63836b01_27 e cs :=
  matches_iff check_f56d63836b01_27 e cs
example : tests check_f56d63836b01_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
