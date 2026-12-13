import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第四十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_74345f4028a3_40 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_74345f4028a3_40 (e : Evidence) :
    inspectCase check_74345f4028a3_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_74345f4028a3_40.situation = .yes ∧ e.responseScope check_74345f4028a3_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_74345f4028a3_40.branch e = .yes ∧
    e.record check_74345f4028a3_40.branch check_74345f4028a3_40.response = .yes :=
  documented_iff check_74345f4028a3_40 e
example : tests check_74345f4028a3_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
