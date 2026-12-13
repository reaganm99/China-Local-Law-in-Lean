import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第四十三条（节选）　业主或者业主大会决定对物业实施自行管理的，应当制定自行管理方案，明确管理的事项、标准、费用和期限等内容，并将有关自行管理情况定期在住宅小区内显著位置公示，同时告知街道办事处、乡镇人民政府。
触发事实下的义务记录
-/
def check_25c00395baee_43 : Rule :=
  ⟨"业主或者业主大会决定对物业实施自行管理的", "", "制定自行管理方案，明确管理的事项、标准、费用和期限等内容，并将有关自行管理情况定期在住宅小区内显著位置公示，同时告知街道办事处、乡镇人民政府", .condition, .duty⟩
theorem rule_25c00395baee_43 (e : Evidence) :
    review check_25c00395baee_43 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_25c00395baee_43.condition = .yes ∧
      e.sameSubject check_25c00395baee_43.subject = .yes ∧ stageFact check_25c00395baee_43 e = .yes ∧
      e.occurrence check_25c00395baee_43.action = .yes :=
  positive_iff check_25c00395baee_43 e
example : tests check_25c00395baee_43 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
