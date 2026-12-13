import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第五十七条（节选）　设计、施工、监理以及物业服务等相关单位违反本条例规定的，由城乡规划主管部门或者行使相对集中行政处罚权的部门责令停止违法行为，并移交有管辖权的部门依法予以处罚。
责令事项及前提核对
-/
def check_57c46b0142f8_57 : Rule :=
  ⟨"设计、施工、监理以及物业服务等相关单位违反本条例规定的", "由城乡规划主管部门或者行使相对集中行政处罚权的部门责令停止违法行为，并移交有管辖权的部门依法予以处罚", .rectify⟩
theorem rule_57c46b0142f8_57 (e : Evidence) :
    inspectCase check_57c46b0142f8_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57c46b0142f8_57.situation = .yes ∧ e.responseScope check_57c46b0142f8_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57c46b0142f8_57.branch e = .yes ∧
    e.record check_57c46b0142f8_57.branch check_57c46b0142f8_57.response = .yes :=
  documented_iff check_57c46b0142f8_57 e
example : tests check_57c46b0142f8_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
