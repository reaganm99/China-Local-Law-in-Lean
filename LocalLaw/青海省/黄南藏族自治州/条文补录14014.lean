import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第四十一条（节选）　违反本条例第二十二条规定，保护责任人无正当理由拒不履行保护责任，致使历史建筑被列入濒危名单或者对历史建筑造成破坏性影响的，由上级人民政府住房和城乡建设主管部门责令其履行保护责任、限期恢复原状或者采取其他补救措施。
责令事项及前提核对
-/
def check_a2c899b65792_41 : Rule :=
  ⟨"违反本条例第二十二条规定，保护责任人无正当理由拒不履行保护责任，致使历史建筑被列入濒危名单或者对历史建筑造成破坏性影响的", "由上级人民政府住房和城乡建设主管部门责令其履行保护责任、限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_a2c899b65792_41 (e : Evidence) :
    inspectCase check_a2c899b65792_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2c899b65792_41.situation = .yes ∧ e.responseScope check_a2c899b65792_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2c899b65792_41.branch e = .yes ∧
    e.record check_a2c899b65792_41.branch check_a2c899b65792_41.response = .yes :=
  documented_iff check_a2c899b65792_41 e
example : tests check_a2c899b65792_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第四十二条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_a2c899b65792_42 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_a2c899b65792_42 (e : Evidence) :
    inspectCase check_a2c899b65792_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2c899b65792_42.situation = .yes ∧ e.responseScope check_a2c899b65792_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2c899b65792_42.branch e = .yes ∧
    e.record check_a2c899b65792_42.branch check_a2c899b65792_42.response = .yes :=
  documented_iff check_a2c899b65792_42 e
example : tests check_a2c899b65792_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第四十六条（节选）　违反本条例的行为，法律法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_77c69c4c8cf1_46 : Rule :=
  ⟨"违反本条例的行为，法律法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_77c69c4c8cf1_46 (e : Evidence) :
    inspectCase check_77c69c4c8cf1_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77c69c4c8cf1_46.situation = .yes ∧ e.responseScope check_77c69c4c8cf1_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77c69c4c8cf1_46.branch e = .yes ∧
    e.record check_77c69c4c8cf1_46.branch check_77c69c4c8cf1_46.response = .yes :=
  documented_iff check_77c69c4c8cf1_46 e
example : tests check_77c69c4c8cf1_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第四十七条（节选）　违反本条例第二十五条第（四）项规定，引起严重的地面沉降、地表裂缝的，由州、县（市）人民政府水行政主管部门责令停止违法行为，采取补救措施；对他人生活和生产造成损失的，依法给予补偿。
责令事项及前提核对
-/
def check_77c69c4c8cf1_47 : Rule :=
  ⟨"违反本条例第二十五条第（四）项规定，引起严重的地面沉降、地表裂缝的", "由州、县（市）人民政府水行政主管部门责令停止违法行为，采取补救措施", .rectify⟩
theorem rule_77c69c4c8cf1_47 (e : Evidence) :
    inspectCase check_77c69c4c8cf1_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77c69c4c8cf1_47.situation = .yes ∧ e.responseScope check_77c69c4c8cf1_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77c69c4c8cf1_47.branch e = .yes ∧
    e.record check_77c69c4c8cf1_47.branch check_77c69c4c8cf1_47.response = .yes :=
  documented_iff check_77c69c4c8cf1_47 e
example : tests check_77c69c4c8cf1_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第二十二条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_d4116681597b_22 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_d4116681597b_22 (e : Evidence) :
    inspectCase check_d4116681597b_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4116681597b_22.situation = .yes ∧ e.responseScope check_d4116681597b_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4116681597b_22.branch e = .yes ∧
    e.record check_d4116681597b_22.branch check_d4116681597b_22.response = .yes :=
  documented_iff check_d4116681597b_22 e
example : tests check_d4116681597b_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第二十六条（节选）　违反本条例第十一条第三款规定的，由县林业和草原行政主管部门责令限期改正，并处以每亩地一百元以上三百元以下的罚款。
责令事项及前提核对
-/
def check_d4116681597b_26 : Rule :=
  ⟨"违反本条例第十一条第三款规定的", "由县林业和草原行政主管部门责令限期改正，并处以每亩地一百元以上三百元以下的罚款", .rectify⟩
theorem rule_d4116681597b_26 (e : Evidence) :
    inspectCase check_d4116681597b_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4116681597b_26.situation = .yes ∧ e.responseScope check_d4116681597b_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4116681597b_26.branch e = .yes ∧
    e.record check_d4116681597b_26.branch check_d4116681597b_26.response = .yes :=
  documented_iff check_d4116681597b_26 e
example : tests check_d4116681597b_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第二十八条（节选）　违反本条例第十三条第二款规定的，由县林业和草原行政主管部门责令限期改正；逾期未改正的，处以每亩地一百元以上三百元以下的罚款。
责令事项及前提核对
-/
def check_d4116681597b_28 : Rule :=
  ⟨"违反本条例第十三条第二款规定的", "由县林业和草原行政主管部门责令限期改正", .rectify⟩
theorem rule_d4116681597b_28 (e : Evidence) :
    inspectCase check_d4116681597b_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4116681597b_28.situation = .yes ∧ e.responseScope check_d4116681597b_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4116681597b_28.branch e = .yes ∧
    e.record check_d4116681597b_28.branch check_d4116681597b_28.response = .yes :=
  documented_iff check_d4116681597b_28 e
example : tests check_d4116681597b_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第二十九条（节选）　草原承包者或者使用者违反本条例第十六条第二款规定的，由县林业和草原行政主管部门责令限期改正，可以并处每亩地五十元的罚款。
责令事项及前提核对
-/
def check_d4116681597b_29 : Rule :=
  ⟨"草原承包者或者使用者违反本条例第十六条第二款规定的", "由县林业和草原行政主管部门责令限期改正，可以并处每亩地五十元的罚款", .rectify⟩
