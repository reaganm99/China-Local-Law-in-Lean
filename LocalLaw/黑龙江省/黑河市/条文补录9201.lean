import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第三十一条（节选）　（三）试车服务机构，是指依法登记的为试车单位提供试车场地、技术、标准或者设施设备服务的机构。
分项释义同一对象核对
-/
def check_886aef6abb1e_31 : Rule :=
  ⟨"试车服务机构", "依法登记的为试车单位提供试车场地、技术、标准或者设施设备服务", "机构", none⟩
theorem rule_886aef6abb1e_31 (e : Evidence) :
    positive (review check_886aef6abb1e_31 e) ↔ confirmed check_886aef6abb1e_31 e :=
  positive_iff check_886aef6abb1e_31 e
example : tests check_886aef6abb1e_31 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第七条（节选）　本条例所称网格，是指在城乡社区（村）以及其他特定管理区域内划分的基层管理服务单元。
术语与末尾属类同一对象核对
-/
def check_0b076f2f1946_7 : Rule :=
  ⟨"网格", "在城乡社区（村）以及其他特定管理区域内划分", "基层管理服务单元", none⟩
theorem rule_0b076f2f1946_7 (e : Evidence) :
    positive (review check_0b076f2f1946_7 e) ↔ confirmed check_0b076f2f1946_7 e :=
  positive_iff check_0b076f2f1946_7 e
example : tests check_0b076f2f1946_7 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
