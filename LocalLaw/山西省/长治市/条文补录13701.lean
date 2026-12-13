import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第四十三条（节选）　违反本条例规定，擅自在城市功能照明设施上接用电源、盗窃电能的，依照《中华人民共和国电力法》的规定追究法律责任。
处理依据转引核对
-/
def check_d4a65dce4aa6_43 : Rule :=
  ⟨"违反本条例规定，擅自在城市功能照明设施上接用电源、盗窃电能的", "依照《中华人民共和国电力法》的规定追究法律责任", .refer⟩
theorem rule_d4a65dce4aa6_43 (e : Evidence) :
    inspectCase check_d4a65dce4aa6_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4a65dce4aa6_43.situation = .yes ∧ e.responseScope check_d4a65dce4aa6_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4a65dce4aa6_43.branch e = .yes ∧
    e.record check_d4a65dce4aa6_43.branch check_d4a65dce4aa6_43.response = .yes :=
  documented_iff check_d4a65dce4aa6_43 e
example : tests check_d4a65dce4aa6_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
