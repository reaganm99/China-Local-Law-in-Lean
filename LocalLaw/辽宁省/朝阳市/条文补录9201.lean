import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第三十八条（节选）　（一）历史地段，是指能够真实地反映一定历史时期传统风貌和民族、地方特色的地区。
分项释义同一对象核对
-/
def check_5a7a2972cd09_38 : Rule :=
  ⟨"历史地段", "能够真实地反映一定历史时期传统风貌和民族、地方特色", "地区", none⟩
theorem rule_5a7a2972cd09_38 (e : Evidence) :
    positive (review check_5a7a2972cd09_38 e) ↔ confirmed check_5a7a2972cd09_38 e :=
  positive_iff check_5a7a2972cd09_38 e
example : tests check_5a7a2972cd09_38 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第四十六条（节选）　本条例所称日标准热费，是指热用户应交纳热费总额与年度供热期天数的比值。
术语与末尾属类同一对象核对
-/
def check_61d3247671f5_46 : Rule :=
  ⟨"日标准热费", "热用户应交纳热费总额与年度供热期天数", "比值", none⟩
theorem rule_61d3247671f5_46 (e : Evidence) :
    positive (review check_61d3247671f5_46 e) ↔ confirmed check_61d3247671f5_46 e :=
  positive_iff check_61d3247671f5_46 e
example : tests check_61d3247671f5_46 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第三条（节选）　本条例所称社会信用，是指自然人、法人和非法人组织（以下统称信用主体）在社会和经济活动中遵循诚信原则，遵守法定义务或者履行约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_a432044acb04_3 : Rule :=
  ⟨"社会信用", "自然人、法人和非法人组织（以下统称信用主体）在社会和经济活动中遵循诚信原则，遵守法定义务或者履行约定义务", "状态", none⟩
theorem rule_a432044acb04_3 (e : Evidence) :
    positive (review check_a432044acb04_3 e) ↔ confirmed check_a432044acb04_3 e :=
  positive_iff check_a432044acb04_3 e
example : tests check_a432044acb04_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
