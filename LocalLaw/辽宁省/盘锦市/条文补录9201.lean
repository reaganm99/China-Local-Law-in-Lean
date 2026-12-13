import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第三十五条（节选）　（二）工程联合验收，是指工程建设项目具备验收条件后，根据建设单位的申请，由工程所在地住房和城乡建设行政主管部门协调自然资源、气象等相关管理部门共同参与对联合验收事项进行限时联合验收并统一出具验收意见的活动。
分项释义同一对象核对
-/
def check_8dc7d9afe504_35 : Rule :=
  ⟨"工程联合验收", "工程建设项目具备验收条件后，根据建设单位的申请，由工程所在地住房和城乡建设行政主管部门协调自然资源、气象等相关管理部门共同参与对联合验收事项进行限时联合验收并统一出具验收意见", "活动", none⟩
theorem rule_8dc7d9afe504_35 (e : Evidence) :
    positive (review check_8dc7d9afe504_35 e) ↔ confirmed check_8dc7d9afe504_35 e :=
  positive_iff check_8dc7d9afe504_35 e
example : tests check_8dc7d9afe504_35 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第二十六条（节选）　（三）道路停车泊位，是指依法在道路范围内施划设置的临时停放机动车的位置。
分项释义同一对象核对
-/
def check_0fe9c2265cb7_26 : Rule :=
  ⟨"道路停车泊位", "依法在道路范围内施划设置的临时停放机动车", "位置", none⟩
theorem rule_0fe9c2265cb7_26 (e : Evidence) :
    positive (review check_0fe9c2265cb7_26 e) ↔ confirmed check_0fe9c2265cb7_26 e :=
  positive_iff check_0fe9c2265cb7_26 e
example : tests check_0fe9c2265cb7_26 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
