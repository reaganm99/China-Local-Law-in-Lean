import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第二十六条（节选）　国家工作人员滥用职权、玩忽职守，损害职工民主权利的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_7cbb41a6faf5_26 : Rule :=
  ⟨"国家工作人员滥用职权、玩忽职守，损害职工民主权利的", "依法给予行政处分", .discipline⟩
theorem rule_7cbb41a6faf5_26 (e : Evidence) :
    inspectCase check_7cbb41a6faf5_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7cbb41a6faf5_26.situation = .yes ∧ e.responseScope check_7cbb41a6faf5_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7cbb41a6faf5_26.branch e = .yes ∧
    e.record check_7cbb41a6faf5_26.branch check_7cbb41a6faf5_26.response = .yes :=
  documented_iff check_7cbb41a6faf5_26 e
example : tests check_7cbb41a6faf5_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第十七条（节选）　负有保护和奖励见义勇为人员职责的部门及其工作人员在工作中弄虚作假、徇私舞弊、玩忽职守、滥用职权的，由主管部门对责任人员给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_2cb6c1df2582_17 : Rule :=
  ⟨"负有保护和奖励见义勇为人员职责的部门及其工作人员在工作中弄虚作假、徇私舞弊、玩忽职守、滥用职权的", "由主管部门对责任人员给予行政处分", .discipline⟩
theorem rule_2cb6c1df2582_17 (e : Evidence) :
    inspectCase check_2cb6c1df2582_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2cb6c1df2582_17.situation = .yes ∧ e.responseScope check_2cb6c1df2582_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2cb6c1df2582_17.branch e = .yes ∧
    e.record check_2cb6c1df2582_17.branch check_2cb6c1df2582_17.response = .yes :=
  documented_iff check_2cb6c1df2582_17 e
example : tests check_2cb6c1df2582_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第二十条（节选）　擅自变更已批准的中小学校、幼儿园布局专项规划的，由市、县（市、区）人民政府责令限期改正，并依法对有关单位、责任人给予行政处分。
责令事项及前提核对
-/
def check_9ad8c88dbd6b_20 : Rule :=
  ⟨"擅自变更已批准的中小学校、幼儿园布局专项规划的", "由市、县（市、区）人民政府责令限期改正，并依法对有关单位、责任人给予行政处分", .rectify⟩
theorem rule_9ad8c88dbd6b_20 (e : Evidence) :
    inspectCase check_9ad8c88dbd6b_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ad8c88dbd6b_20.situation = .yes ∧ e.responseScope check_9ad8c88dbd6b_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ad8c88dbd6b_20.branch e = .yes ∧
    e.record check_9ad8c88dbd6b_20.branch check_9ad8c88dbd6b_20.response = .yes :=
  documented_iff check_9ad8c88dbd6b_20 e
example : tests check_9ad8c88dbd6b_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第二十一条（节选）　侵占、截留或者挪用中小学校、幼儿园建设资金的，由教育、审计和监察行政管理部门依照有关法律、法规责令其限期改正，并建议有关部门或者单位对主管人员和直接责任人给予行政处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_9ad8c88dbd6b_21 : Rule :=
  ⟨"侵占、截留或者挪用中小学校、幼儿园建设资金的", "由教育、审计和监察行政管理部门依照有关法律、法规责令其限期改正，并建议有关部门或者单位对主管人员和直接责任人给予行政处分", .rectify⟩
theorem rule_9ad8c88dbd6b_21 (e : Evidence) :
    inspectCase check_9ad8c88dbd6b_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ad8c88dbd6b_21.situation = .yes ∧ e.responseScope check_9ad8c88dbd6b_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ad8c88dbd6b_21.branch e = .yes ∧
    e.record check_9ad8c88dbd6b_21.branch check_9ad8c88dbd6b_21.response = .yes :=
  documented_iff check_9ad8c88dbd6b_21 e
example : tests check_9ad8c88dbd6b_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第五十条（节选）　违反本条例第三十六条第一款规定，由供热行政主管部门责令限期改正；逾期不改正的，对非居民热用户处二千元以上一万元以下罚款，对居民热用户处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_1a591a385af0_50 : Rule :=
  ⟨"违反本条例第三十六条第一款规定", "由供热行政主管部门责令限期改正", .rectify⟩
theorem rule_1a591a385af0_50 (e : Evidence) :
    inspectCase check_1a591a385af0_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a591a385af0_50.situation = .yes ∧ e.responseScope check_1a591a385af0_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a591a385af0_50.branch e = .yes ∧
    e.record check_1a591a385af0_50.branch check_1a591a385af0_50.response = .yes :=
  documented_iff check_1a591a385af0_50 e
example : tests check_1a591a385af0_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
