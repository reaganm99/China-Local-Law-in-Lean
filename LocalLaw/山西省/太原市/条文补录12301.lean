import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第三十一条（节选）　因城市桥梁管理需要，对城市桥梁安全保护范围内和城市桥梁上的设施进行移动、拆除的，设施所有人或者管理人应当配合。
触发事实下的义务记录
-/
def check_51625aff058f_31 : Rule :=
  ⟨"因城市桥梁管理需要，对城市桥梁安全保护范围内和城市桥梁上的设施进行移动、拆除的", "设施所有人或者管理人", "配合", .condition, .duty⟩
theorem rule_51625aff058f_31 (e : Evidence) :
    review check_51625aff058f_31 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_51625aff058f_31.condition = .yes ∧
      e.sameSubject check_51625aff058f_31.subject = .yes ∧ stageFact check_51625aff058f_31 e = .yes ∧
      e.occurrence check_51625aff058f_31.action = .yes :=
  positive_iff check_51625aff058f_31 e
example : tests check_51625aff058f_31 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
