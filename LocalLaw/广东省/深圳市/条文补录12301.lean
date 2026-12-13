import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第二十六条（节选）　市人大常委会任命的国家机关工作人员，其所在工作机构因职能调整或者合并、拆分等原因重新组建，需要继续担任重新组建的机构负责人的，应当重新提请任命。
触发事实下的义务记录
-/
def check_35651e14deb9_26 : Rule :=
  ⟨"市人大常委会任命的国家机关工作人员，其所在工作机构因职能调整或者合并、拆分等原因重新组建，需要继续担任重新组建的机构负责人的", "", "重新提请任命", .condition, .duty⟩
theorem rule_35651e14deb9_26 (e : Evidence) :
    review check_35651e14deb9_26 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_35651e14deb9_26.condition = .yes ∧
      e.sameSubject check_35651e14deb9_26.subject = .yes ∧ stageFact check_35651e14deb9_26 e = .yes ∧
      e.occurrence check_35651e14deb9_26.action = .yes :=
  positive_iff check_35651e14deb9_26 e
example : tests check_35651e14deb9_26 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第二十条（节选）　存在质量问题确需拆除或者改建的，应当委托专业机构进行评估和论证，并报市规划、国土房产和主管部门审批。
触发事实下的义务记录
-/
def check_520bbccb31f3_20 : Rule :=
  ⟨"存在质量问题确需拆除或者改建的", "", "委托专业机构进行评估和论证，并报市规划、国土房产和主管部门审批", .condition, .duty⟩
theorem rule_520bbccb31f3_20 (e : Evidence) :
    review check_520bbccb31f3_20 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_520bbccb31f3_20.condition = .yes ∧
      e.sameSubject check_520bbccb31f3_20.subject = .yes ∧ stageFact check_520bbccb31f3_20 e = .yes ∧
      e.occurrence check_520bbccb31f3_20.action = .yes :=
  positive_iff check_520bbccb31f3_20 e
example : tests check_520bbccb31f3_20 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
