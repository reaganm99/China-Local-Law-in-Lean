import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第二十七条（节选）　违反本条例第十二条第三款规定，在禁牧、休牧的草原上放牧的，由州、县林业和草原行政主管部门给予警告，并处以每只羊单位十元以上三十元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d4116681597b_27 : Rule :=
  ⟨"违反本条例第十二条第三款规定，在禁牧、休牧的草原上放牧的", "由州、县林业和草原行政主管部门给予警告，并处以每只羊单位十元以上三十元以下的罚款", .impose⟩
theorem rule_d4116681597b_27 (e : Evidence) :
    inspectCase check_d4116681597b_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4116681597b_27.situation = .yes ∧ e.responseScope check_d4116681597b_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4116681597b_27.branch e = .yes ∧
    e.record check_d4116681597b_27.branch check_d4116681597b_27.response = .yes :=
  documented_iff check_d4116681597b_27 e
example : tests check_d4116681597b_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
