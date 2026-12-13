import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第六条（节选）　本条例所称智慧城市发展规划，是指根据国民经济和社会发展总体规划、城市建设总体规划，编制的跨部门、跨领域、跨区域的智慧城市建设专项规划。
术语与末尾属类同一对象核对
-/
def check_5c48229f8231_6 : Rule :=
  ⟨"智慧城市发展规划", "根据国民经济和社会发展总体规划、城市建设总体规划，编制的跨部门、跨领域、跨区域", "智慧城市建设专项规划", none⟩
theorem rule_5c48229f8231_6 (e : Evidence) :
    positive (review check_5c48229f8231_6 e) ↔ confirmed check_5c48229f8231_6 e :=
  positive_iff check_5c48229f8231_6 e
example : tests check_5c48229f8231_6 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第三条（节选）　本条例所称的石油工业遗产，是指在克拉玛依石油工业发展进程中形成的，具有较高历史价值、科技价值、社会价值和文化价值的石油工业遗存。
术语与末尾属类同一对象核对
-/
def check_14f25fe57614_3 : Rule :=
  ⟨"石油工业遗产", "在克拉玛依石油工业发展进程中形成的，具有较高历史价值、科技价值、社会价值和文化价值", "石油工业遗存", none⟩
theorem rule_14f25fe57614_3 (e : Evidence) :
    positive (review check_14f25fe57614_3 e) ↔ confirmed check_14f25fe57614_3 e :=
  positive_iff check_14f25fe57614_3 e
example : tests check_14f25fe57614_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中遵守法定义务、履行约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_7d8aeb5944ad_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中遵守法定义务、履行约定义务", "状态", none⟩
theorem rule_7d8aeb5944ad_3 (e : Evidence) :
    positive (review check_7d8aeb5944ad_3 e) ↔ confirmed check_7d8aeb5944ad_3 e :=
  positive_iff check_7d8aeb5944ad_3 e
example : tests check_7d8aeb5944ad_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
