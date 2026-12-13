import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第二十七条（节选）　特种设备安全监督管理部门发现重大违法行为或者存在严重事故隐患的，应当责令有关单位停止违法行为，查封不符合安全技术规范要求或者存在严重事故隐患的电梯，限期整改。
明列前提下的责令事项及前提核对
-/
def check_f9bdb0fbea7b_27 : Rule :=
  ⟨"特种设备安全监督管理部门发现重大违法行为或者存在严重事故隐患的", "应当责令有关单位停止违法行为，查封不符合安全技术规范要求或者存在严重事故隐患的电梯，限期整改", .rectify⟩
theorem rule_f9bdb0fbea7b_27 (e : Evidence) :
    inspectCase check_f9bdb0fbea7b_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9bdb0fbea7b_27.situation = .yes ∧ e.responseScope check_f9bdb0fbea7b_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9bdb0fbea7b_27.branch e = .yes ∧
    e.record check_f9bdb0fbea7b_27.branch check_f9bdb0fbea7b_27.response = .yes :=
  documented_iff check_f9bdb0fbea7b_27 e
example : tests check_f9bdb0fbea7b_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
