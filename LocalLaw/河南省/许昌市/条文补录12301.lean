import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第二十七条（节选）　未改变规划条件转让国有建设用地使用权的，受让方应当持原国有建设用地使用权出让合同、国有建设用地使用权证、转让合同、原建设用地规划许可证、原建设工程规划许可证等证明材料，到原审批部门办理许可证变更手续。
触发事实下的义务记录
-/
def check_751fefcb07a5_27 : Rule :=
  ⟨"未改变规划条件转让国有建设用地使用权的", "受让方", "持原国有建设用地使用权出让合同、国有建设用地使用权证、转让合同、原建设用地规划许可证、原建设工程规划许可证等证明材料，到原审批部门办理许可证变更手续", .condition, .duty⟩
theorem rule_751fefcb07a5_27 (e : Evidence) :
    review check_751fefcb07a5_27 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_751fefcb07a5_27.condition = .yes ∧
      e.sameSubject check_751fefcb07a5_27.subject = .yes ∧ stageFact check_751fefcb07a5_27 e = .yes ∧
      e.occurrence check_751fefcb07a5_27.action = .yes :=
  positive_iff check_751fefcb07a5_27 e
example : tests check_751fefcb07a5_27 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第二十一条（节选）　未达到上述标准的，在确保供热设施安全运行的前提下，供用热双方对供热温度、供热时间等供热事项达成协议后，热经营企业可以供热。
后续时点下的可选路径记录
-/
def check_c1de39ad20a4_21 : Rule :=
  ⟨"未达到上述标准的，在确保供热设施安全运行的前提下，供用热双方对供热温度、供热时间等供热事项达成协议后", "热经营企业", "供热", .after, .option⟩
theorem rule_c1de39ad20a4_21 (e : Evidence) :
    review check_c1de39ad20a4_21 e = .selected ↔ e.scope = .yes ∧ e.facts check_c1de39ad20a4_21.condition = .yes ∧
      e.sameSubject check_c1de39ad20a4_21.subject = .yes ∧ stageFact check_c1de39ad20a4_21 e = .yes ∧
      e.occurrence check_c1de39ad20a4_21.action = .yes :=
  positive_iff check_c1de39ad20a4_21 e
example : tests check_c1de39ad20a4_21 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .otherStage, .selected] := by rfl

end LocalLaw.Supplement
