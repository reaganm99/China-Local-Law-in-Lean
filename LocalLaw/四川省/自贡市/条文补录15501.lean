import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第二十一条（节选）　违反本条例规定，擅自移动、拆除、涂改、遮挡或者损毁山体保护标识的，由区人民政府城市管理和综合执法主管部门责令限期改正、恢复原状，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_4fb45ad8b517_21 : Rule :=
  ⟨"违反本条例规定，擅自移动、拆除、涂改、遮挡或者损毁山体保护标识的", "由区人民政府城市管理和综合执法主管部门责令限期改正、恢复原状，给予警告", .impose⟩
theorem rule_4fb45ad8b517_21 (e : Evidence) :
    inspectCase check_4fb45ad8b517_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4fb45ad8b517_21.situation = .yes ∧ e.responseScope check_4fb45ad8b517_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4fb45ad8b517_21.branch e = .yes ∧
    e.record check_4fb45ad8b517_21.branch check_4fb45ad8b517_21.response = .yes :=
  documented_iff check_4fb45ad8b517_21 e
example : tests check_4fb45ad8b517_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
