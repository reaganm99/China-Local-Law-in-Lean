import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第四十二条（节选）　违反本条例第三十条规定，开展户外活动制造噪声干扰他人正常生产生活的，由公安机关对组织者给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_7b42560fa6aa_42 : Rule :=
  ⟨"违反本条例第三十条规定，开展户外活动制造噪声干扰他人正常生产生活的", "由公安机关对组织者给予警告", .impose⟩
theorem rule_7b42560fa6aa_42 (e : Evidence) :
    inspectCase check_7b42560fa6aa_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7b42560fa6aa_42.situation = .yes ∧ e.responseScope check_7b42560fa6aa_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7b42560fa6aa_42.branch e = .yes ∧
    e.record check_7b42560fa6aa_42.branch check_7b42560fa6aa_42.response = .yes :=
  documented_iff check_7b42560fa6aa_42 e
example : tests check_7b42560fa6aa_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
