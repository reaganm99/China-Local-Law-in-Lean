import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第二十六条（节选）　违反本条例第十五条第一项规定，在五当召保护范围和建设控制地带内，建设污染五当召及其环境设施的，由生态环境部门依照有关法律、法规的规定给予处罚。
处罚条件及认定核对
-/
def check_4028106d266e_26 : Rule :=
  ⟨"违反本条例第十五条第一项规定，在五当召保护范围和建设控制地带内，建设污染五当召及其环境设施的", "由生态环境部门依照有关法律、法规的规定给予处罚", .impose⟩
theorem rule_4028106d266e_26 (e : Evidence) :
    inspectCase check_4028106d266e_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4028106d266e_26.situation = .yes ∧ e.responseScope check_4028106d266e_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4028106d266e_26.branch e = .yes ∧
    e.record check_4028106d266e_26.branch check_4028106d266e_26.response = .yes :=
  documented_iff check_4028106d266e_26 e
example : tests check_4028106d266e_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第二十六条（节选）　用人单位或者公共职业介绍机构、职业中介机构违反本条例规定，给对方当事人或者其他当事人造成损失的，承担赔偿责任。
赔偿和致损归属核对
-/
def check_114b03176ccc_26 : Rule :=
  ⟨"用人单位或者公共职业介绍机构、职业中介机构违反本条例规定，给对方当事人或者其他当事人造成损失的", "承担赔偿责任", .compensate⟩
theorem rule_114b03176ccc_26 (e : Evidence) :
    inspectCase check_114b03176ccc_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_114b03176ccc_26.situation = .yes ∧ e.responseScope check_114b03176ccc_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_114b03176ccc_26.branch e = .yes ∧
    e.record check_114b03176ccc_26.branch check_114b03176ccc_26.response = .yes :=
  documented_iff check_114b03176ccc_26 e
example : tests check_114b03176ccc_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第三十六条（节选）　违反本条例第十四条规定，未取得有关手续，擅自开工的，由建筑工程行政主管部门予以处罚；未取得《房屋拆迁许可证》擅自拆迁的，由城市房屋拆迁主管部门予以处罚。
处罚条件及认定核对
-/
def check_8b7e46a3ca14_36 : Rule :=
  ⟨"违反本条例第十四条规定，未取得有关手续，擅自开工的", "由建筑工程行政主管部门予以处罚", .impose⟩
theorem rule_8b7e46a3ca14_36 (e : Evidence) :
    inspectCase check_8b7e46a3ca14_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b7e46a3ca14_36.situation = .yes ∧ e.responseScope check_8b7e46a3ca14_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b7e46a3ca14_36.branch e = .yes ∧
    e.record check_8b7e46a3ca14_36.branch check_8b7e46a3ca14_36.response = .yes :=
  documented_iff check_8b7e46a3ca14_36 e
example : tests check_8b7e46a3ca14_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第三十八条（节选）　违反本条例第十八条、第十九条规定，转让房地产开发项目的，由市房产、土地行政主管部门责令其停止转让活动，没收违法所得，并处以转让收入一倍以下的罚款。
责令事项及前提核对
-/
def check_8b7e46a3ca14_38 : Rule :=
  ⟨"违反本条例第十八条、第十九条规定，转让房地产开发项目的", "由市房产、土地行政主管部门责令其停止转让活动，没收违法所得，并处以转让收入一倍以下的罚款", .rectify⟩
theorem rule_8b7e46a3ca14_38 (e : Evidence) :
    inspectCase check_8b7e46a3ca14_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b7e46a3ca14_38.situation = .yes ∧ e.responseScope check_8b7e46a3ca14_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b7e46a3ca14_38.branch e = .yes ∧
    e.record check_8b7e46a3ca14_38.branch check_8b7e46a3ca14_38.response = .yes :=
  documented_iff check_8b7e46a3ca14_38 e
example : tests check_8b7e46a3ca14_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第三十九条（节选）　违反本条例第二十一条规定的，由物价行政主管部门予以处罚。
处罚条件及认定核对
-/
def check_8b7e46a3ca14_39 : Rule :=
  ⟨"违反本条例第二十一条规定的", "由物价行政主管部门予以处罚", .impose⟩
theorem rule_8b7e46a3ca14_39 (e : Evidence) :
    inspectCase check_8b7e46a3ca14_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b7e46a3ca14_39.situation = .yes ∧ e.responseScope check_8b7e46a3ca14_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b7e46a3ca14_39.branch e = .yes ∧
    e.record check_8b7e46a3ca14_39.branch check_8b7e46a3ca14_39.response = .yes :=
  documented_iff check_8b7e46a3ca14_39 e
example : tests check_8b7e46a3ca14_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第五十七条（节选）　国家机关及其工作人员不依法履行保护未成年人合法权益职责，或者侵害未成年人合法权益，或者对提出申诉、控告、检举的人进行打击报复，未构成犯罪的，责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_99d6c6655cee_57 : Rule :=
  ⟨"国家机关及其工作人员不依法履行保护未成年人合法权益职责，或者侵害未成年人合法权益，或者对提出申诉、控告、检举的人进行打击报复，未构成犯罪的", "责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_99d6c6655cee_57 (e : Evidence) :
    inspectCase check_99d6c6655cee_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99d6c6655cee_57.situation = .yes ∧ e.responseScope check_99d6c6655cee_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99d6c6655cee_57.branch e = .yes ∧
    e.record check_99d6c6655cee_57.branch check_99d6c6655cee_57.response = .yes :=
  documented_iff check_99d6c6655cee_57 e
example : tests check_99d6c6655cee_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第二十三条（节选）　嘎查村民委员会成员未依法履行制止和报告违法占用或者破坏永久基本农田行为职责的，依法给予处分。
处分对象及认定核对
-/
def check_e86f86c458f6_23 : Rule :=
  ⟨"嘎查村民委员会成员未依法履行制止和报告违法占用或者破坏永久基本农田行为职责的", "依法给予处分", .discipline⟩
theorem rule_e86f86c458f6_23 (e : Evidence) :
    inspectCase check_e86f86c458f6_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e86f86c458f6_23.situation = .yes ∧ e.responseScope check_e86f86c458f6_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e86f86c458f6_23.branch e = .yes ∧
    e.record check_e86f86c458f6_23.branch check_e86f86c458f6_23.response = .yes :=
  documented_iff check_e86f86c458f6_23 e
example : tests check_e86f86c458f6_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
