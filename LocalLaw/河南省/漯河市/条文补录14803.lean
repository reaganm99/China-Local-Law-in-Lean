import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第三十一条（节选）　通过出让方式获得的国有土地使用权转让时，受让方应当持原国有土地使用证或者不动产权证书、出让合同、转让合同或者协议、原建设用地规划许可证等材料，向城乡规划主管部门申请办理建设用地规划许可证变更手续。
办理场合下的义务记录
-/
def check_a828623c4362_31 : Rule :=
  ⟨"通过出让方式获得的国有土地使用权转让时", "受让方", "持原国有土地使用证或者不动产权证书、出让合同、转让合同或者协议、原建设用地规划许可证等材料，向城乡规划主管部门申请办理建设用地规划许可证变更手续", .during, .duty⟩
theorem rule_a828623c4362_31 (e : Evidence) :
    review check_a828623c4362_31 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_a828623c4362_31.condition = .yes ∧
      e.sameSubject check_a828623c4362_31.subject = .yes ∧ stageFact check_a828623c4362_31 e = .yes ∧
      e.occurrence check_a828623c4362_31.action = .yes :=
  positive_iff check_a828623c4362_31 e
example : tests check_a828623c4362_31 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

end LocalLaw.Supplement
