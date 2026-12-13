import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第三十七条（节选）　在历史文化名镇、历史文化名村、历史文化街区的核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的，应当经市、县（市）人民政府自然资源主管部门会同同级文物主管部门批准。
触发事实下的义务记录
-/
def check_2028b2c6187d_37 : Rule :=
  ⟨"在历史文化名镇、历史文化名村、历史文化街区的核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的", "", "经市、县（市）人民政府自然资源主管部门会同同级文物主管部门批准", .condition, .duty⟩
theorem rule_2028b2c6187d_37 (e : Evidence) :
    review check_2028b2c6187d_37 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_2028b2c6187d_37.condition = .yes ∧
      e.sameSubject check_2028b2c6187d_37.subject = .yes ∧ stageFact check_2028b2c6187d_37 e = .yes ∧
      e.occurrence check_2028b2c6187d_37.action = .yes :=
  positive_iff check_2028b2c6187d_37 e
example : tests check_2028b2c6187d_37 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第三十九条（节选）　批准海域使用权的人民政府按照本条例规定收回海域使用权的，用海者应当恢复海域原状。
触发事实下的义务记录
-/
def check_b0d9c219fc9c_39 : Rule :=
  ⟨"批准海域使用权的人民政府按照本条例规定收回海域使用权的", "用海者", "恢复海域原状", .condition, .duty⟩
theorem rule_b0d9c219fc9c_39 (e : Evidence) :
    review check_b0d9c219fc9c_39 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_b0d9c219fc9c_39.condition = .yes ∧
      e.sameSubject check_b0d9c219fc9c_39.subject = .yes ∧ stageFact check_b0d9c219fc9c_39 e = .yes ∧
      e.occurrence check_b0d9c219fc9c_39.action = .yes :=
  positive_iff check_b0d9c219fc9c_39 e
example : tests check_b0d9c219fc9c_39 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
