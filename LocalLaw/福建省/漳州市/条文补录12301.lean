import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第二十五条（节选）　任何单位和个人有权对海绵城市建设和管理活动进行监督，发现危害或者损坏海绵城市设施行为的，可以依法向有关部门投诉和举报。
触发事实下的可选路径记录
-/
def check_643663e2c9d1_25 : Rule :=
  ⟨"任何单位和个人有权对海绵城市建设和管理活动进行监督，发现危害或者损坏海绵城市设施行为的", "", "依法向有关部门投诉和举报", .condition, .option⟩
theorem rule_643663e2c9d1_25 (e : Evidence) :
    review check_643663e2c9d1_25 e = .selected ↔ e.scope = .yes ∧ e.facts check_643663e2c9d1_25.condition = .yes ∧
      e.sameSubject check_643663e2c9d1_25.subject = .yes ∧ stageFact check_643663e2c9d1_25 e = .yes ∧
      e.occurrence check_643663e2c9d1_25.action = .yes :=
  positive_iff check_643663e2c9d1_25 e
example : tests check_643663e2c9d1_25 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
