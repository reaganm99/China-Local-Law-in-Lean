import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第二十八条（节选）　网格员利用工作便利为自己或者他人谋取不正当利益，或者侵犯单位、个人合法权益的，依法承担相应责任。
明示条件分句·追责前提及认定核对
-/
def check_cec95c5852a0_28 : Rule :=
  ⟨"网格员利用工作便利为自己或者他人谋取不正当利益，或者侵犯单位、个人合法权益的", "依法承担相应责任", .liability⟩
theorem rule_cec95c5852a0_28 (e : Evidence) :
    inspectCase check_cec95c5852a0_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cec95c5852a0_28.situation = .yes ∧ e.responseScope check_cec95c5852a0_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cec95c5852a0_28.branch e = .yes ∧
    e.record check_cec95c5852a0_28.branch check_cec95c5852a0_28.response = .yes :=
  documented_iff check_cec95c5852a0_28 e
example : tests check_cec95c5852a0_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
