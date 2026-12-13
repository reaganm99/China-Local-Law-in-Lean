import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_1ac4fad5f85f_47 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_1ac4fad5f85f_47 (e : Evidence) :
    inspectCase check_1ac4fad5f85f_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ac4fad5f85f_47.situation = .yes ∧ e.responseScope check_1ac4fad5f85f_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ac4fad5f85f_47.branch e = .yes ∧
    e.record check_1ac4fad5f85f_47.branch check_1ac4fad5f85f_47.response = .yes :=
  documented_iff check_1ac4fad5f85f_47 e
example : tests check_1ac4fad5f85f_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_c31caf11170d_22 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_c31caf11170d_22 (e : Evidence) :
    inspectCase check_c31caf11170d_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c31caf11170d_22.situation = .yes ∧ e.responseScope check_c31caf11170d_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c31caf11170d_22.branch e = .yes ∧
    e.record check_c31caf11170d_22.branch check_c31caf11170d_22.response = .yes :=
  documented_iff check_c31caf11170d_22 e
example : tests check_c31caf11170d_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第二十三条（节选）　州、县（市）人民政府及其有关部门违反本条例规定，在履行相关职责中有玩忽职守、滥用职权、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_c31caf11170d_23 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门违反本条例规定，在履行相关职责中有玩忽职守、滥用职权、徇私舞弊行为的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_c31caf11170d_23 (e : Evidence) :
    inspectCase check_c31caf11170d_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c31caf11170d_23.situation = .yes ∧ e.responseScope check_c31caf11170d_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c31caf11170d_23.branch e = .yes ∧
    e.record check_c31caf11170d_23.branch check_c31caf11170d_23.response = .yes :=
  documented_iff check_c31caf11170d_23 e
example : tests check_c31caf11170d_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
