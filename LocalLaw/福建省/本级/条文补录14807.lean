import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第十九条（节选）　违反本规定第五条，对有关的重大事项不报告的，由本级人大常委会责令限期报告。
责令事项及前提核对
-/
def check_08c489470381_19 : Rule :=
  ⟨"违反本规定第五条，对有关的重大事项不报告的", "由本级人大常委会责令限期报告", .rectify⟩
theorem rule_08c489470381_19 (e : Evidence) :
    inspectCase check_08c489470381_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08c489470381_19.situation = .yes ∧ e.responseScope check_08c489470381_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08c489470381_19.branch e = .yes ∧
    e.record check_08c489470381_19.branch check_08c489470381_19.response = .yes :=
  documented_iff check_08c489470381_19 e
example : tests check_08c489470381_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第三十四条（节选）　违反本条例第十八条第一款第一项规定的，依照《中华人民共和国自然保护区条例》的规定予以处罚。
处理依据转引核对
-/
def check_8c2a5e439b99_34 : Rule :=
  ⟨"违反本条例第十八条第一款第一项规定的", "依照《中华人民共和国自然保护区条例》的规定予以处罚", .refer⟩
theorem rule_8c2a5e439b99_34 (e : Evidence) :
    inspectCase check_8c2a5e439b99_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c2a5e439b99_34.situation = .yes ∧ e.responseScope check_8c2a5e439b99_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c2a5e439b99_34.branch e = .yes ∧
    e.record check_8c2a5e439b99_34.branch check_8c2a5e439b99_34.response = .yes :=
  documented_iff check_8c2a5e439b99_34 e
example : tests check_8c2a5e439b99_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第三十六条（节选）　擅自移动或者损坏保护区界碑、标志的，由保护区管理机构责令其恢复原状，赔偿损失，可以并处100元至1000元罚款。
责令事项及前提核对
-/
def check_8c2a5e439b99_36 : Rule :=
  ⟨"擅自移动或者损坏保护区界碑、标志的", "由保护区管理机构责令其恢复原状，赔偿损失，可以并处100元至1000元罚款", .rectify⟩
theorem rule_8c2a5e439b99_36 (e : Evidence) :
    inspectCase check_8c2a5e439b99_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c2a5e439b99_36.situation = .yes ∧ e.responseScope check_8c2a5e439b99_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c2a5e439b99_36.branch e = .yes ∧
    e.record check_8c2a5e439b99_36.branch check_8c2a5e439b99_36.response = .yes :=
  documented_iff check_8c2a5e439b99_36 e
example : tests check_8c2a5e439b99_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第三十七条（节选）　违反本条例第二十六条第二款规定的，由保护区管理机构没收采集物和采集工具，并处以200元至2000元罚款。
处罚条件及认定核对
-/
def check_8c2a5e439b99_37 : Rule :=
  ⟨"违反本条例第二十六条第二款规定的", "由保护区管理机构没收采集物和采集工具，并处以200元至2000元罚款", .impose⟩
theorem rule_8c2a5e439b99_37 (e : Evidence) :
    inspectCase check_8c2a5e439b99_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c2a5e439b99_37.situation = .yes ∧ e.responseScope check_8c2a5e439b99_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c2a5e439b99_37.branch e = .yes ∧
    e.record check_8c2a5e439b99_37.branch check_8c2a5e439b99_37.response = .yes :=
  documented_iff check_8c2a5e439b99_37 e
example : tests check_8c2a5e439b99_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第三十八条（节选）　擅自扩大或变更生产小区范围的，由保护区管理机构或林业行政主管部门责令其停止生产活动，没收违法所得，可以并处200元至2000元罚款。
责令事项及前提核对
-/
def check_8c2a5e439b99_38 : Rule :=
  ⟨"擅自扩大或变更生产小区范围的", "由保护区管理机构或林业行政主管部门责令其停止生产活动，没收违法所得，可以并处200元至2000元罚款", .rectify⟩
theorem rule_8c2a5e439b99_38 (e : Evidence) :
    inspectCase check_8c2a5e439b99_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c2a5e439b99_38.situation = .yes ∧ e.responseScope check_8c2a5e439b99_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c2a5e439b99_38.branch e = .yes ∧
    e.record check_8c2a5e439b99_38.branch check_8c2a5e439b99_38.response = .yes :=
  documented_iff check_8c2a5e439b99_38 e
example : tests check_8c2a5e439b99_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第四十条（节选）　违反本条例第三十一条规定的，由建设项目所在地的县级人民政府责令其限期治理或者停产、停业、关闭。
责令事项及前提核对
-/
def check_8c2a5e439b99_40 : Rule :=
  ⟨"违反本条例第三十一条规定的", "由建设项目所在地的县级人民政府责令其限期治理或者停产、停业、关闭", .rectify⟩
theorem rule_8c2a5e439b99_40 (e : Evidence) :
    inspectCase check_8c2a5e439b99_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c2a5e439b99_40.situation = .yes ∧ e.responseScope check_8c2a5e439b99_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c2a5e439b99_40.branch e = .yes ∧
    e.record check_8c2a5e439b99_40.branch check_8c2a5e439b99_40.response = .yes :=
  documented_iff check_8c2a5e439b99_40 e
example : tests check_8c2a5e439b99_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第四十六条（节选）　林业行政执法人员滥用职权、徇私舞弊、玩忽职守的，由其所在单位或者上级主管部门分别给予行政处分、取消执法资格或者调离执法岗位；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_16e65e9f344c_46 : Rule :=
  ⟨"林业行政执法人员滥用职权、徇私舞弊、玩忽职守的", "由其所在单位或者上级主管部门分别给予行政处分、取消执法资格或者调离执法岗位", .discipline⟩
theorem rule_16e65e9f344c_46 (e : Evidence) :
    inspectCase check_16e65e9f344c_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16e65e9f344c_46.situation = .yes ∧ e.responseScope check_16e65e9f344c_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16e65e9f344c_46.branch e = .yes ∧
    e.record check_16e65e9f344c_46.branch check_16e65e9f344c_46.response = .yes :=
  documented_iff check_16e65e9f344c_46 e
example : tests check_16e65e9f344c_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_dadd7591e1dd_30 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_dadd7591e1dd_30 (e : Evidence) :
    inspectCase check_dadd7591e1dd_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dadd7591e1dd_30.situation = .yes ∧ e.responseScope check_dadd7591e1dd_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dadd7591e1dd_30.branch e = .yes ∧
    e.record check_dadd7591e1dd_30.branch check_dadd7591e1dd_30.response = .yes :=
  documented_iff check_dadd7591e1dd_30 e
example : tests check_dadd7591e1dd_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
