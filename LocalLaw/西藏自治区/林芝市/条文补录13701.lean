import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第三十四条（节选）　违反本条例第十二条规定，擅自占用生态公益林林地，改变林地用途的，由县级以上人民政府林业和草原主管部门责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用二倍以下的罚款。
责令事项及前提核对
-/
def check_f5e18b26812c_34 : Rule :=
  ⟨"违反本条例第十二条规定，擅自占用生态公益林林地，改变林地用途的", "由县级以上人民政府林业和草原主管部门责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用二倍以下的罚款", .rectify⟩
theorem rule_f5e18b26812c_34 (e : Evidence) :
    inspectCase check_f5e18b26812c_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5e18b26812c_34.situation = .yes ∧ e.responseScope check_f5e18b26812c_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5e18b26812c_34.branch e = .yes ∧
    e.record check_f5e18b26812c_34.branch check_f5e18b26812c_34.response = .yes :=
  documented_iff check_f5e18b26812c_34 e
example : tests check_f5e18b26812c_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第三十六条（节选）　违反生态公益林管理规定，或者因管护不善造成生态公益林破坏及生态功能持续下降的，按照自治区相关规定对责任单位采取适当处罚措施。
处理依据转引核对
-/
def check_f5e18b26812c_36 : Rule :=
  ⟨"违反生态公益林管理规定，或者因管护不善造成生态公益林破坏及生态功能持续下降的", "按照自治区相关规定对责任单位采取适当处罚措施", .refer⟩
theorem rule_f5e18b26812c_36 (e : Evidence) :
    inspectCase check_f5e18b26812c_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5e18b26812c_36.situation = .yes ∧ e.responseScope check_f5e18b26812c_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5e18b26812c_36.branch e = .yes ∧
    e.record check_f5e18b26812c_36.branch check_f5e18b26812c_36.response = .yes :=
  documented_iff check_f5e18b26812c_36 e
example : tests check_f5e18b26812c_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
