import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第三十七条（节选）　违反本条例规定，建设项目附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，由城市园林绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施。
责令事项及前提核对
-/
def check_51c709f4ad2e_37 : Rule :=
  ⟨"违反本条例规定，建设项目附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的", "由城市园林绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施", .rectify⟩
theorem rule_51c709f4ad2e_37 (e : Evidence) :
    inspectCase check_51c709f4ad2e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_51c709f4ad2e_37.situation = .yes ∧ e.responseScope check_51c709f4ad2e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_51c709f4ad2e_37.branch e = .yes ∧
    e.record check_51c709f4ad2e_37.branch check_51c709f4ad2e_37.response = .yes :=
  documented_iff check_51c709f4ad2e_37 e
example : tests check_51c709f4ad2e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
