import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第二十七条（节选）　违反本条例第十七条第一项规定，擅自移动、拆除文物保护标志、界桩的，依法承担赔偿责任，由公安机关或者文物主管部门给予警告，可以并处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_249386732b22_27 : Rule :=
  ⟨"违反本条例第十七条第一项规定，擅自移动、拆除文物保护标志、界桩的", "依法承担赔偿责任，由公安机关或者文物主管部门给予警告，可以并处二百元罚款", .impose⟩
theorem rule_249386732b22_27 (e : Evidence) :
    inspectCase check_249386732b22_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_249386732b22_27.situation = .yes ∧ e.responseScope check_249386732b22_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_249386732b22_27.branch e = .yes ∧
    e.record check_249386732b22_27.branch check_249386732b22_27.response = .yes :=
  documented_iff check_249386732b22_27 e
example : tests check_249386732b22_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
