import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第二十八条（节选）　违反本条例规定，县级以上人民政府有关主管部门、执法部门及其工作人员未履行或者未正确履行生活垃圾管理职责的，由本级人民政府、上级主管部门或者监察机关责令改正并通报批评；情节严重的，对负有责任的主管人员和其他直接责任人员，依法给予处分；涉嫌犯罪的，依法移送司法机关追究刑事责任。
责令事项及前提核对
-/
def check_1710a407b6c0_28 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府有关主管部门、执法部门及其工作人员未履行或者未正确履行生活垃圾管理职责的", "由本级人民政府、上级主管部门或者监察机关责令改正并通报批评", .rectify⟩
theorem rule_1710a407b6c0_28 (e : Evidence) :
    inspectCase check_1710a407b6c0_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1710a407b6c0_28.situation = .yes ∧ e.responseScope check_1710a407b6c0_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1710a407b6c0_28.branch e = .yes ∧
    e.record check_1710a407b6c0_28.branch check_1710a407b6c0_28.response = .yes :=
  documented_iff check_1710a407b6c0_28 e
example : tests check_1710a407b6c0_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第三十条（节选）　违反本条例规定，未在指定的地点分类投放生活垃圾的，由县级以上人民政府环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处二百元以下的罚款。
责令事项及前提核对
-/
def check_1710a407b6c0_30 : Rule :=
  ⟨"违反本条例规定，未在指定的地点分类投放生活垃圾的", "由县级以上人民政府环境卫生主管部门责令改正", .rectify⟩
theorem rule_1710a407b6c0_30 (e : Evidence) :
    inspectCase check_1710a407b6c0_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1710a407b6c0_30.situation = .yes ∧ e.responseScope check_1710a407b6c0_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1710a407b6c0_30.branch e = .yes ∧
    e.record check_1710a407b6c0_30.branch check_1710a407b6c0_30.response = .yes :=
  documented_iff check_1710a407b6c0_30 e
example : tests check_1710a407b6c0_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第三十一条（节选）　违反本条例规定，施工单位未及时清运工程施工过程中产生的建筑垃圾的，由县级以上人民政府环境卫生主管部门责令限期改正，没收违法所得，并处十万元以上一百万元以下的罚款。
责令事项及前提核对
-/
def check_1710a407b6c0_31 : Rule :=
  ⟨"违反本条例规定，施工单位未及时清运工程施工过程中产生的建筑垃圾的", "由县级以上人民政府环境卫生主管部门责令限期改正，没收违法所得，并处十万元以上一百万元以下的罚款", .rectify⟩
theorem rule_1710a407b6c0_31 (e : Evidence) :
    inspectCase check_1710a407b6c0_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1710a407b6c0_31.situation = .yes ∧ e.responseScope check_1710a407b6c0_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1710a407b6c0_31.branch e = .yes ∧
    e.record check_1710a407b6c0_31.branch check_1710a407b6c0_31.response = .yes :=
  documented_iff check_1710a407b6c0_31 e
example : tests check_1710a407b6c0_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第三十六条（节选）　违反本条例的行为，法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_1710a407b6c0_36 : Rule :=
  ⟨"违反本条例的行为，法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_1710a407b6c0_36 (e : Evidence) :
    inspectCase check_1710a407b6c0_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1710a407b6c0_36.situation = .yes ∧ e.responseScope check_1710a407b6c0_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1710a407b6c0_36.branch e = .yes ∧
    e.record check_1710a407b6c0_36.branch check_1710a407b6c0_36.response = .yes :=
  documented_iff check_1710a407b6c0_36 e
example : tests check_1710a407b6c0_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
