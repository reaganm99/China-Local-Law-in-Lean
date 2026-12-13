import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第四十条（节选）　违反本条例第二十二条第三款规定，擅自停止使用配建、增建的停车位（库）或者将配建、增建的停车位（库）改作他用的，由公安机关交通管理部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_ee8032f9c823_40 : Rule :=
  ⟨"违反本条例第二十二条第三款规定，擅自停止使用配建、增建的停车位（库）或者将配建、增建的停车位（库）改作他用的", "由公安机关交通管理部门责令限期改正", .rectify⟩
theorem rule_ee8032f9c823_40 (e : Evidence) :
    inspectCase check_ee8032f9c823_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee8032f9c823_40.situation = .yes ∧ e.responseScope check_ee8032f9c823_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee8032f9c823_40.branch e = .yes ∧
    e.record check_ee8032f9c823_40.branch check_ee8032f9c823_40.response = .yes :=
  documented_iff check_ee8032f9c823_40 e
example : tests check_ee8032f9c823_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
