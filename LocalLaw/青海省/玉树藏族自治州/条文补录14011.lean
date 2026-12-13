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
第四十二条（节选）　违反本条例规定，未在规定的期限内编制完成传统村落保护发展规划、未按照法定程序编制传统村落保护发展规划、擅自修改传统村落保护发展规划、未将批准的传统村落保护发展规划予以公布的，由州人民政府责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分。
责令事项及前提核对
-/
def check_2523b0ec3d4b_42 : Rule :=
  ⟨"违反本条例规定，未在规定的期限内编制完成传统村落保护发展规划、未按照法定程序编制传统村落保护发展规划、擅自修改传统村落保护发展规划、未将批准的传统村落保护发展规划予以公布的", "由州人民政府责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分", .rectify⟩
theorem rule_2523b0ec3d4b_42 (e : Evidence) :
    inspectCase check_2523b0ec3d4b_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2523b0ec3d4b_42.situation = .yes ∧ e.responseScope check_2523b0ec3d4b_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2523b0ec3d4b_42.branch e = .yes ∧
    e.record check_2523b0ec3d4b_42.branch check_2523b0ec3d4b_42.response = .yes :=
  documented_iff check_2523b0ec3d4b_42 e
example : tests check_2523b0ec3d4b_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第四十三条（节选）　违反本条例规定，擅自设置、移动、涂改或者损毁传统村落保护标志牌的，由县（市）人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
责令事项及前提核对
-/
def check_2523b0ec3d4b_43 : Rule :=
  ⟨"违反本条例规定，擅自设置、移动、涂改或者损毁传统村落保护标志牌的", "由县（市）人民政府住房和城乡建设主管部门责令限期改正", .rectify⟩
theorem rule_2523b0ec3d4b_43 (e : Evidence) :
    inspectCase check_2523b0ec3d4b_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2523b0ec3d4b_43.situation = .yes ∧ e.responseScope check_2523b0ec3d4b_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2523b0ec3d4b_43.branch e = .yes ∧
    e.record check_2523b0ec3d4b_43.branch check_2523b0ec3d4b_43.response = .yes :=
  documented_iff check_2523b0ec3d4b_43 e
example : tests check_2523b0ec3d4b_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_2523b0ec3d4b_48 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_2523b0ec3d4b_48 (e : Evidence) :
    inspectCase check_2523b0ec3d4b_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2523b0ec3d4b_48.situation = .yes ∧ e.responseScope check_2523b0ec3d4b_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2523b0ec3d4b_48.branch e = .yes ∧
    e.record check_2523b0ec3d4b_48.branch check_2523b0ec3d4b_48.response = .yes :=
  documented_iff check_2523b0ec3d4b_48 e
example : tests check_2523b0ec3d4b_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_767f05af29a5_46 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_767f05af29a5_46 (e : Evidence) :
    inspectCase check_767f05af29a5_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_767f05af29a5_46.situation = .yes ∧ e.responseScope check_767f05af29a5_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_767f05af29a5_46.branch e = .yes ∧
    e.record check_767f05af29a5_46.branch check_767f05af29a5_46.response = .yes :=
  documented_iff check_767f05af29a5_46 e
example : tests check_767f05af29a5_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第四十八条（节选）　国家机关工作人员在国际生态旅游目的地建设中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_767f05af29a5_48 : Rule :=
  ⟨"国家机关工作人员在国际生态旅游目的地建设中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_767f05af29a5_48 (e : Evidence) :
    inspectCase check_767f05af29a5_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_767f05af29a5_48.situation = .yes ∧ e.responseScope check_767f05af29a5_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_767f05af29a5_48.branch e = .yes ∧
    e.record check_767f05af29a5_48.branch check_767f05af29a5_48.response = .yes :=
  documented_iff check_767f05af29a5_48 e
example : tests check_767f05af29a5_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第五十九条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_925c3ed63582_59 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_925c3ed63582_59 (e : Evidence) :
    inspectCase check_925c3ed63582_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_59.situation = .yes ∧ e.responseScope check_925c3ed63582_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_59.branch e = .yes ∧
    e.record check_925c3ed63582_59.branch check_925c3ed63582_59.response = .yes :=
  documented_iff check_925c3ed63582_59 e
