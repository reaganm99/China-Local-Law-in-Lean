import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第五十三条（节选）　有本条例第五十一条第三、五、六项、第五十二条第六、七项行为之一，情节严重的，城市供水行政主管部门报经市人民政府批准后，可以停止供水。
后续时点下的可选路径记录
-/
def check_0d59ff57251f_53 : Rule :=
  ⟨"有本条例第五十一条第三、五、六项、第五十二条第六、七项行为之一，情节严重的，城市供水行政主管部门报经市人民政府批准后", "", "停止供水", .after, .option⟩
theorem rule_0d59ff57251f_53 (e : Evidence) :
    review check_0d59ff57251f_53 e = .selected ↔ e.scope = .yes ∧ e.facts check_0d59ff57251f_53.condition = .yes ∧
      e.sameSubject check_0d59ff57251f_53.subject = .yes ∧ stageFact check_0d59ff57251f_53 e = .yes ∧
      e.occurrence check_0d59ff57251f_53.action = .yes :=
  positive_iff check_0d59ff57251f_53 e
example : tests check_0d59ff57251f_53 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .otherStage, .selected] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第七十条（节选）　工程决（结）算金额超出预算金额百分之十以上的，超出部分应当按照有关规定重新申报。
触发事实下的义务记录
-/
def check_2b7f3803d975_70 : Rule :=
  ⟨"工程决（结）算金额超出预算金额百分之十以上的", "超出部分", "按照有关规定重新申报", .condition, .duty⟩
theorem rule_2b7f3803d975_70 (e : Evidence) :
    review check_2b7f3803d975_70 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_2b7f3803d975_70.condition = .yes ∧
      e.sameSubject check_2b7f3803d975_70.subject = .yes ∧ stageFact check_2b7f3803d975_70 e = .yes ∧
      e.occurrence check_2b7f3803d975_70.action = .yes :=
  positive_iff check_2b7f3803d975_70 e
example : tests check_2b7f3803d975_70 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
