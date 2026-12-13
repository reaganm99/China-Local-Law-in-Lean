import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第七条（节选）　市（州）、县（市、区）人民政府自然资源主管部门和房地产主管部门提出书面意见前，应当就房地产开发项目配套基础设施的建设标准等内容征求供水、供电、供气、供暖、通信等专业经营单位的意见。
前置时点下的义务记录
-/
def check_bd49e22160c2_7 : Rule :=
  ⟨"市（州）、县（市、区）人民政府自然资源主管部门和房地产主管部门提出书面意见前", "", "就房地产开发项目配套基础设施的建设标准等内容征求供水、供电、供气、供暖、通信等专业经营单位的意见", .before, .duty⟩
theorem rule_bd49e22160c2_7 (e : Evidence) :
    review check_bd49e22160c2_7 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_bd49e22160c2_7.condition = .yes ∧
      e.sameSubject check_bd49e22160c2_7.subject = .yes ∧ stageFact check_bd49e22160c2_7 e = .yes ∧
      e.occurrence check_bd49e22160c2_7.action = .yes :=
  positive_iff check_bd49e22160c2_7 e
example : tests check_bd49e22160c2_7 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第二十三条（节选）　协商未达成一致的，双方可以中止协商并商定下次继续协商的时间、地点等内容。
触发事实下的可选路径记录
-/
def check_b260650b176f_23 : Rule :=
  ⟨"协商未达成一致的", "双方", "中止协商并商定下次继续协商的时间、地点等内容", .condition, .option⟩
theorem rule_b260650b176f_23 (e : Evidence) :
    review check_b260650b176f_23 e = .selected ↔ e.scope = .yes ∧ e.facts check_b260650b176f_23.condition = .yes ∧
      e.sameSubject check_b260650b176f_23.subject = .yes ∧ stageFact check_b260650b176f_23 e = .yes ∧
      e.occurrence check_b260650b176f_23.action = .yes :=
  positive_iff check_b260650b176f_23 e
example : tests check_b260650b176f_23 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第三十九条（节选）　被救助人拒绝支付的，管委会可以依法追偿。
触发事实下的可选路径记录
-/
def check_d24f97614274_39 : Rule :=
  ⟨"被救助人拒绝支付的", "管委会", "依法追偿", .condition, .option⟩
theorem rule_d24f97614274_39 (e : Evidence) :
    review check_d24f97614274_39 e = .selected ↔ e.scope = .yes ∧ e.facts check_d24f97614274_39.condition = .yes ∧
      e.sameSubject check_d24f97614274_39.subject = .yes ∧ stageFact check_d24f97614274_39 e = .yes ∧
      e.occurrence check_d24f97614274_39.action = .yes :=
  positive_iff check_d24f97614274_39 e
example : tests check_d24f97614274_39 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