example : tests check_925c3ed63582_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第六十一条（节选）　违反本条例第十九条第一项、第二项、第三项、第四项、第六项规定的，责令限期改正；逾期未改正的，对个人处二百元以上二千元以下罚款，对单位处二千元以上二万元以下的罚款。
责令事项及前提核对
-/
def check_925c3ed63582_61 : Rule :=
  ⟨"违反本条例第十九条第一项、第二项、第三项、第四项、第六项规定的", "责令限期改正", .rectify⟩
theorem rule_925c3ed63582_61 (e : Evidence) :
    inspectCase check_925c3ed63582_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_61.situation = .yes ∧ e.responseScope check_925c3ed63582_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_61.branch e = .yes ∧
    e.record check_925c3ed63582_61.branch check_925c3ed63582_61.response = .yes :=
  documented_iff check_925c3ed63582_61 e
example : tests check_925c3ed63582_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第六十二条（节选）　违反本条例第二十条第一款、二十六条、四十四条、四十五条第二款、四十六条第二项、第三项规定的，责令限期改正；逾期未改正的，处二百元以上二千元以下的罚款。
责令事项及前提核对
-/
def check_925c3ed63582_62 : Rule :=
  ⟨"违反本条例第二十条第一款、二十六条、四十四条、四十五条第二款、四十六条第二项、第三项规定的", "责令限期改正", .rectify⟩
theorem rule_925c3ed63582_62 (e : Evidence) :
    inspectCase check_925c3ed63582_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_62.situation = .yes ∧ e.responseScope check_925c3ed63582_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_62.branch e = .yes ∧
    e.record check_925c3ed63582_62.branch check_925c3ed63582_62.response = .yes :=
  documented_iff check_925c3ed63582_62 e
example : tests check_925c3ed63582_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第六十三条（节选）　违反本条例第二十四条第二、第四项规定的，责令限期改正；拒不改正的，处二百元以上二千元以下的罚款。
责令事项及前提核对
-/
def check_925c3ed63582_63 : Rule :=
  ⟨"违反本条例第二十四条第二、第四项规定的", "责令限期改正", .rectify⟩
theorem rule_925c3ed63582_63 (e : Evidence) :
    inspectCase check_925c3ed63582_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_63.situation = .yes ∧ e.responseScope check_925c3ed63582_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_63.branch e = .yes ∧
    e.record check_925c3ed63582_63.branch check_925c3ed63582_63.response = .yes :=
  documented_iff check_925c3ed63582_63 e
example : tests check_925c3ed63582_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第六十四条（节选）　违反本条例第二十五条规定的，责令停工，恢复原状，处五千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任。
处罚条件及认定核对
-/
def check_925c3ed63582_64 : Rule :=
  ⟨"违反本条例第二十五条规定的", "责令停工，恢复原状，处五千元以上二万元以下的罚款", .impose⟩
theorem rule_925c3ed63582_64 (e : Evidence) :
    inspectCase check_925c3ed63582_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_64.situation = .yes ∧ e.responseScope check_925c3ed63582_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_64.branch e = .yes ∧
    e.record check_925c3ed63582_64.branch check_925c3ed63582_64.response = .yes :=
  documented_iff check_925c3ed63582_64 e
example : tests check_925c3ed63582_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第六十六条（节选）　违反本条例第二十八条规定的，责令限期改正，处一万元以上五万元以下的罚款；拒不改正的，责令停工整治。
责令事项及前提核对
-/
def check_925c3ed63582_66 : Rule :=
  ⟨"违反本条例第二十八条规定的", "责令限期改正，处一万元以上五万元以下的罚款", .rectify⟩
theorem rule_925c3ed63582_66 (e : Evidence) :
    inspectCase check_925c3ed63582_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_66.situation = .yes ∧ e.responseScope check_925c3ed63582_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_66.branch e = .yes ∧
    e.record check_925c3ed63582_66.branch check_925c3ed63582_66.response = .yes :=
  documented_iff check_925c3ed63582_66 e
example : tests check_925c3ed63582_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第六十七条（节选）　违反本条例第二十九条规定的，责令改正，处五千元以上五万元以下的罚款。
责令事项及前提核对
-/
def check_925c3ed63582_67 : Rule :=
  ⟨"违反本条例第二十九条规定的", "责令改正，处五千元以上五万元以下的罚款", .rectify⟩
