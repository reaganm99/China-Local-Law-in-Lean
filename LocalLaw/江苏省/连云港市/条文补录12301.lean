import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第十二条（节选）　擅自将农贸市场土地使用权、房屋所有权分割转让或者改变用途的，自然资源和规划等相关部门不得办理权属登记。
触发事实下的禁令记录
-/
def check_066b49700ce5_12 : Rule :=
  ⟨"擅自将农贸市场土地使用权、房屋所有权分割转让或者改变用途的", "自然资源和规划等相关部门", "办理权属登记", .condition, .ban⟩
theorem rule_066b49700ce5_12 (e : Evidence) :
    review check_066b49700ce5_12 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_066b49700ce5_12.condition = .yes ∧
      e.sameSubject check_066b49700ce5_12.subject = .yes ∧ stageFact check_066b49700ce5_12 e = .yes ∧
      e.occurrence check_066b49700ce5_12.action = .yes :=
  positive_iff check_066b49700ce5_12 e
example : tests check_066b49700ce5_12 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

end LocalLaw.Supplement
