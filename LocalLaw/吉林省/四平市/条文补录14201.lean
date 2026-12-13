import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《四平市农田水网条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a
原文节选
第九条（节选）　违反本规定的，由有关机关给予处分；构成犯罪的，依法追究刑事责任；（四）村民无正当理由，拒绝承担村民会议或者村民代表会议作出的筹资筹劳决定。
处分对象及认定核对
-/
def check_ce6e5b1b7f3e_9 : Rule :=
  ⟨"违反本规定的", "由有关机关给予处分", .discipline⟩
theorem rule_ce6e5b1b7f3e_9 (e : Evidence) :
    inspectCase check_ce6e5b1b7f3e_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce6e5b1b7f3e_9.situation = .yes ∧ e.responseScope check_ce6e5b1b7f3e_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce6e5b1b7f3e_9.branch e = .yes ∧
    e.record check_ce6e5b1b7f3e_9.branch check_ce6e5b1b7f3e_9.response = .yes :=
  documented_iff check_ce6e5b1b7f3e_9 e
example : tests check_ce6e5b1b7f3e_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
