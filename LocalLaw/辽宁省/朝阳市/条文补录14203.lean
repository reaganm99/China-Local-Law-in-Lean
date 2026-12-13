import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第三十一条（节选）　因工程建设确需改建、拆除、迁移供热设施的，施工单位应当与供热单位协商确定方案后方可实施。
触发事实下的义务记录
-/
def check_61d3247671f5_31 : Rule :=
  ⟨"因工程建设确需改建、拆除、迁移供热设施的", "施工单位", "与供热单位协商确定方案后方可实施", .condition, .duty⟩
theorem rule_61d3247671f5_31 (e : Evidence) :
    review check_61d3247671f5_31 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_61d3247671f5_31.condition = .yes ∧
      e.sameSubject check_61d3247671f5_31.subject = .yes ∧ stageFact check_61d3247671f5_31 e = .yes ∧
      e.occurrence check_61d3247671f5_31.action = .yes :=
  positive_iff check_61d3247671f5_31 e
example : tests check_61d3247671f5_31 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
