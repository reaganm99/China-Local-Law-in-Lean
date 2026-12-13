import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第四十五条（节选）　违反本条例规定，未经州人民政府住房和城乡建设主管部门会同同级文物主管部门批准，擅自拆除历史建筑以外的建筑物、构筑物和其他设施的，由县（市）人民政府住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；
明示条件分句·责令事项及前提核对
-/
def check_2523b0ec3d4b_45 : Rule :=
  ⟨"违反本条例规定，未经州人民政府住房和城乡建设主管部门会同同级文物主管部门批准，擅自拆除历史建筑以外的建筑物、构筑物和其他设施的", "由县（市）人民政府住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_2523b0ec3d4b_45 (e : Evidence) :
    inspectCase check_2523b0ec3d4b_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2523b0ec3d4b_45.situation = .yes ∧ e.responseScope check_2523b0ec3d4b_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2523b0ec3d4b_45.branch e = .yes ∧
    e.record check_2523b0ec3d4b_45.branch check_2523b0ec3d4b_45.response = .yes :=
  documented_iff check_2523b0ec3d4b_45 e
example : tests check_2523b0ec3d4b_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第六十九条（节选）　违反本条例第三十二条规定的，给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_925c3ed63582_69 : Rule :=
  ⟨"违反本条例第三十二条规定的", "给予警告，责令改正", .impose⟩
theorem rule_925c3ed63582_69 (e : Evidence) :
    inspectCase check_925c3ed63582_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_69.situation = .yes ∧ e.responseScope check_925c3ed63582_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_69.branch e = .yes ∧
    e.record check_925c3ed63582_69.branch check_925c3ed63582_69.response = .yes :=
  documented_iff check_925c3ed63582_69 e
example : tests check_925c3ed63582_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第二十四条（节选）　违反本条例规定，对辟为旅游景观的大型嘛呢石堆，未采取安全稳固措施，造成大型嘛呢石堆坍塌造成人身伤害的，依法追究主管人员和其他直接责任人的责任。
明示条件分句·追责前提及认定核对
-/
def check_1d3a9db63382_24 : Rule :=
  ⟨"违反本条例规定，对辟为旅游景观的大型嘛呢石堆，未采取安全稳固措施，造成大型嘛呢石堆坍塌造成人身伤害的", "依法追究主管人员和其他直接责任人的责任", .liability⟩
theorem rule_1d3a9db63382_24 (e : Evidence) :
    inspectCase check_1d3a9db63382_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d3a9db63382_24.situation = .yes ∧ e.responseScope check_1d3a9db63382_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d3a9db63382_24.branch e = .yes ∧
    e.record check_1d3a9db63382_24.branch check_1d3a9db63382_24.response = .yes :=
  documented_iff check_1d3a9db63382_24 e
example : tests check_1d3a9db63382_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
