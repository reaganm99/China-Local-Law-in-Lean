import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第四十八条（节选）　违反本条例第十八条规定，未经批准设置大型户外广告设施的，由城市管理执法部门依照本条例第四十五条第一款、第二款规定处罚。
处罚条件及认定核对
-/
def check_61f000019b6e_48 : Rule :=
  ⟨"违反本条例第十八条规定，未经批准设置大型户外广告设施的", "由城市管理执法部门依照本条例第四十五条第一款、第二款规定处罚", .impose⟩
theorem rule_61f000019b6e_48 (e : Evidence) :
    inspectCase check_61f000019b6e_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_61f000019b6e_48.situation = .yes ∧ e.responseScope check_61f000019b6e_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_61f000019b6e_48.branch e = .yes ∧
    e.record check_61f000019b6e_48.branch check_61f000019b6e_48.response = .yes :=
  documented_iff check_61f000019b6e_48 e
example : tests check_61f000019b6e_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