theorem rule_925c3ed63582_67 (e : Evidence) :
    inspectCase check_925c3ed63582_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_67.situation = .yes ∧ e.responseScope check_925c3ed63582_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_67.branch e = .yes ∧
    e.record check_925c3ed63582_67.branch check_925c3ed63582_67.response = .yes :=
  documented_iff check_925c3ed63582_67 e
example : tests check_925c3ed63582_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第六十八条（节选）　违反本条例第三十条第二款规定的，责令停止违法行为，并处三万元的罚款。
责令事项及前提核对
-/
def check_925c3ed63582_68 : Rule :=
  ⟨"违反本条例第三十条第二款规定的", "责令停止违法行为，并处三万元的罚款", .rectify⟩
theorem rule_925c3ed63582_68 (e : Evidence) :
    inspectCase check_925c3ed63582_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_68.situation = .yes ∧ e.responseScope check_925c3ed63582_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_68.branch e = .yes ∧
    e.record check_925c3ed63582_68.branch check_925c3ed63582_68.response = .yes :=
  documented_iff check_925c3ed63582_68 e
example : tests check_925c3ed63582_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第七十条（节选）　违反本条例第三十三条第一款规定的，责令停止燃放，处一百元以上五百元以下的罚款。
责令事项及前提核对
-/
def check_925c3ed63582_70 : Rule :=
  ⟨"违反本条例第三十三条第一款规定的", "责令停止燃放，处一百元以上五百元以下的罚款", .rectify⟩
theorem rule_925c3ed63582_70 (e : Evidence) :
    inspectCase check_925c3ed63582_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_70.situation = .yes ∧ e.responseScope check_925c3ed63582_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_70.branch e = .yes ∧
    e.record check_925c3ed63582_70.branch check_925c3ed63582_70.response = .yes :=
  documented_iff check_925c3ed63582_70 e
example : tests check_925c3ed63582_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第七十一条（节选）　违反本条例第三十五条第三项规定的，责令停止违法行为，限期恢复原状；逾期不恢复原状的，视情节处一万元以上三万元以下的罚款。
责令事项及前提核对
-/
def check_925c3ed63582_71 : Rule :=
  ⟨"违反本条例第三十五条第三项规定的", "责令停止违法行为，限期恢复原状", .rectify⟩
theorem rule_925c3ed63582_71 (e : Evidence) :
    inspectCase check_925c3ed63582_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_71.situation = .yes ∧ e.responseScope check_925c3ed63582_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_71.branch e = .yes ∧
    e.record check_925c3ed63582_71.branch check_925c3ed63582_71.response = .yes :=
  documented_iff check_925c3ed63582_71 e
example : tests check_925c3ed63582_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第七十三条（节选）　违反本条例第三十八条第一款规定的，责令限期处理或者予以没收；逾期不处理的，处五十元以上五百元以下的罚款。
责令事项及前提核对
-/
def check_925c3ed63582_73 : Rule :=
  ⟨"违反本条例第三十八条第一款规定的", "责令限期处理或者予以没收", .rectify⟩
theorem rule_925c3ed63582_73 (e : Evidence) :
    inspectCase check_925c3ed63582_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_73.situation = .yes ∧ e.responseScope check_925c3ed63582_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_73.branch e = .yes ∧
    e.record check_925c3ed63582_73.branch check_925c3ed63582_73.response = .yes :=
  documented_iff check_925c3ed63582_73 e
example : tests check_925c3ed63582_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第七十四条（节选）　违反第三十九条第二款规定，饲养人或者管理人不清除犬只粪便的，责令改正；拒不改正的，处五十元以上五百元以下的罚款。
责令事项及前提核对
-/
def check_925c3ed63582_74 : Rule :=
  ⟨"违反第三十九条第二款规定，饲养人或者管理人不清除犬只粪便的", "责令改正", .rectify⟩
theorem rule_925c3ed63582_74 (e : Evidence) :
    inspectCase check_925c3ed63582_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_74.situation = .yes ∧ e.responseScope check_925c3ed63582_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_74.branch e = .yes ∧
    e.record check_925c3ed63582_74.branch check_925c3ed63582_74.response = .yes :=
  documented_iff check_925c3ed63582_74 e
example : tests check_925c3ed63582_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第七十五条（节选）　违反本条例第四十一条规定的，责令停止违法行为，处二千元以上二万元以下的罚款；拒不改正的，责令停业整顿。
责令事项及前提核对
-/
def check_925c3ed63582_75 : Rule :=
  ⟨"违反本条例第四十一条规定的", "责令停止违法行为，处二千元以上二万元以下的罚款", .rectify⟩
