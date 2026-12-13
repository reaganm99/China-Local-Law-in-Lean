import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第三十九条（节选）　违反本条例规定，擅自设置、移动、涂改或者损毁传统村落、民族村寨标识的，由县（市）人民政府住房城乡建设、民族事务主管部门责令限期改正；逾期不改正的，处三百元以上三千元以下的罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_d877b82cdf5d_39 : Rule :=
  ⟨"违反本条例规定，擅自设置、移动、涂改或者损毁传统村落、民族村寨标识的", "由县（市）人民政府住房城乡建设、民族事务主管部门责令限期改正", .rectify⟩
theorem rule_d877b82cdf5d_39 (e : Evidence) :
    inspectCase check_d877b82cdf5d_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d877b82cdf5d_39.situation = .yes ∧ e.responseScope check_d877b82cdf5d_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d877b82cdf5d_39.branch e = .yes ∧
    e.record check_d877b82cdf5d_39.branch check_d877b82cdf5d_39.response = .yes :=
  documented_iff check_d877b82cdf5d_39 e
example : tests check_d877b82cdf5d_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第四十条（节选）　违反本条例规定，破坏传统建筑、特色民居的，由县（市）人民政府住房城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款。
责令事项及前提核对
-/
def check_d877b82cdf5d_40 : Rule :=
  ⟨"违反本条例规定，破坏传统建筑、特色民居的", "由县（市）人民政府住房城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_d877b82cdf5d_40 (e : Evidence) :
    inspectCase check_d877b82cdf5d_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d877b82cdf5d_40.situation = .yes ∧ e.responseScope check_d877b82cdf5d_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d877b82cdf5d_40.branch e = .yes ∧
    e.record check_d877b82cdf5d_40.branch check_d877b82cdf5d_40.response = .yes :=
  documented_iff check_d877b82cdf5d_40 e
example : tests check_d877b82cdf5d_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第四十一条（节选）　违反本条例规定，在传统村落、民族村寨保护范围内进行开山、采石、采砂、采矿等活动破坏村落整体风貌的，由县（市）人民政府自然资源主管部门或者其他有关行政主管部门依法责令停止违法行为，没收违法所得，限期恢复原状或者采取其他补救措施；情节严重的，并处一千元以上一万元以下的罚款。
责令事项及前提核对
-/
def check_d877b82cdf5d_41 : Rule :=
  ⟨"违反本条例规定，在传统村落、民族村寨保护范围内进行开山、采石、采砂、采矿等活动破坏村落整体风貌的", "由县（市）人民政府自然资源主管部门或者其他有关行政主管部门依法责令停止违法行为，没收违法所得，限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_d877b82cdf5d_41 (e : Evidence) :
    inspectCase check_d877b82cdf5d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d877b82cdf5d_41.situation = .yes ∧ e.responseScope check_d877b82cdf5d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d877b82cdf5d_41.branch e = .yes ∧
    e.record check_d877b82cdf5d_41.branch check_d877b82cdf5d_41.response = .yes :=
  documented_iff check_d877b82cdf5d_41 e
example : tests check_d877b82cdf5d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第四十二条（节选）　违反本条例规定，致使传统村落、民族村寨保护范围内历史环境要素、自然景观破坏的，由县（市）人民政府自然资源主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_d877b82cdf5d_42 : Rule :=
  ⟨"违反本条例规定，致使传统村落、民族村寨保护范围内历史环境要素、自然景观破坏的", "由县（市）人民政府自然资源主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下的罚款", .rectify⟩
theorem rule_d877b82cdf5d_42 (e : Evidence) :
    inspectCase check_d877b82cdf5d_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d877b82cdf5d_42.situation = .yes ∧ e.responseScope check_d877b82cdf5d_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d877b82cdf5d_42.branch e = .yes ∧
    e.record check_d877b82cdf5d_42.branch check_d877b82cdf5d_42.response = .yes :=
  documented_iff check_d877b82cdf5d_42 e
example : tests check_d877b82cdf5d_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第四十三条（节选）　违反本条例规定，在传统村落、民族村寨保护范围内新建、改建、修缮建（构）筑物与传统村落整体风貌不相协调的，由县（市）人民政府住房城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款。
责令事项及前提核对
-/
def check_d877b82cdf5d_43 : Rule :=
  ⟨"违反本条例规定，在传统村落、民族村寨保护范围内新建、改建、修缮建（构）筑物与传统村落整体风貌不相协调的", "由县（市）人民政府住房城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_d877b82cdf5d_43 (e : Evidence) :
    inspectCase check_d877b82cdf5d_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d877b82cdf5d_43.situation = .yes ∧ e.responseScope check_d877b82cdf5d_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d877b82cdf5d_43.branch e = .yes ∧
    e.record check_d877b82cdf5d_43.branch check_d877b82cdf5d_43.response = .yes :=
  documented_iff check_d877b82cdf5d_43 e
