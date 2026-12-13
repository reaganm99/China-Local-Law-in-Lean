import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第七十四条（节选）　饲养信鸽的，应当遵守体育主管部门的有关规定，并采取措施防止影响市容和环境卫生。
触发事实下的义务记录
-/
def check_20990d653258_74 : Rule :=
  ⟨"饲养信鸽的", "", "遵守体育主管部门的有关规定，并采取措施防止影响市容和环境卫生", .condition, .duty⟩
theorem rule_20990d653258_74 (e : Evidence) :
    review check_20990d653258_74 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_20990d653258_74.condition = .yes ∧
      e.sameSubject check_20990d653258_74.subject = .yes ∧ stageFact check_20990d653258_74 e = .yes ∧
      e.occurrence check_20990d653258_74.action = .yes :=
  positive_iff check_20990d653258_74 e
example : tests check_20990d653258_74 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
