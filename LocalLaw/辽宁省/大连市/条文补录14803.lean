import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第二十五条（节选）　市及区（市）县人民政府有关部门及其工作人员在控制吸烟监管工作中，滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_5201e509f8de_25 : Rule :=
  ⟨"市及区（市）县人民政府有关部门及其工作人员在控制吸烟监管工作中，滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_5201e509f8de_25 (e : Evidence) :
    inspectCase check_5201e509f8de_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5201e509f8de_25.situation = .yes ∧ e.responseScope check_5201e509f8de_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5201e509f8de_25.branch e = .yes ∧
    e.record check_5201e509f8de_25.branch check_5201e509f8de_25.response = .yes :=
  documented_iff check_5201e509f8de_25 e
example : tests check_5201e509f8de_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第四十五条（节选）　违反本条例规定的其它行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_e2dbbb55ca39_45 : Rule :=
  ⟨"违反本条例规定的其它行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_e2dbbb55ca39_45 (e : Evidence) :
    inspectCase check_e2dbbb55ca39_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2dbbb55ca39_45.situation = .yes ∧ e.responseScope check_e2dbbb55ca39_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2dbbb55ca39_45.branch e = .yes ∧
    e.record check_e2dbbb55ca39_45.branch check_e2dbbb55ca39_45.response = .yes :=
  documented_iff check_e2dbbb55ca39_45 e
example : tests check_e2dbbb55ca39_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第四十六条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_fe93f5db987d_46 : Rule :=
  ⟨"违反本条例规定的其他行为，有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_fe93f5db987d_46 (e : Evidence) :
    inspectCase check_fe93f5db987d_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe93f5db987d_46.situation = .yes ∧ e.responseScope check_fe93f5db987d_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe93f5db987d_46.branch e = .yes ∧
    e.record check_fe93f5db987d_46.branch check_fe93f5db987d_46.response = .yes :=
  documented_iff check_fe93f5db987d_46 e
example : tests check_fe93f5db987d_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
