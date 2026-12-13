import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第六十一条（节选）　非机动车之间、非机动车与行人之间发生交通事故的，由有过错的一方承担赔偿责任；
明列前提下的追责前提及认定核对
-/
def check_fbea430a187b_61 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故的", "由有过错的一方承担赔偿责任", .liability⟩
theorem rule_fbea430a187b_61 (e : Evidence) :
    inspectCase check_fbea430a187b_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbea430a187b_61.situation = .yes ∧ e.responseScope check_fbea430a187b_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbea430a187b_61.branch e = .yes ∧
    e.record check_fbea430a187b_61.branch check_fbea430a187b_61.response = .yes :=
  documented_iff check_fbea430a187b_61 e
example : tests check_fbea430a187b_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
