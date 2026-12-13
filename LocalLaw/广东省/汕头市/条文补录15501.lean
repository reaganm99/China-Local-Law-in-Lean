import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第三十九条（节选）　殡葬服务单位及其工作人员不按规定收费的，由县级以上价格行政主管部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_f739e30f605d_39 : Rule :=
  ⟨"殡葬服务单位及其工作人员不按规定收费的", "由县级以上价格行政主管部门责令改正", .rectify⟩
theorem rule_f739e30f605d_39 (e : Evidence) :
    inspectCase check_f739e30f605d_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f739e30f605d_39.situation = .yes ∧ e.responseScope check_f739e30f605d_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f739e30f605d_39.branch e = .yes ∧
    e.record check_f739e30f605d_39.branch check_f739e30f605d_39.response = .yes :=
  documented_iff check_f739e30f605d_39 e
example : tests check_f739e30f605d_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第三十条（节选）　窃电造成供电设施损坏、停电事故或者导致他人人身伤害、财产损失的，窃电者应当依法承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_a2babab9d3f5_30 : Rule :=
  ⟨"窃电造成供电设施损坏、停电事故或者导致他人人身伤害、财产损失的", "窃电者应当依法承担相应的法律责任", .liability⟩
theorem rule_a2babab9d3f5_30 (e : Evidence) :
    inspectCase check_a2babab9d3f5_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2babab9d3f5_30.situation = .yes ∧ e.responseScope check_a2babab9d3f5_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2babab9d3f5_30.branch e = .yes ∧
    e.record check_a2babab9d3f5_30.branch check_a2babab9d3f5_30.response = .yes :=
  documented_iff check_a2babab9d3f5_30 e
example : tests check_a2babab9d3f5_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
