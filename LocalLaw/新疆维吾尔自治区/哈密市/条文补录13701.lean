import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第四十九条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_057c25c95265_49 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_057c25c95265_49 (e : Evidence) :
    inspectCase check_057c25c95265_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_057c25c95265_49.situation = .yes ∧ e.responseScope check_057c25c95265_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_057c25c95265_49.branch e = .yes ∧
    e.record check_057c25c95265_49.branch check_057c25c95265_49.response = .yes :=
  documented_iff check_057c25c95265_49 e
example : tests check_057c25c95265_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第二十八条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_982e49a788dd_28 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_982e49a788dd_28 (e : Evidence) :
    inspectCase check_982e49a788dd_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_982e49a788dd_28.situation = .yes ∧ e.responseScope check_982e49a788dd_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_982e49a788dd_28.branch e = .yes ∧
    e.record check_982e49a788dd_28.branch check_982e49a788dd_28.response = .yes :=
  documented_iff check_982e49a788dd_28 e
example : tests check_982e49a788dd_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第四十一条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律、法规执行。
处罚条件及认定核对
-/
def check_6b3f4aedbbce_41 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律、法规执行", .impose⟩
theorem rule_6b3f4aedbbce_41 (e : Evidence) :
    inspectCase check_6b3f4aedbbce_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b3f4aedbbce_41.situation = .yes ∧ e.responseScope check_6b3f4aedbbce_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b3f4aedbbce_41.branch e = .yes ∧
    e.record check_6b3f4aedbbce_41.branch check_6b3f4aedbbce_41.response = .yes :=
  documented_iff check_6b3f4aedbbce_41 e
example : tests check_6b3f4aedbbce_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第三十三条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律、法规执行。
处罚条件及认定核对
-/
def check_794d13e6434f_33 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律、法规执行", .impose⟩
theorem rule_794d13e6434f_33 (e : Evidence) :
    inspectCase check_794d13e6434f_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_794d13e6434f_33.situation = .yes ∧ e.responseScope check_794d13e6434f_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_794d13e6434f_33.branch e = .yes ∧
    e.record check_794d13e6434f_33.branch check_794d13e6434f_33.response = .yes :=
  documented_iff check_794d13e6434f_33 e
example : tests check_794d13e6434f_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第二十八条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律、法规执行。
处罚条件及认定核对
-/
def check_6dfdd79723ff_28 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律、法规执行", .impose⟩
theorem rule_6dfdd79723ff_28 (e : Evidence) :
    inspectCase check_6dfdd79723ff_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6dfdd79723ff_28.situation = .yes ∧ e.responseScope check_6dfdd79723ff_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6dfdd79723ff_28.branch e = .yes ∧
    e.record check_6dfdd79723ff_28.branch check_6dfdd79723ff_28.response = .yes :=
  documented_iff check_6dfdd79723ff_28 e
example : tests check_6dfdd79723ff_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第四十二条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_e74a124d20f1_42 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_e74a124d20f1_42 (e : Evidence) :
    inspectCase check_e74a124d20f1_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e74a124d20f1_42.situation = .yes ∧ e.responseScope check_e74a124d20f1_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e74a124d20f1_42.branch e = .yes ∧
    e.record check_e74a124d20f1_42.branch check_e74a124d20f1_42.response = .yes :=
  documented_iff check_e74a124d20f1_42 e
example : tests check_e74a124d20f1_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
