import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第十一条（节选）　首席代表因故不能参加协商的,可以书面委托企业其他人员代理。
触发事实下的可选路径记录
-/
def check_89b834292f78_11 : Rule :=
  ⟨"首席代表因故不能参加协商的", "", "书面委托企业其他人员代理", .condition, .option⟩
theorem rule_89b834292f78_11 (e : Evidence) :
    review check_89b834292f78_11 e = .selected ↔ e.scope = .yes ∧ e.facts check_89b834292f78_11.condition = .yes ∧
      e.sameSubject check_89b834292f78_11.subject = .yes ∧ stageFact check_89b834292f78_11 e = .yes ∧
      e.occurrence check_89b834292f78_11.action = .yes :=
  positive_iff check_89b834292f78_11 e
example : tests check_89b834292f78_11 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第七条（节选）　残疾人或者监护人申请办理《中华人民共和国残疾人证》（以下简称残疾人证）的，其户籍所在地的县（市、区）残疾人联合会应当依法审批并免费发放。
触发事实下的义务记录
-/
def check_8ff6bb81b949_7 : Rule :=
  ⟨"残疾人或者监护人申请办理《中华人民共和国残疾人证》（以下简称残疾人证）的", "其户籍所在地的县（市、区）残疾人联合会", "依法审批并免费发放", .condition, .duty⟩
theorem rule_8ff6bb81b949_7 (e : Evidence) :
    review check_8ff6bb81b949_7 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_8ff6bb81b949_7.condition = .yes ∧
      e.sameSubject check_8ff6bb81b949_7.subject = .yes ∧ stageFact check_8ff6bb81b949_7 e = .yes ∧
      e.occurrence check_8ff6bb81b949_7.action = .yes :=
  positive_iff check_8ff6bb81b949_7 e
example : tests check_8ff6bb81b949_7 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
