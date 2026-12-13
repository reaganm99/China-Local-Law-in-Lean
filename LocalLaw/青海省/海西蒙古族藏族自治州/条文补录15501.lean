import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第五十九条（节选）　违反本条例第十九条、二十条、二十一条、三十八条、三十九条、四十一条规定的，城镇管理主管部门应当予以警告，责令其限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_0a398d4df8c8_59 : Rule :=
  ⟨"违反本条例第十九条、二十条、二十一条、三十八条、三十九条、四十一条规定的", "城镇管理主管部门应当予以警告，责令其限期改正", .impose⟩
theorem rule_0a398d4df8c8_59 (e : Evidence) :
    inspectCase check_0a398d4df8c8_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a398d4df8c8_59.situation = .yes ∧ e.responseScope check_0a398d4df8c8_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a398d4df8c8_59.branch e = .yes ∧
    e.record check_0a398d4df8c8_59.branch check_0a398d4df8c8_59.response = .yes :=
  documented_iff check_0a398d4df8c8_59 e
example : tests check_0a398d4df8c8_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第六十条（节选）　违反本条例第二十五条规定的，住建部门责令其停止违法行为，处以二万元以上十万元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_0a398d4df8c8_60 : Rule :=
  ⟨"违反本条例第二十五条规定的", "住建部门责令其停止违法行为，处以二万元以上十万元以下的罚款", .impose⟩
theorem rule_0a398d4df8c8_60 (e : Evidence) :
    inspectCase check_0a398d4df8c8_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a398d4df8c8_60.situation = .yes ∧ e.responseScope check_0a398d4df8c8_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a398d4df8c8_60.branch e = .yes ∧
    e.record check_0a398d4df8c8_60.branch check_0a398d4df8c8_60.response = .yes :=
  documented_iff check_0a398d4df8c8_60 e
example : tests check_0a398d4df8c8_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第六十三条（节选）　违反本条例第三十三条规定的，城镇管理主管部门责令其停止违法行为，并处五千元以上二万元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_0a398d4df8c8_63 : Rule :=
  ⟨"违反本条例第三十三条规定的", "城镇管理主管部门责令其停止违法行为，并处五千元以上二万元以下的罚款", .impose⟩
theorem rule_0a398d4df8c8_63 (e : Evidence) :
    inspectCase check_0a398d4df8c8_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a398d4df8c8_63.situation = .yes ∧ e.responseScope check_0a398d4df8c8_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a398d4df8c8_63.branch e = .yes ∧
    e.record check_0a398d4df8c8_63.branch check_0a398d4df8c8_63.response = .yes :=
  documented_iff check_0a398d4df8c8_63 e
example : tests check_0a398d4df8c8_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第六十四条（节选）　违反本条例第三十五条规定的，城镇管理主管部门责令其停止违法行为，并处二千元以上二万元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_0a398d4df8c8_64 : Rule :=
  ⟨"违反本条例第三十五条规定的", "城镇管理主管部门责令其停止违法行为，并处二千元以上二万元以下的罚款", .impose⟩
theorem rule_0a398d4df8c8_64 (e : Evidence) :
    inspectCase check_0a398d4df8c8_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a398d4df8c8_64.situation = .yes ∧ e.responseScope check_0a398d4df8c8_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a398d4df8c8_64.branch e = .yes ∧
    e.record check_0a398d4df8c8_64.branch check_0a398d4df8c8_64.response = .yes :=
  documented_iff check_0a398d4df8c8_64 e
example : tests check_0a398d4df8c8_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第六十五条（节选）　违反本条例第三十六条规定，造成建筑施工等噪声污染的，城镇管理主管部门责令改正，处以一万元以上五万元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_0a398d4df8c8_65 : Rule :=
  ⟨"违反本条例第三十六条规定，造成建筑施工等噪声污染的", "城镇管理主管部门责令改正，处以一万元以上五万元以下的罚款", .impose⟩
theorem rule_0a398d4df8c8_65 (e : Evidence) :
    inspectCase check_0a398d4df8c8_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a398d4df8c8_65.situation = .yes ∧ e.responseScope check_0a398d4df8c8_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a398d4df8c8_65.branch e = .yes ∧
    e.record check_0a398d4df8c8_65.branch check_0a398d4df8c8_65.response = .yes :=
  documented_iff check_0a398d4df8c8_65 e
example : tests check_0a398d4df8c8_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
