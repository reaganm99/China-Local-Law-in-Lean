import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第二十七条（节选）　违反本条例第十六条第二款规定的，由生态环境主管部门责令恢复原状；
明示条件分句·责令事项及前提核对
-/
def check_4911e91e39dc_27 : Rule :=
  ⟨"违反本条例第十六条第二款规定的", "由生态环境主管部门责令恢复原状", .rectify⟩
theorem rule_4911e91e39dc_27 (e : Evidence) :
    inspectCase check_4911e91e39dc_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4911e91e39dc_27.situation = .yes ∧ e.responseScope check_4911e91e39dc_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4911e91e39dc_27.branch e = .yes ∧
    e.record check_4911e91e39dc_27.branch check_4911e91e39dc_27.response = .yes :=
  documented_iff check_4911e91e39dc_27 e
example : tests check_4911e91e39dc_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
