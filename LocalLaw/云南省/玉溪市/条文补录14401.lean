import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第三十四条（节选）　违反本条例规定的行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_ebc49b155cab_34 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_ebc49b155cab_34 (e : Evidence) :
    inspectCase check_ebc49b155cab_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ebc49b155cab_34.situation = .yes ∧ e.responseScope check_ebc49b155cab_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ebc49b155cab_34.branch e = .yes ∧
    e.record check_ebc49b155cab_34.branch check_ebc49b155cab_34.response = .yes :=
  documented_iff check_ebc49b155cab_34 e
example : tests check_ebc49b155cab_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第四十三条（节选）　违反本条例规定，在革命遗址保护范围内建设污染革命遗址及其环境的设施的，由生态环境行政部门依照有关法律、法规的规定给予处罚。
处罚条件及认定核对
-/
def check_5db6512e4cd0_43 : Rule :=
  ⟨"违反本条例规定，在革命遗址保护范围内建设污染革命遗址及其环境的设施的", "由生态环境行政部门依照有关法律、法规的规定给予处罚", .impose⟩
theorem rule_5db6512e4cd0_43 (e : Evidence) :
    inspectCase check_5db6512e4cd0_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5db6512e4cd0_43.situation = .yes ∧ e.responseScope check_5db6512e4cd0_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5db6512e4cd0_43.branch e = .yes ∧
    e.record check_5db6512e4cd0_43.branch check_5db6512e4cd0_43.response = .yes :=
  documented_iff check_5db6512e4cd0_43 e
example : tests check_5db6512e4cd0_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
