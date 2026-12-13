import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第十四条（节选）　房屋所有权人在房屋租赁期限内将房屋所有权转让给他人的，房屋受让人应当继续履行原租赁合同。
触发事实下的义务记录
-/
def check_43c3ff0b4ddb_14 : Rule :=
  ⟨"房屋所有权人在房屋租赁期限内将房屋所有权转让给他人的", "房屋受让人", "继续履行原租赁合同", .condition, .duty⟩
theorem rule_43c3ff0b4ddb_14 (e : Evidence) :
    review check_43c3ff0b4ddb_14 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_43c3ff0b4ddb_14.condition = .yes ∧
      e.sameSubject check_43c3ff0b4ddb_14.subject = .yes ∧ stageFact check_43c3ff0b4ddb_14 e = .yes ∧
      e.occurrence check_43c3ff0b4ddb_14.action = .yes :=
  positive_iff check_43c3ff0b4ddb_14 e
example : tests check_43c3ff0b4ddb_14 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第十二条（节选）　非建筑物所有权人对建筑物实施装饰装修的，应当征得建筑物所有权人同意。
触发事实下的义务记录
-/
def check_f4013dba9c85_12 : Rule :=
  ⟨"非建筑物所有权人对建筑物实施装饰装修的", "", "征得建筑物所有权人同意", .condition, .duty⟩
theorem rule_f4013dba9c85_12 (e : Evidence) :
    review check_f4013dba9c85_12 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_f4013dba9c85_12.condition = .yes ∧
      e.sameSubject check_f4013dba9c85_12.subject = .yes ∧ stageFact check_f4013dba9c85_12 e = .yes ∧
      e.occurrence check_f4013dba9c85_12.action = .yes :=
  positive_iff check_f4013dba9c85_12 e
example : tests check_f4013dba9c85_12 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
