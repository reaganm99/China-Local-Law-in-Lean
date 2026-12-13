import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第三十六条（节选）　推行工程建设项目分级分类管理，在确保安全的前提下，对社会投资的小型低风险项目实行简易审批，企业取得用地、满足开工条件并符合审批要求的，有关部门可以发放相关证书，项目即可开工。
触发事实下的可选路径记录
-/
def check_6933ba02e798_36 : Rule :=
  ⟨"推行工程建设项目分级分类管理，在确保安全的前提下，对社会投资的小型低风险项目实行简易审批，企业取得用地、满足开工条件并符合审批要求的", "有关部门", "发放相关证书，项目即可开工", .condition, .option⟩
theorem rule_6933ba02e798_36 (e : Evidence) :
    review check_6933ba02e798_36 e = .selected ↔ e.scope = .yes ∧ e.facts check_6933ba02e798_36.condition = .yes ∧
      e.sameSubject check_6933ba02e798_36.subject = .yes ∧ stageFact check_6933ba02e798_36 e = .yes ∧
      e.occurrence check_6933ba02e798_36.action = .yes :=
  positive_iff check_6933ba02e798_36 e
example : tests check_6933ba02e798_36 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
