import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第四十八条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_75c11ec3df8f_48 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_75c11ec3df8f_48 (e : Evidence) :
    inspectCase check_75c11ec3df8f_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75c11ec3df8f_48.situation = .yes ∧ e.responseScope check_75c11ec3df8f_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75c11ec3df8f_48.branch e = .yes ∧
    e.record check_75c11ec3df8f_48.branch check_75c11ec3df8f_48.response = .yes :=
  documented_iff check_75c11ec3df8f_48 e
example : tests check_75c11ec3df8f_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
