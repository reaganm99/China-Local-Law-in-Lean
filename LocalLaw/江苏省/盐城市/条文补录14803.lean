import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第三十二条（节选）　机动车进入停车场，遇有停车位已满无法进入时，不得占道等候。
办理场合下的禁令记录
-/
def check_03b784ddc9c4_32 : Rule :=
  ⟨"机动车进入停车场，遇有停车位已满无法进入时", "", "占道等候", .during, .ban⟩
theorem rule_03b784ddc9c4_32 (e : Evidence) :
    review check_03b784ddc9c4_32 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_03b784ddc9c4_32.condition = .yes ∧
      e.sameSubject check_03b784ddc9c4_32.subject = .yes ∧ stageFact check_03b784ddc9c4_32 e = .yes ∧
      e.occurrence check_03b784ddc9c4_32.action = .yes :=
  positive_iff check_03b784ddc9c4_32 e
example : tests check_03b784ddc9c4_32 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .otherStage, .prohibitedAct, .otherStage] := by rfl

end LocalLaw.Supplement
