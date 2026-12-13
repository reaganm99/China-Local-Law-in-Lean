import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第三十七条（节选）　业主大会、业主委员会作出的决定违反法律、法规的，县级市（区）物业管理主管部门或者街道办镇政府应当责令限期改正或者撤销其决定，并通告全体业主。
责令事项及前提核对
-/
def check_d7f796a17a9e_37 : Rule :=
  ⟨"业主大会、业主委员会作出的决定违反法律、法规的", "县级市（区）物业管理主管部门或者街道办镇政府应当责令限期改正或者撤销其决定，并通告全体业主", .rectify⟩
theorem rule_d7f796a17a9e_37 (e : Evidence) :
    inspectCase check_d7f796a17a9e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d7f796a17a9e_37.situation = .yes ∧ e.responseScope check_d7f796a17a9e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d7f796a17a9e_37.branch e = .yes ∧
    e.record check_d7f796a17a9e_37.branch check_d7f796a17a9e_37.response = .yes :=
  documented_iff check_d7f796a17a9e_37 e
example : tests check_d7f796a17a9e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第七十六条（节选）　（二）违反本条例第十八条规定，未按照要求报送筹备首次业主大会会议所需资料的，处五万元以上十万元以下罚款。
处罚条件及认定核对
-/
def check_d7f796a17a9e_76 : Rule :=
  ⟨"（二）违反本条例第十八条规定，未按照要求报送筹备首次业主大会会议所需资料的", "处五万元以上十万元以下罚款", .impose⟩
theorem rule_d7f796a17a9e_76 (e : Evidence) :
    inspectCase check_d7f796a17a9e_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d7f796a17a9e_76.situation = .yes ∧ e.responseScope check_d7f796a17a9e_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d7f796a17a9e_76.branch e = .yes ∧
    e.record check_d7f796a17a9e_76.branch check_d7f796a17a9e_76.response = .yes :=
  documented_iff check_d7f796a17a9e_76 e
example : tests check_d7f796a17a9e_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第三十六条（节选）　违反本条例第十八条、第十九条规定，在山体保护控制线内，破坏山体植被，以开荒、烧荒方式种植农作物，擅自新建、改建、扩建建（构）筑物，倾倒、堆放、填埋废弃物的，依照法律、法规的规定处罚。
处理依据转引核对
-/
def check_f497d4000a5c_36 : Rule :=
  ⟨"违反本条例第十八条、第十九条规定，在山体保护控制线内，破坏山体植被，以开荒、烧荒方式种植农作物，擅自新建、改建、扩建建（构）筑物，倾倒、堆放、填埋废弃物的", "依照法律、法规的规定处罚", .refer⟩
theorem rule_f497d4000a5c_36 (e : Evidence) :
    inspectCase check_f497d4000a5c_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f497d4000a5c_36.situation = .yes ∧ e.responseScope check_f497d4000a5c_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f497d4000a5c_36.branch e = .yes ∧
    e.record check_f497d4000a5c_36.branch check_f497d4000a5c_36.response = .yes :=
  documented_iff check_f497d4000a5c_36 e
example : tests check_f497d4000a5c_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
