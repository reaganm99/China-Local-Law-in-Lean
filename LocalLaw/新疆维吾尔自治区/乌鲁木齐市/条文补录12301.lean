import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第二十五条（节选）　审批办证事项所依据的法律、法规、规章修改或者废止，或者所依据的客观情况发生重大变化，为了公共利益的需要，行政机关依法变更或者撤回已经生效的审批办证事项，由此给投资者和企业造成财产损失的，行政机关应当依法给予补偿。
触发事实下的义务记录
-/
def check_55bb1cc815a9_25 : Rule :=
  ⟨"审批办证事项所依据的法律、法规、规章修改或者废止，或者所依据的客观情况发生重大变化，为了公共利益的需要，行政机关依法变更或者撤回已经生效的审批办证事项，由此给投资者和企业造成财产损失的", "行政机关", "依法给予补偿", .condition, .duty⟩
theorem rule_55bb1cc815a9_25 (e : Evidence) :
    review check_55bb1cc815a9_25 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_55bb1cc815a9_25.condition = .yes ∧
      e.sameSubject check_55bb1cc815a9_25.subject = .yes ∧ stageFact check_55bb1cc815a9_25 e = .yes ∧
      e.occurrence check_55bb1cc815a9_25.action = .yes :=
  positive_iff check_55bb1cc815a9_25 e
example : tests check_55bb1cc815a9_25 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
