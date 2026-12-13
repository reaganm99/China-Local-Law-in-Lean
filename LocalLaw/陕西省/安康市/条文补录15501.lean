import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第二十一条（节选）　违反本规定，拒不执行人民政府发布的紧急情况转移避险决定、命令或者不配合其依法采取的必要措施，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》给予处罚；
明示条件分句·处罚条件及认定核对
-/
def check_4936727d4114_21 : Rule :=
  ⟨"违反本规定，拒不执行人民政府发布的紧急情况转移避险决定、命令或者不配合其依法采取的必要措施，构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》给予处罚", .impose⟩
theorem rule_4936727d4114_21 (e : Evidence) :
    inspectCase check_4936727d4114_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4936727d4114_21.situation = .yes ∧ e.responseScope check_4936727d4114_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4936727d4114_21.branch e = .yes ∧
    e.record check_4936727d4114_21.branch check_4936727d4114_21.response = .yes :=
  documented_iff check_4936727d4114_21 e
example : tests check_4936727d4114_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第四十一条（节选）　违反本条例相关规定，新建、改建、扩建公共建筑、商业街区、居住区、大中型建筑等建设项目，未按规定配建、增建停车场的，经市、县（市、区）自然资源部门认定，由城市管理部门按照有关法律法规处罚，并责令其补建。
明示条件分句·处罚条件及认定核对
-/
def check_70263bde4585_41 : Rule :=
  ⟨"违反本条例相关规定，新建、改建、扩建公共建筑、商业街区、居住区、大中型建筑等建设项目，未按规定配建、增建停车场的", "经市、县（市、区）自然资源部门认定，由城市管理部门按照有关法律法规处罚，并责令其补建", .impose⟩
theorem rule_70263bde4585_41 (e : Evidence) :
    inspectCase check_70263bde4585_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_70263bde4585_41.situation = .yes ∧ e.responseScope check_70263bde4585_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_70263bde4585_41.branch e = .yes ∧
    e.record check_70263bde4585_41.branch check_70263bde4585_41.response = .yes :=
  documented_iff check_70263bde4585_41 e
example : tests check_70263bde4585_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
