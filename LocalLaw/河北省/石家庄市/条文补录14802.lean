import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第三十五条（节选）　机动车进入公共停车场，遇有停车泊位已满无法进入时，不得占道等候。
办理场合下的禁令记录
-/
def check_b966712276a8_35 : Rule :=
  ⟨"机动车进入公共停车场，遇有停车泊位已满无法进入时", "", "占道等候", .during, .ban⟩
theorem rule_b966712276a8_35 (e : Evidence) :
    review check_b966712276a8_35 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_b966712276a8_35.condition = .yes ∧
      e.sameSubject check_b966712276a8_35.subject = .yes ∧ stageFact check_b966712276a8_35 e = .yes ∧
      e.occurrence check_b966712276a8_35.action = .yes :=
  positive_iff check_b966712276a8_35 e
example : tests check_b966712276a8_35 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .pending, .otherStage, .prohibitedAct, .otherStage] := by rfl

end LocalLaw.Supplement
