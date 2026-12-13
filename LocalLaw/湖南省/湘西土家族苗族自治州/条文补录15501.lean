import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第二十四条（节选）　有关主管部门及其工作人员不履行职责的，依照有关法律规定承担责任。
明示条件分句·追责前提及认定核对
-/
def check_a95818d1caca_24 : Rule :=
  ⟨"有关主管部门及其工作人员不履行职责的", "依照有关法律规定承担责任", .liability⟩
theorem rule_a95818d1caca_24 (e : Evidence) :
    inspectCase check_a95818d1caca_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a95818d1caca_24.situation = .yes ∧ e.responseScope check_a95818d1caca_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a95818d1caca_24.branch e = .yes ∧
    e.record check_a95818d1caca_24.branch check_a95818d1caca_24.response = .yes :=
  documented_iff check_a95818d1caca_24 e
example : tests check_a95818d1caca_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第二十一条（节选）　妨碍白云山保护区管理人员执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚；
明示条件分句·处罚条件及认定核对
-/
def check_2b25ea31b048_21 : Rule :=
  ⟨"妨碍白云山保护区管理人员执行公务的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚", .impose⟩
theorem rule_2b25ea31b048_21 (e : Evidence) :
    inspectCase check_2b25ea31b048_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b25ea31b048_21.situation = .yes ∧ e.responseScope check_2b25ea31b048_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b25ea31b048_21.branch e = .yes ∧
    e.record check_2b25ea31b048_21.branch check_2b25ea31b048_21.response = .yes :=
  documented_iff check_2b25ea31b048_21 e
example : tests check_2b25ea31b048_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
