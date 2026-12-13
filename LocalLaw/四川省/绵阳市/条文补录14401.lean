import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第四十四条（节选）　违反本条例第二十六条第二款规定，未经批准对历史建筑进行外部修缮装饰、添加设施或者改变历史建筑使用性质的，由市、县（市）人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_08d775fd3901_44 : Rule :=
  ⟨"违反本条例第二十六条第二款规定，未经批准对历史建筑进行外部修缮装饰、添加设施或者改变历史建筑使用性质的", "由市、县（市）人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_08d775fd3901_44 (e : Evidence) :
    inspectCase check_08d775fd3901_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08d775fd3901_44.situation = .yes ∧ e.responseScope check_08d775fd3901_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08d775fd3901_44.branch e = .yes ∧
    e.record check_08d775fd3901_44.branch check_08d775fd3901_44.response = .yes :=
  documented_iff check_08d775fd3901_44 e
example : tests check_08d775fd3901_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