theorem rule_925c3ed63582_75 (e : Evidence) :
    inspectCase check_925c3ed63582_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_75.situation = .yes ∧ e.responseScope check_925c3ed63582_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_75.branch e = .yes ∧
    e.record check_925c3ed63582_75.branch check_925c3ed63582_75.response = .yes :=
  documented_iff check_925c3ed63582_75 e
example : tests check_925c3ed63582_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第七十六条（节选）　违反第二款规定，造成建筑施工等噪声污染的，责令改正，并处一万元以上五万元以下的罚款；拒不改正的，责令停业整顿。
责令事项及前提核对
-/
def check_925c3ed63582_76 : Rule :=
  ⟨"违反第二款规定，造成建筑施工等噪声污染的", "责令改正，并处一万元以上五万元以下的罚款", .rectify⟩
theorem rule_925c3ed63582_76 (e : Evidence) :
    inspectCase check_925c3ed63582_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_925c3ed63582_76.situation = .yes ∧ e.responseScope check_925c3ed63582_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_925c3ed63582_76.branch e = .yes ∧
    e.record check_925c3ed63582_76.branch check_925c3ed63582_76.response = .yes :=
  documented_iff check_925c3ed63582_76 e
example : tests check_925c3ed63582_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第二十八条（节选）　生活垃圾处理收费管理，法律、行政法规另有规定的，从其规定。
处理依据转引核对
-/
def check_6fea64d53765_28 : Rule :=
  ⟨"生活垃圾处理收费管理，法律、行政法规另有规定的", "从其规定", .refer⟩
theorem rule_6fea64d53765_28 (e : Evidence) :
    inspectCase check_6fea64d53765_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6fea64d53765_28.situation = .yes ∧ e.responseScope check_6fea64d53765_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6fea64d53765_28.branch e = .yes ∧
    e.record check_6fea64d53765_28.branch check_6fea64d53765_28.response = .yes :=
  documented_iff check_6fea64d53765_28 e
example : tests check_6fea64d53765_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第四十六条（节选）　违反本条例规定，未遵守国家、省有关禁止、限制生产、销售不可降解塑料袋等一次性塑料制品的规定的，由州、县（市）人民政府市场监督管理部门责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额一倍以上三倍以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销许可证。
责令事项及前提核对
-/
def check_6fea64d53765_46 : Rule :=
  ⟨"违反本条例规定，未遵守国家、省有关禁止、限制生产、销售不可降解塑料袋等一次性塑料制品的规定的", "由州、县（市）人民政府市场监督管理部门责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额一倍以上三倍以下的罚款", .rectify⟩
theorem rule_6fea64d53765_46 (e : Evidence) :
    inspectCase check_6fea64d53765_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6fea64d53765_46.situation = .yes ∧ e.responseScope check_6fea64d53765_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6fea64d53765_46.branch e = .yes ∧
    e.record check_6fea64d53765_46.branch check_6fea64d53765_46.response = .yes :=
  documented_iff check_6fea64d53765_46 e
example : tests check_6fea64d53765_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第四十七条（节选）　违反本条例规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物的，由州、县（市）人民政府生态环境主管部门、城镇排水主管部门、环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
责令事项及前提核对
-/
def check_6fea64d53765_47 : Rule :=
  ⟨"违反本条例规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物的", "由州、县（市）人民政府生态环境主管部门、城镇排水主管部门、环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款", .rectify⟩
theorem rule_6fea64d53765_47 (e : Evidence) :
    inspectCase check_6fea64d53765_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6fea64d53765_47.situation = .yes ∧ e.responseScope check_6fea64d53765_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6fea64d53765_47.branch e = .yes ∧
    e.record check_6fea64d53765_47.branch check_6fea64d53765_47.response = .yes :=
  documented_iff check_6fea64d53765_47 e
example : tests check_6fea64d53765_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第四十八条（节选）　国家机关及其工作人员在无废城市建设工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_6fea64d53765_48 : Rule :=
  ⟨"国家机关及其工作人员在无废城市建设工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_6fea64d53765_48 (e : Evidence) :
    inspectCase check_6fea64d53765_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6fea64d53765_48.situation = .yes ∧ e.responseScope check_6fea64d53765_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6fea64d53765_48.branch e = .yes ∧
    e.record check_6fea64d53765_48.branch check_6fea64d53765_48.response = .yes :=
  documented_iff check_6fea64d53765_48 e
