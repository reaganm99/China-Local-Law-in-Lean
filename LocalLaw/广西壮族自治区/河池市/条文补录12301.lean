import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第十七条（节选）　借用期内造成损坏或者被盗的，借入方应当承担民事责任。
触发事实下的义务记录
-/
def check_f16056c8603f_17 : Rule :=
  ⟨"借用期内造成损坏或者被盗的", "借入方", "承担民事责任", .condition, .duty⟩
theorem rule_f16056c8603f_17 (e : Evidence) :
    review check_f16056c8603f_17 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_f16056c8603f_17.condition = .yes ∧
      e.sameSubject check_f16056c8603f_17.subject = .yes ∧ stageFact check_f16056c8603f_17 e = .yes ∧
      e.occurrence check_f16056c8603f_17.action = .yes :=
  positive_iff check_f16056c8603f_17 e
example : tests check_f16056c8603f_17 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第三十条（节选）　民间传世铜鼓参加展示、展演、交流活动的，举办方应当给予民间传世铜鼓所有权人相应的报酬。
触发事实下的义务记录
-/
def check_f16056c8603f_30 : Rule :=
  ⟨"民间传世铜鼓参加展示、展演、交流活动的", "举办方", "给予民间传世铜鼓所有权人相应的报酬", .condition, .duty⟩
theorem rule_f16056c8603f_30 (e : Evidence) :
    review check_f16056c8603f_30 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_f16056c8603f_30.condition = .yes ∧
      e.sameSubject check_f16056c8603f_30.subject = .yes ∧ stageFact check_f16056c8603f_30 e = .yes ∧
      e.occurrence check_f16056c8603f_30.action = .yes :=
  positive_iff check_f16056c8603f_30 e
example : tests check_f16056c8603f_30 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第二十八条（节选）　已建成的违法建设当事人未在强制拆除公告载明的期限内搬离违法建设内财物的，城市管理主管部门或者乡（镇）人民政府可以在公证机构公证或者无利害关系第三方的见证下，将财物登记造册，另存他处，并通知当事人领取。
触发事实下的可选路径记录
-/
def check_1160d2022599_28 : Rule :=
  ⟨"已建成的违法建设当事人未在强制拆除公告载明的期限内搬离违法建设内财物的", "城市管理主管部门或者乡（镇）人民政府", "在公证机构公证或者无利害关系第三方的见证下，将财物登记造册，另存他处，并通知当事人领取", .condition, .option⟩
theorem rule_1160d2022599_28 (e : Evidence) :
    review check_1160d2022599_28 e = .selected ↔ e.scope = .yes ∧ e.facts check_1160d2022599_28.condition = .yes ∧
      e.sameSubject check_1160d2022599_28.subject = .yes ∧ stageFact check_1160d2022599_28 e = .yes ∧
      e.occurrence check_1160d2022599_28.action = .yes :=
  positive_iff check_1160d2022599_28 e
example : tests check_1160d2022599_28 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
