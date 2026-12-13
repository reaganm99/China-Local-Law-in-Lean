import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第四十三条（节选）　省人大常委会会议对国家机关同一职务的人员任免时，应当先对免职人员进行表决，后对任职人员进行表决。
办理场合下的义务记录
-/
def check_9dd387639822_43 : Rule :=
  ⟨"省人大常委会会议对国家机关同一职务的人员任免时", "", "先对免职人员进行表决，后对任职人员进行表决", .during, .duty⟩
theorem rule_9dd387639822_43 (e : Evidence) :
    review check_9dd387639822_43 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_9dd387639822_43.condition = .yes ∧
      e.sameSubject check_9dd387639822_43.subject = .yes ∧ stageFact check_9dd387639822_43 e = .yes ∧
      e.occurrence check_9dd387639822_43.action = .yes :=
  positive_iff check_9dd387639822_43 e
example : tests check_9dd387639822_43 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

end LocalLaw.Supplement
