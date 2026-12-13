import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第六十四条（节选）　被征收土地的所有权人、使用权人对征地补偿安置方案、征地补偿安置协议、征地补偿安置决定等前期征地程序不服提起行政复议的，应当依法以作出该行政行为的设区的市、县（市、区）人民政府作为被申请人。
触发事实下的义务记录
-/
def check_c587b7d92cc5_64 : Rule :=
  ⟨"被征收土地的所有权人、使用权人对征地补偿安置方案、征地补偿安置协议、征地补偿安置决定等前期征地程序不服提起行政复议的", "", "依法以作出该行政行为的设区的市、县（市、区）人民政府作为被申请人", .condition, .duty⟩
theorem rule_c587b7d92cc5_64 (e : Evidence) :
    review check_c587b7d92cc5_64 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_c587b7d92cc5_64.condition = .yes ∧
      e.sameSubject check_c587b7d92cc5_64.subject = .yes ∧ stageFact check_c587b7d92cc5_64 e = .yes ∧
      e.occurrence check_c587b7d92cc5_64.action = .yes :=
  positive_iff check_c587b7d92cc5_64 e
example : tests check_c587b7d92cc5_64 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
