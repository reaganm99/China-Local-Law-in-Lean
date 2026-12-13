import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8
原文节选
第九条（节选）　违反第八条规定的，由消防救援机构责令改正，处警告或者五百元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_e8c41892c174_9 : Rule :=
  ⟨"违反第八条规定的", "由消防救援机构责令改正，处警告或者五百元以下罚款", .impose⟩
theorem rule_e8c41892c174_9 (e : Evidence) :
    inspectCase check_e8c41892c174_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e8c41892c174_9.situation = .yes ∧ e.responseScope check_e8c41892c174_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e8c41892c174_9.branch e = .yes ∧
    e.record check_e8c41892c174_9.branch check_e8c41892c174_9.response = .yes :=
  documented_iff check_e8c41892c174_9 e
example : tests check_e8c41892c174_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
