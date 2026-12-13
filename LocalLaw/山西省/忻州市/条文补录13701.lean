import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第十二条（节选）　造成五台山风景名胜区生态环境损害的组织或者个人，应当按照国家规定的要求和范围，承担生态环境损害赔偿责任。
处理依据转引核对
-/
def check_0862ef7bf1b2_12 : Rule :=
  ⟨"造成五台山风景名胜区生态环境损害的组织或者个人", "应当按照国家规定的要求和范围，承担生态环境损害赔偿责任", .refer⟩
theorem rule_0862ef7bf1b2_12 (e : Evidence) :
    inspectCase check_0862ef7bf1b2_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0862ef7bf1b2_12.situation = .yes ∧ e.responseScope check_0862ef7bf1b2_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0862ef7bf1b2_12.branch e = .yes ∧
    e.record check_0862ef7bf1b2_12.branch check_0862ef7bf1b2_12.response = .yes :=
  documented_iff check_0862ef7bf1b2_12 e
example : tests check_0862ef7bf1b2_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第二十七条（节选）　违反本条例规定，擅自利用道路路内停车泊位收取费用的，责令限期改正；拒不改正的，按每个停车位对个人处二百元、单位处五百元罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_e15bc0ea569d_27 : Rule :=
  ⟨"违反本条例规定，擅自利用道路路内停车泊位收取费用的", "责令限期改正", .rectify⟩
theorem rule_e15bc0ea569d_27 (e : Evidence) :
    inspectCase check_e15bc0ea569d_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e15bc0ea569d_27.situation = .yes ∧ e.responseScope check_e15bc0ea569d_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e15bc0ea569d_27.branch e = .yes ∧
    e.record check_e15bc0ea569d_27.branch check_e15bc0ea569d_27.response = .yes :=
  documented_iff check_e15bc0ea569d_27 e
example : tests check_e15bc0ea569d_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
