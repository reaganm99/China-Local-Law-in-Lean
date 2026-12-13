import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第二十四条（节选）　机关、团体和事业单位违反本条例规定的，由县级以上人民政府民族宗教事务委员会（民族语言文字工作委员会）责令其限期改正；逾期未改正的，予以通报批评，并依法追究其主管责任人和直接责任人的责任。
责令事项及前提核对
-/
def check_31e098dac39d_24 : Rule :=
  ⟨"机关、团体和事业单位违反本条例规定的", "由县级以上人民政府民族宗教事务委员会（民族语言文字工作委员会）责令其限期改正", .rectify⟩
theorem rule_31e098dac39d_24 (e : Evidence) :
    inspectCase check_31e098dac39d_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31e098dac39d_24.situation = .yes ∧ e.responseScope check_31e098dac39d_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31e098dac39d_24.branch e = .yes ∧
    e.record check_31e098dac39d_24.branch check_31e098dac39d_24.response = .yes :=
  documented_iff check_31e098dac39d_24 e
example : tests check_31e098dac39d_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