example : tests check_d877b82cdf5d_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第四十六条（节选）　州、县（市）、乡（镇）人民政府、有关部门及其工作人员不履行本条例规定的职责，由其所在单位、主管部门、上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_d877b82cdf5d_46 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府、有关部门及其工作人员不履行本条例规定的职责", "由其所在单位、主管部门、上级机关或者监察机关责令改正", .rectify⟩
theorem rule_d877b82cdf5d_46 (e : Evidence) :
    inspectCase check_d877b82cdf5d_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d877b82cdf5d_46.situation = .yes ∧ e.responseScope check_d877b82cdf5d_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d877b82cdf5d_46.branch e = .yes ∧
    e.record check_d877b82cdf5d_46.branch check_d877b82cdf5d_46.response = .yes :=
  documented_iff check_d877b82cdf5d_46 e
example : tests check_d877b82cdf5d_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第三十二条（节选）　在爱国卫生工作中，相关单位及其工作人员未依法履行爱国卫生职责的，由所在单位或者上级行政主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_5dcd7165284e_32 : Rule :=
  ⟨"在爱国卫生工作中，相关单位及其工作人员未依法履行爱国卫生职责的", "由所在单位或者上级行政主管部门责令改正", .rectify⟩
theorem rule_5dcd7165284e_32 (e : Evidence) :
    inspectCase check_5dcd7165284e_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5dcd7165284e_32.situation = .yes ∧ e.responseScope check_5dcd7165284e_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5dcd7165284e_32.branch e = .yes ∧
    e.record check_5dcd7165284e_32.branch check_5dcd7165284e_32.response = .yes :=
  documented_iff check_5dcd7165284e_32 e
example : tests check_5dcd7165284e_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第三十一条（节选）　各级人民政府、有关部门及其工作人员不履行本条例规定的职责，由其所在单位、主管部门、上级机关或监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处理；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_8aceb647e993_31 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员不履行本条例规定的职责", "由其所在单位、主管部门、上级机关或监察机关责令改正", .rectify⟩
theorem rule_8aceb647e993_31 (e : Evidence) :
    inspectCase check_8aceb647e993_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8aceb647e993_31.situation = .yes ∧ e.responseScope check_8aceb647e993_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8aceb647e993_31.branch e = .yes ∧
    e.record check_8aceb647e993_31.branch check_8aceb647e993_31.response = .yes :=
  documented_iff check_8aceb647e993_31 e
example : tests check_8aceb647e993_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第三十六条（节选）　酉水河流域的乡镇以上人民政府、有关部门及其工作人员不履行条例规定的职责，由相关部门根据管理权限对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_7d43e321c21c_36 : Rule :=
  ⟨"酉水河流域的乡镇以上人民政府、有关部门及其工作人员不履行条例规定的职责", "由相关部门根据管理权限对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_7d43e321c21c_36 (e : Evidence) :
    inspectCase check_7d43e321c21c_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7d43e321c21c_36.situation = .yes ∧ e.responseScope check_7d43e321c21c_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7d43e321c21c_36.branch e = .yes ∧
    e.record check_7d43e321c21c_36.branch check_7d43e321c21c_36.response = .yes :=
  documented_iff check_7d43e321c21c_36 e
example : tests check_7d43e321c21c_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第三十五条（节选）　违反本条例规定，在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_ed6b243ef825_35 : Rule :=
  ⟨"违反本条例规定，在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的", "由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款", .rectify⟩
theorem rule_ed6b243ef825_35 (e : Evidence) :
    inspectCase check_ed6b243ef825_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed6b243ef825_35.situation = .yes ∧ e.responseScope check_ed6b243ef825_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed6b243ef825_35.branch e = .yes ∧
    e.record check_ed6b243ef825_35.branch check_ed6b243ef825_35.response = .yes :=
  documented_iff check_ed6b243ef825_35 e
example : tests check_ed6b243ef825_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第三十九条（节选）　州、县（市）、乡（镇）人民政府、有关部门及其工作人员不履行本条例规定的职责，由其所在单位、主管部门、上级机关、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_ed6b243ef825_39 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府、有关部门及其工作人员不履行本条例规定的职责", "由其所在单位、主管部门、上级机关、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_ed6b243ef825_39 (e : Evidence) :
    inspectCase check_ed6b243ef825_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed6b243ef825_39.situation = .yes ∧ e.responseScope check_ed6b243ef825_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed6b243ef825_39.branch e = .yes ∧
    e.record check_ed6b243ef825_39.branch check_ed6b243ef825_39.response = .yes :=
  documented_iff check_ed6b243ef825_39 e
example : tests check_ed6b243ef825_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