example : tests check_6fea64d53765_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律、法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_6fea64d53765_49 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_6fea64d53765_49 (e : Evidence) :
    inspectCase check_6fea64d53765_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6fea64d53765_49.situation = .yes ∧ e.responseScope check_6fea64d53765_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6fea64d53765_49.branch e = .yes ∧
    e.record check_6fea64d53765_49.branch check_6fea64d53765_49.response = .yes :=
  documented_iff check_6fea64d53765_49 e
example : tests check_6fea64d53765_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第四十条（节选）　违反本条例的行为，法律法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_5548bee23828_40 : Rule :=
  ⟨"违反本条例的行为，法律法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_5548bee23828_40 (e : Evidence) :
    inspectCase check_5548bee23828_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5548bee23828_40.situation = .yes ∧ e.responseScope check_5548bee23828_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5548bee23828_40.branch e = .yes ∧
    e.record check_5548bee23828_40.branch check_5548bee23828_40.response = .yes :=
  documented_iff check_5548bee23828_40 e
example : tests check_5548bee23828_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第四十一条（节选）　州、县（市）人民政府及其有关部门违反本条例规定，在履行相关职责中有玩忽职守、滥用职权、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_5548bee23828_41 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门违反本条例规定，在履行相关职责中有玩忽职守、滥用职权、徇私舞弊行为的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_5548bee23828_41 (e : Evidence) :
    inspectCase check_5548bee23828_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5548bee23828_41.situation = .yes ∧ e.responseScope check_5548bee23828_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5548bee23828_41.branch e = .yes ∧
    e.record check_5548bee23828_41.branch check_5548bee23828_41.response = .yes :=
  documented_iff check_5548bee23828_41 e
example : tests check_5548bee23828_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第二十条（节选）　违反本条例规定，法律法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_1d3a9db63382_20 : Rule :=
  ⟨"违反本条例规定，法律法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_1d3a9db63382_20 (e : Evidence) :
    inspectCase check_1d3a9db63382_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d3a9db63382_20.situation = .yes ∧ e.responseScope check_1d3a9db63382_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d3a9db63382_20.branch e = .yes ∧
    e.record check_1d3a9db63382_20.branch check_1d3a9db63382_20.response = .yes :=
  documented_iff check_1d3a9db63382_20 e
example : tests check_1d3a9db63382_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第二十三条（节选）　采挖用于雕刻嘛呢石、石版画等石材造成生态环境破坏的，由县（市）人民政府自然资源主管部门依法予以处罚。
处罚条件及认定核对
-/
def check_1d3a9db63382_23 : Rule :=
  ⟨"采挖用于雕刻嘛呢石、石版画等石材造成生态环境破坏的", "由县（市）人民政府自然资源主管部门依法予以处罚", .impose⟩
theorem rule_1d3a9db63382_23 (e : Evidence) :
    inspectCase check_1d3a9db63382_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d3a9db63382_23.situation = .yes ∧ e.responseScope check_1d3a9db63382_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d3a9db63382_23.branch e = .yes ∧
    e.record check_1d3a9db63382_23.branch check_1d3a9db63382_23.response = .yes :=
  documented_iff check_1d3a9db63382_23 e
example : tests check_1d3a9db63382_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第二十五条（节选）　承担石刻文化保护管理职责的单位、组织及其工作人员违反本条例规定，不依法履行职责，有玩忽职守、滥用职权、徇私舞弊等行为的，依法对主管人员和其他直接责任人予以处分。
处分对象及认定核对
-/
def check_1d3a9db63382_25 : Rule :=
  ⟨"承担石刻文化保护管理职责的单位、组织及其工作人员违反本条例规定，不依法履行职责，有玩忽职守、滥用职权、徇私舞弊等行为的", "依法对主管人员和其他直接责任人予以处分", .discipline⟩
theorem rule_1d3a9db63382_25 (e : Evidence) :
    inspectCase check_1d3a9db63382_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d3a9db63382_25.situation = .yes ∧ e.responseScope check_1d3a9db63382_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d3a9db63382_25.branch e = .yes ∧
    e.record check_1d3a9db63382_25.branch check_1d3a9db63382_25.response = .yes :=
  documented_iff check_1d3a9db63382_25 e
example : tests check_1d3a9db63382_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
