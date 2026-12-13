import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第四十六条（节选）　国家机关及其工作人员在全民健身工作中不依法履行职责，或者有其他滥用职权、徇私舞弊、玩忽职守行为的，由所在单位、主管部门或者上级机关责令改正；对负有责任的领导人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_213cdfb1590b_46 : Rule :=
  ⟨"国家机关及其工作人员在全民健身工作中不依法履行职责，或者有其他滥用职权、徇私舞弊、玩忽职守行为的", "由所在单位、主管部门或者上级机关责令改正", .rectify⟩
theorem rule_213cdfb1590b_46 (e : Evidence) :
    inspectCase check_213cdfb1590b_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_213cdfb1590b_46.situation = .yes ∧ e.responseScope check_213cdfb1590b_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_213cdfb1590b_46.branch e = .yes ∧
    e.record check_213cdfb1590b_46.branch check_213cdfb1590b_46.response = .yes :=
  documented_iff check_213cdfb1590b_46 e
example : tests check_213cdfb1590b_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第三十七条（节选）　（二）违反本条例第二十二条第七项规定取消电梯安全保护功能，影响电梯安全运行的，责令限期改正，处一万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_1fbe2c8d7213_37 : Rule :=
  ⟨"（二）违反本条例第二十二条第七项规定取消电梯安全保护功能，影响电梯安全运行的", "责令限期改正，处一万元以上十万元以下罚款", .rectify⟩
theorem rule_1fbe2c8d7213_37 (e : Evidence) :
    inspectCase check_1fbe2c8d7213_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1fbe2c8d7213_37.situation = .yes ∧ e.responseScope check_1fbe2c8d7213_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1fbe2c8d7213_37.branch e = .yes ∧
    e.record check_1fbe2c8d7213_37.branch check_1fbe2c8d7213_37.response = .yes :=
  documented_iff check_1fbe2c8d7213_37 e
example : tests check_1fbe2c8d7213_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
