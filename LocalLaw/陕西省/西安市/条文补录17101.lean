import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第二十三条（节选）　违反第二十条规定，向蔬菜基地及其附近地带倾倒、排放有毒、有害物质和堆放固体废弃物、在蔬菜基地内使用国家禁止使用的农药和其他化学物品，以及用有毒、有害污水、废水灌溉菜田造成菜田污染的，由生态环境主管部门依照有关法律法规的规定处罚；
明列前提下的处理依据转引核对
-/
def check_3b62a3db8c7f_23 : Rule :=
  ⟨"违反第二十条规定，向蔬菜基地及其附近地带倾倒、排放有毒、有害物质和堆放固体废弃物、在蔬菜基地内使用国家禁止使用的农药和其他化学物品，以及用有毒、有害污水、废水灌溉菜田造成菜田污染的", "由生态环境主管部门依照有关法律法规的规定处罚", .refer⟩
theorem rule_3b62a3db8c7f_23 (e : Evidence) :
    inspectCase check_3b62a3db8c7f_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b62a3db8c7f_23.situation = .yes ∧ e.responseScope check_3b62a3db8c7f_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b62a3db8c7f_23.branch e = .yes ∧
    e.record check_3b62a3db8c7f_23.branch check_3b62a3db8c7f_23.response = .yes :=
  documented_iff check_3b62a3db8c7f_23 e
example : tests check_3b62a3db8c7f_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
