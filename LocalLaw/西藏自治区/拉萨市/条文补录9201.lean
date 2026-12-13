import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第三条（节选）　本条例所称村庄是指农牧民居住和从事生产活动的聚居点。
术语与末尾属类同一对象核对
-/
def check_b75d8a82e50c_3 : Rule :=
  ⟨"村庄", "农牧民居住和从事生产活动", "聚居点", none⟩
theorem rule_b75d8a82e50c_3 (e : Evidence) :
    positive (review check_b75d8a82e50c_3 e) ↔ confirmed check_b75d8a82e50c_3 e :=
  positive_iff check_b75d8a82e50c_3 e
example : tests check_b75d8a82e50c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第三条（节选）　本条例所称网格，是指在城乡社区、村以及其他特定空间区域内划分，覆盖所辖空间、组织、人群，集成治理事项、资源、力量等要素的基层服务管理单元。
术语与末尾属类同一对象核对
-/
def check_03d3aea62d63_3 : Rule :=
  ⟨"网格", "在城乡社区、村以及其他特定空间区域内划分，覆盖所辖空间、组织、人群，集成治理事项、资源、力量等要素", "基层服务管理单元", none⟩
theorem rule_03d3aea62d63_3 (e : Evidence) :
    positive (review check_03d3aea62d63_3 e) ↔ confirmed check_03d3aea62d63_3 e :=
  positive_iff check_03d3aea62d63_3 e
example : tests check_03d3aea62d63_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
