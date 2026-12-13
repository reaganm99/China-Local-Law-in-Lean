import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第四十六条（节选）　物业所有权发生转移时，业主应当与物业服务企业结清物业费。
办理场合下的义务记录
-/
def check_2af68e9d832a_46 : Rule :=
  ⟨"物业所有权发生转移时", "业主", "与物业服务企业结清物业费", .during, .duty⟩
theorem rule_2af68e9d832a_46 (e : Evidence) :
    review check_2af68e9d832a_46 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_2af68e9d832a_46.condition = .yes ∧
      e.sameSubject check_2af68e9d832a_46.subject = .yes ∧ stageFact check_2af68e9d832a_46 e = .yes ∧
      e.occurrence check_2af68e9d832a_46.action = .yes :=
  positive_iff check_2af68e9d832a_46 e
example : tests check_2af68e9d832a_46 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

end LocalLaw.Supplement
