import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第三十七条（节选）　违反本条例规定，采伐、移植古枣树的，由市、县（市、区）人民政府林业、城市绿化主管部门责令停止违法行为、采取补救措施，没收违法所得，并依照《古树名木保护条例》有关规定予以处罚。
责令事项及前提核对
-/
def check_44f21b9e8bee_37 : Rule :=
  ⟨"违反本条例规定，采伐、移植古枣树的", "由市、县（市、区）人民政府林业、城市绿化主管部门责令停止违法行为、采取补救措施，没收违法所得，并依照《古树名木保护条例》有关规定予以处罚", .rectify⟩
theorem rule_44f21b9e8bee_37 (e : Evidence) :
    inspectCase check_44f21b9e8bee_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44f21b9e8bee_37.situation = .yes ∧ e.responseScope check_44f21b9e8bee_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44f21b9e8bee_37.branch e = .yes ∧
    e.record check_44f21b9e8bee_37.branch check_44f21b9e8bee_37.response = .yes :=
  documented_iff check_44f21b9e8bee_37 e
example : tests check_44f21b9e8bee_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