theorem rule_d4116681597b_29 (e : Evidence) :
    inspectCase check_d4116681597b_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4116681597b_29.situation = .yes ∧ e.responseScope check_d4116681597b_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4116681597b_29.branch e = .yes ∧
    e.record check_d4116681597b_29.branch check_d4116681597b_29.response = .yes :=
  documented_iff check_d4116681597b_29 e
example : tests check_d4116681597b_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第三十一条（节选）　草原承包经营者或者草原使用者擅自占用已经划定的共用牧道的，由县林业和草原行政主管部门责令恢复牧道畅通；拒不恢复的，按照占用年限，每年每亩处以二千元以上五千元以下的罚款，并由林业和草原行政主管部门协同乡（镇）人民政府、村集体经济组织进行恢复，所需费用由擅自占用者承担。
责令事项及前提核对
-/
def check_d4116681597b_31 : Rule :=
  ⟨"草原承包经营者或者草原使用者擅自占用已经划定的共用牧道的", "由县林业和草原行政主管部门责令恢复牧道畅通", .rectify⟩
theorem rule_d4116681597b_31 (e : Evidence) :
    inspectCase check_d4116681597b_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4116681597b_31.situation = .yes ∧ e.responseScope check_d4116681597b_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4116681597b_31.branch e = .yes ∧
    e.record check_d4116681597b_31.branch check_d4116681597b_31.response = .yes :=
  documented_iff check_d4116681597b_31 e
example : tests check_d4116681597b_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第三十二条（节选）　组织举办旅游、民族运动会、物资交流会、宗教法会等活动的单位和个人，未集中收集处理废弃物，造成草原生态环境污染的，由县林业和草原行政主管部门责令限期改正，修复被污染的草原，并处以每平方米五十元的罚款。
责令事项及前提核对
-/
def check_d4116681597b_32 : Rule :=
  ⟨"组织举办旅游、民族运动会、物资交流会、宗教法会等活动的单位和个人，未集中收集处理废弃物，造成草原生态环境污染的", "由县林业和草原行政主管部门责令限期改正，修复被污染的草原，并处以每平方米五十元的罚款", .rectify⟩
theorem rule_d4116681597b_32 (e : Evidence) :
    inspectCase check_d4116681597b_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4116681597b_32.situation = .yes ∧ e.responseScope check_d4116681597b_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4116681597b_32.branch e = .yes ∧
    e.record check_d4116681597b_32.branch check_d4116681597b_32.response = .yes :=
  documented_iff check_d4116681597b_32 e
example : tests check_d4116681597b_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第三十五条（节选）　自治州、县（市）人民政府文化和旅游主管部门及其他有关部门的工作人员在非物质文化遗产保护工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级主管机关或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_dd80a416f643_35 : Rule :=
  ⟨"自治州、县（市）人民政府文化和旅游主管部门及其他有关部门的工作人员在非物质文化遗产保护工作中玩忽职守、滥用职权、徇私舞弊的", "由其所在单位、上级主管机关或者监察机关依法给予处分", .discipline⟩
theorem rule_dd80a416f643_35 (e : Evidence) :
    inspectCase check_dd80a416f643_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dd80a416f643_35.situation = .yes ∧ e.responseScope check_dd80a416f643_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dd80a416f643_35.branch e = .yes ∧
    e.record check_dd80a416f643_35.branch check_dd80a416f643_35.response = .yes :=
  documented_iff check_dd80a416f643_35 e
example : tests check_dd80a416f643_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第三十六条（节选）　违反本条例的行为，法律法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_dd80a416f643_36 : Rule :=
  ⟨"违反本条例的行为，法律法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_dd80a416f643_36 (e : Evidence) :
    inspectCase check_dd80a416f643_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dd80a416f643_36.situation = .yes ∧ e.responseScope check_dd80a416f643_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dd80a416f643_36.branch e = .yes ∧
    e.record check_dd80a416f643_36.branch check_dd80a416f643_36.response = .yes :=
  documented_iff check_dd80a416f643_36 e
example : tests check_dd80a416f643_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第三十三条（节选）　国家机关及其工作人员在黄河支流保护和监督管理工作中存在滥用职权、玩忽职守、徇私舞弊等违法行为的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9b4c7cf3796f_33 : Rule :=
  ⟨"国家机关及其工作人员在黄河支流保护和监督管理工作中存在滥用职权、玩忽职守、徇私舞弊等违法行为的", "依法给予处分", .discipline⟩
theorem rule_9b4c7cf3796f_33 (e : Evidence) :
    inspectCase check_9b4c7cf3796f_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b4c7cf3796f_33.situation = .yes ∧ e.responseScope check_9b4c7cf3796f_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b4c7cf3796f_33.branch e = .yes ∧
    e.record check_9b4c7cf3796f_33.branch check_9b4c7cf3796f_33.response = .yes :=
  documented_iff check_9b4c7cf3796f_33 e
example : tests check_9b4c7cf3796f_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_9b4c7cf3796f_34 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_9b4c7cf3796f_34 (e : Evidence) :
    inspectCase check_9b4c7cf3796f_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b4c7cf3796f_34.situation = .yes ∧ e.responseScope check_9b4c7cf3796f_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b4c7cf3796f_34.branch e = .yes ∧
    e.record check_9b4c7cf3796f_34.branch check_9b4c7cf3796f_34.response = .yes :=
  documented_iff check_9b4c7cf3796f_34 e
example : tests check_9b4c7cf3796f_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
