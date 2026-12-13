import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第四十二条（节选）　违反本办法第三十六条、第三十七条规定，泄露、篡改或者非法使用、公开不动产登记资料、登记信息，给他人造成损害的，依法承担赔偿责任；对有关责任人员依法给予处理；有关责任人员构成犯罪的，依法追究刑事责任。
赔偿和致损归属核对
-/
def check_7def60b050f4_42 : Rule :=
  ⟨"违反本办法第三十六条、第三十七条规定，泄露、篡改或者非法使用、公开不动产登记资料、登记信息，给他人造成损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_7def60b050f4_42 (e : Evidence) :
    inspectCase check_7def60b050f4_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7def60b050f4_42.situation = .yes ∧ e.responseScope check_7def60b050f4_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7def60b050f4_42.branch e = .yes ∧
    e.record check_7def60b050f4_42.branch check_7def60b050f4_42.response = .yes :=
  documented_iff check_7def60b050f4_42 e
example : tests check_7def60b050f4_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第六十六条（节选）　相关行政主管部门或者单位违反本条例第九条、第四十二条、第四十四条、第四十六条的规定，怠于履行法定监管职责，对受委托主体或者承接主体未履行培训、指导、协调和监督职责，或者未及时履行行政协助义务的，由有权机关责令改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法追究责任。
责令事项及前提核对
-/
def check_d6ee9170b8fc_66 : Rule :=
  ⟨"相关行政主管部门或者单位违反本条例第九条、第四十二条、第四十四条、第四十六条的规定，怠于履行法定监管职责，对受委托主体或者承接主体未履行培训、指导、协调和监督职责，或者未及时履行行政协助义务的", "由有权机关责令改正、通报批评", .rectify⟩
theorem rule_d6ee9170b8fc_66 (e : Evidence) :
    inspectCase check_d6ee9170b8fc_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d6ee9170b8fc_66.situation = .yes ∧ e.responseScope check_d6ee9170b8fc_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d6ee9170b8fc_66.branch e = .yes ∧
    e.record check_d6ee9170b8fc_66.branch check_d6ee9170b8fc_66.response = .yes :=
  documented_iff check_d6ee9170b8fc_66 e
example : tests check_d6ee9170b8fc_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第六十七条（节选）　市、区人民政府财政部门、政府投资主管部门未按照本条例第五十二条规定的要求编制财政预算、政府投资重大项目计划的，由有权机关责令改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法追究责任。
责令事项及前提核对
-/
def check_d6ee9170b8fc_67 : Rule :=
  ⟨"市、区人民政府财政部门、政府投资主管部门未按照本条例第五十二条规定的要求编制财政预算、政府投资重大项目计划的", "由有权机关责令改正、通报批评", .rectify⟩
theorem rule_d6ee9170b8fc_67 (e : Evidence) :
    inspectCase check_d6ee9170b8fc_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d6ee9170b8fc_67.situation = .yes ∧ e.responseScope check_d6ee9170b8fc_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d6ee9170b8fc_67.branch e = .yes ∧
    e.record check_d6ee9170b8fc_67.branch check_d6ee9170b8fc_67.response = .yes :=
  documented_iff check_d6ee9170b8fc_67 e
example : tests check_d6ee9170b8fc_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第三十三条（节选）　停车场经营者违反本条例第十七条第二款规定，对非法占用无障碍停车位的行为未加劝阻的，由交通运输行政主管部门依照《中华人民共和国无障碍环境建设法》的有关规定予以处罚。
处罚条件及认定核对
-/
def check_bf1f06d0e7b9_33 : Rule :=
  ⟨"停车场经营者违反本条例第十七条第二款规定，对非法占用无障碍停车位的行为未加劝阻的", "由交通运输行政主管部门依照《中华人民共和国无障碍环境建设法》的有关规定予以处罚", .impose⟩
theorem rule_bf1f06d0e7b9_33 (e : Evidence) :
    inspectCase check_bf1f06d0e7b9_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf1f06d0e7b9_33.situation = .yes ∧ e.responseScope check_bf1f06d0e7b9_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf1f06d0e7b9_33.branch e = .yes ∧
    e.record check_bf1f06d0e7b9_33.branch check_bf1f06d0e7b9_33.response = .yes :=
  documented_iff check_bf1f06d0e7b9_33 e
example : tests check_bf1f06d0e7b9_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第六十条（节选）　违反本条例第二十九条第一款第二项规定，在历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落和历史建筑的核心保护范围和建设控制地带内新建污染环境的设施，或者现有污染环境的设施或者企业未按规定采取有效措施防治污染的，由生态环境部门按照环境保护有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_f9130055c8cc_60 : Rule :=
  ⟨"违反本条例第二十九条第一款第二项规定，在历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落和历史建筑的核心保护范围和建设控制地带内新建污染环境的设施，或者现有污染环境的设施或者企业未按规定采取有效措施防治污染的", "由生态环境部门按照环境保护有关法律、法规的规定予以处罚", .impose⟩
theorem rule_f9130055c8cc_60 (e : Evidence) :
    inspectCase check_f9130055c8cc_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9130055c8cc_60.situation = .yes ∧ e.responseScope check_f9130055c8cc_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9130055c8cc_60.branch e = .yes ∧
    e.record check_f9130055c8cc_60.branch check_f9130055c8cc_60.response = .yes :=
  documented_iff check_f9130055c8cc_60 e
example : tests check_f9130055c8cc_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第二十四条（节选）　国家机关、群团组织、事业单位、国有企业及其工作人员违反公务活动用餐管理规定，在公务接待、会议、培训、出差活动中造成餐饮浪费的，依法追究单位及相关责任人员责任。
追责前提及认定核对
-/
def check_dda2d2695802_24 : Rule :=
  ⟨"国家机关、群团组织、事业单位、国有企业及其工作人员违反公务活动用餐管理规定，在公务接待、会议、培训、出差活动中造成餐饮浪费的", "依法追究单位及相关责任人员责任", .liability⟩
theorem rule_dda2d2695802_24 (e : Evidence) :
    inspectCase check_dda2d2695802_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dda2d2695802_24.situation = .yes ∧ e.responseScope check_dda2d2695802_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dda2d2695802_24.branch e = .yes ∧
    e.record check_dda2d2695802_24.branch check_dda2d2695802_24.response = .yes :=
  documented_iff check_dda2d2695802_24 e
example : tests check_dda2d2695802_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第三十条（节选）　有关部门及其工作人员违反本条例规定，未依法履行职责的，由有权机关责令改正，对负有责任的主管人员和直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_dda2d2695802_30 : Rule :=
  ⟨"有关部门及其工作人员违反本条例规定，未依法履行职责的", "由有权机关责令改正，对负有责任的主管人员和直接责任人员依法给予处分", .rectify⟩
theorem rule_dda2d2695802_30 (e : Evidence) :
    inspectCase check_dda2d2695802_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dda2d2695802_30.situation = .yes ∧ e.responseScope check_dda2d2695802_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dda2d2695802_30.branch e = .yes ∧
    e.record check_dda2d2695802_30.branch check_dda2d2695802_30.response = .yes :=
  documented_iff check_dda2d2695802_30 e
example : tests check_dda2d2695802_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第七十三条（节选）　建设单位和个人违反本条例第五十四条规定，未经批准擅自改变建筑物规划许可或者不动产登记用途的，由有权查处机关责令限期改正；有违法所得的，没收违法所得；处建设工程造价百分之五以上百分之十以下的罚款。
责令事项及前提核对
-/
def check_394abda6a156_73 : Rule :=
  ⟨"建设单位和个人违反本条例第五十四条规定，未经批准擅自改变建筑物规划许可或者不动产登记用途的", "由有权查处机关责令限期改正", .rectify⟩
theorem rule_394abda6a156_73 (e : Evidence) :
    inspectCase check_394abda6a156_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_394abda6a156_73.situation = .yes ∧ e.responseScope check_394abda6a156_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_394abda6a156_73.branch e = .yes ∧
    e.record check_394abda6a156_73.branch check_394abda6a156_73.response = .yes :=
  documented_iff check_394abda6a156_73 e
example : tests check_394abda6a156_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第五十一条（节选）　违反本条例第二十二条第二款规定，本市巡游出租汽车提供起点、终点均不在指定区域内的客运服务的，由交通行政主管部门对经营者处以五千元以上二万元以下的罚款。
处罚条件及认定核对
-/
def check_78c65d315673_51 : Rule :=
  ⟨"违反本条例第二十二条第二款规定，本市巡游出租汽车提供起点、终点均不在指定区域内的客运服务的", "由交通行政主管部门对经营者处以五千元以上二万元以下的罚款", .impose⟩
theorem rule_78c65d315673_51 (e : Evidence) :
    inspectCase check_78c65d315673_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_78c65d315673_51.situation = .yes ∧ e.responseScope check_78c65d315673_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_78c65d315673_51.branch e = .yes ∧
    e.record check_78c65d315673_51.branch check_78c65d315673_51.response = .yes :=
  documented_iff check_78c65d315673_51 e
example : tests check_78c65d315673_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第五十三条（节选）　巡游出租汽车经营者违反本条例第二十六条第八项规定，本企业燃气巡游出租汽车车用气瓶的使用不符合相关法律、法规、规章以及安全技术规范、标准要求的，由负责质量技术监督工作的行政管理部门依照《中华人民共和国特种设备安全法》等相关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_78c65d315673_53 : Rule :=
  ⟨"巡游出租汽车经营者违反本条例第二十六条第八项规定，本企业燃气巡游出租汽车车用气瓶的使用不符合相关法律、法规、规章以及安全技术规范、标准要求的", "由负责质量技术监督工作的行政管理部门依照《中华人民共和国特种设备安全法》等相关法律、法规的规定处罚", .impose⟩
theorem rule_78c65d315673_53 (e : Evidence) :
    inspectCase check_78c65d315673_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_78c65d315673_53.situation = .yes ∧ e.responseScope check_78c65d315673_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_78c65d315673_53.branch e = .yes ∧
    e.record check_78c65d315673_53.branch check_78c65d315673_53.response = .yes :=
  documented_iff check_78c65d315673_53 e
example : tests check_78c65d315673_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第五十三条（节选）　单位和个人违反本条例，未经批准擅自举办幼儿园的，由区有关部门依照《中华人民共和国教育法》《中华人民共和国民办教育促进法》等法律法规的规定予以处罚。
处罚条件及认定核对
-/
def check_9d783a2744d0_53 : Rule :=
  ⟨"单位和个人违反本条例，未经批准擅自举办幼儿园的", "由区有关部门依照《中华人民共和国教育法》《中华人民共和国民办教育促进法》等法律法规的规定予以处罚", .impose⟩
theorem rule_9d783a2744d0_53 (e : Evidence) :
    inspectCase check_9d783a2744d0_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d783a2744d0_53.situation = .yes ∧ e.responseScope check_9d783a2744d0_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d783a2744d0_53.branch e = .yes ∧
    e.record check_9d783a2744d0_53.branch check_9d783a2744d0_53.response = .yes :=
  documented_iff check_9d783a2744d0_53 e
example : tests check_9d783a2744d0_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第四十九条（节选）　快递企业违反本条例第三十三条第一款规定，未按照相关规定停止使用不可降解塑料袋等一次性塑料制品，或者未向邮政管理部门报告塑料袋等一次性塑料制品的使用、回收情况的，由邮政管理部门依照《中华人民共和国固体废物污染环境防治法》予以处罚。
处罚条件及认定核对
-/
def check_66dcc5a3f5d9_49 : Rule :=
  ⟨"快递企业违反本条例第三十三条第一款规定，未按照相关规定停止使用不可降解塑料袋等一次性塑料制品，或者未向邮政管理部门报告塑料袋等一次性塑料制品的使用、回收情况的", "由邮政管理部门依照《中华人民共和国固体废物污染环境防治法》予以处罚", .impose⟩
theorem rule_66dcc5a3f5d9_49 (e : Evidence) :
    inspectCase check_66dcc5a3f5d9_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_66dcc5a3f5d9_49.situation = .yes ∧ e.responseScope check_66dcc5a3f5d9_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_66dcc5a3f5d9_49.branch e = .yes ∧
    e.record check_66dcc5a3f5d9_49.branch check_66dcc5a3f5d9_49.response = .yes :=
  documented_iff check_66dcc5a3f5d9_49 e
example : tests check_66dcc5a3f5d9_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第二十七条（节选）　违反本条例第十一条、第十二条规定，房地产中介服务人员受聘时未向市房地产行政主管部门申请办理注册或者变更注册登记的，责令限期改正，处以二千元的罚款。
责令事项及前提核对
-/
def check_b8ecd6139c28_27 : Rule :=
  ⟨"违反本条例第十一条、第十二条规定，房地产中介服务人员受聘时未向市房地产行政主管部门申请办理注册或者变更注册登记的", "责令限期改正，处以二千元的罚款", .rectify⟩
theorem rule_b8ecd6139c28_27 (e : Evidence) :
    inspectCase check_b8ecd6139c28_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b8ecd6139c28_27.situation = .yes ∧ e.responseScope check_b8ecd6139c28_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b8ecd6139c28_27.branch e = .yes ∧
    e.record check_b8ecd6139c28_27.branch check_b8ecd6139c28_27.response = .yes :=
  documented_iff check_b8ecd6139c28_27 e
example : tests check_b8ecd6139c28_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第二十六条（节选）　违反本条例第十一条规定，由本条例第三条第二款规定的相关行政管理部门或者本条例第三条第五款规定的单位对违法吸烟者责令立即改正，并处以五十元的罚款。
责令事项及前提核对
-/
def check_6da637f67460_26 : Rule :=
  ⟨"违反本条例第十一条规定", "由本条例第三条第二款规定的相关行政管理部门或者本条例第三条第五款规定的单位对违法吸烟者责令立即改正，并处以五十元的罚款", .rectify⟩
theorem rule_6da637f67460_26 (e : Evidence) :
    inspectCase check_6da637f67460_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6da637f67460_26.situation = .yes ∧ e.responseScope check_6da637f67460_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6da637f67460_26.branch e = .yes ∧
    e.record check_6da637f67460_26.branch check_6da637f67460_26.response = .yes :=
  documented_iff check_6da637f67460_26 e
example : tests check_6da637f67460_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第四十四条（节选）　违反本规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_e055e87aa3da_44 : Rule :=
  ⟨"违反本规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e055e87aa3da_44 (e : Evidence) :
    inspectCase check_e055e87aa3da_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e055e87aa3da_44.situation = .yes ∧ e.responseScope check_e055e87aa3da_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e055e87aa3da_44.branch e = .yes ∧
    e.record check_e055e87aa3da_44.branch check_e055e87aa3da_44.response = .yes :=
  documented_iff check_e055e87aa3da_44 e
example : tests check_e055e87aa3da_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第五十九条（节选）　违反本规定的相关规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_d166b0c88325_59 : Rule :=
  ⟨"违反本规定的相关规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_d166b0c88325_59 (e : Evidence) :
    inspectCase check_d166b0c88325_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d166b0c88325_59.situation = .yes ∧ e.responseScope check_d166b0c88325_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d166b0c88325_59.branch e = .yes ∧
    e.record check_d166b0c88325_59.branch check_d166b0c88325_59.response = .yes :=
  documented_iff check_d166b0c88325_59 e
example : tests check_d166b0c88325_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第三十条（节选）　违反本规定第二十二条第二款、第二十三条第二款规定，拒绝抽检或者弄虚作假的，由环境保护行政主管部门依照《中华人民共和国大气污染防治法》等有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_a1515c96c81a_30 : Rule :=
  ⟨"违反本规定第二十二条第二款、第二十三条第二款规定，拒绝抽检或者弄虚作假的", "由环境保护行政主管部门依照《中华人民共和国大气污染防治法》等有关法律、法规的规定处罚", .impose⟩
theorem rule_a1515c96c81a_30 (e : Evidence) :
    inspectCase check_a1515c96c81a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1515c96c81a_30.situation = .yes ∧ e.responseScope check_a1515c96c81a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1515c96c81a_30.branch e = .yes ∧
    e.record check_a1515c96c81a_30.branch check_a1515c96c81a_30.response = .yes :=
  documented_iff check_a1515c96c81a_30 e
example : tests check_a1515c96c81a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第五十三条（节选）　政府举办的残疾人康复服务机构违反本条例第十四条规定，不依法减免残疾人相关费用的，由残疾人联合会责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员给予处分。
责令事项及前提核对
-/
def check_44d37c6babfb_53 : Rule :=
  ⟨"政府举办的残疾人康复服务机构违反本条例第十四条规定，不依法减免残疾人相关费用的", "由残疾人联合会责令限期改正", .rectify⟩
theorem rule_44d37c6babfb_53 (e : Evidence) :
    inspectCase check_44d37c6babfb_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44d37c6babfb_53.situation = .yes ∧ e.responseScope check_44d37c6babfb_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44d37c6babfb_53.branch e = .yes ∧
    e.record check_44d37c6babfb_53.branch check_44d37c6babfb_53.response = .yes :=
  documented_iff check_44d37c6babfb_53 e
example : tests check_44d37c6babfb_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第五十条（节选）　违反本条例第十五条第二款规定，将不符合国家和地方标准的污水和废水排入公共污水管网的，由环境保护行政管理部门、水务行政主管部门依照《中华人民共和国水污染防治法》《城镇排水与污水处理条例》有关规定处罚。
处罚条件及认定核对
-/
def check_ec3525720597_50 : Rule :=
  ⟨"违反本条例第十五条第二款规定，将不符合国家和地方标准的污水和废水排入公共污水管网的", "由环境保护行政管理部门、水务行政主管部门依照《中华人民共和国水污染防治法》《城镇排水与污水处理条例》有关规定处罚", .impose⟩
theorem rule_ec3525720597_50 (e : Evidence) :
    inspectCase check_ec3525720597_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ec3525720597_50.situation = .yes ∧ e.responseScope check_ec3525720597_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ec3525720597_50.branch e = .yes ∧
    e.record check_ec3525720597_50.branch check_ec3525720597_50.response = .yes :=
  documented_iff check_ec3525720597_50 e
example : tests check_ec3525720597_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第五十三条（节选）　物业管理委员会办理物业管理相关事务时违反法律、法规等规定，损害业主共同利益的，区房屋行政主管部门应当责令限期改正，并通告全体业主。
责令事项及前提核对
-/
def check_0297df22a88d_53 : Rule :=
  ⟨"物业管理委员会办理物业管理相关事务时违反法律、法规等规定，损害业主共同利益的", "区房屋行政主管部门应当责令限期改正，并通告全体业主", .rectify⟩
theorem rule_0297df22a88d_53 (e : Evidence) :
    inspectCase check_0297df22a88d_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0297df22a88d_53.situation = .yes ∧ e.responseScope check_0297df22a88d_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0297df22a88d_53.branch e = .yes ∧
    e.record check_0297df22a88d_53.branch check_0297df22a88d_53.response = .yes :=
  documented_iff check_0297df22a88d_53 e
example : tests check_0297df22a88d_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第三十一条（节选）　违反本条例第二十二条规定，擅自采伐或者移植生态公益林范围内林木的，依照《中华人民共和国森林法》第三十九条、《中华人民共和国森林法实施条例》第三十八条、第三十九条的规定处罚。
处理依据转引核对
-/
def check_94541b94951b_31 : Rule :=
  ⟨"违反本条例第二十二条规定，擅自采伐或者移植生态公益林范围内林木的", "依照《中华人民共和国森林法》第三十九条、《中华人民共和国森林法实施条例》第三十八条、第三十九条的规定处罚", .refer⟩
theorem rule_94541b94951b_31 (e : Evidence) :
    inspectCase check_94541b94951b_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94541b94951b_31.situation = .yes ∧ e.responseScope check_94541b94951b_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94541b94951b_31.branch e = .yes ∧
    e.record check_94541b94951b_31.branch check_94541b94951b_31.response = .yes :=
  documented_iff check_94541b94951b_31 e
example : tests check_94541b94951b_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第三十七条（节选）　违反本条例其他规定的，依照《中华人民共和国科学技术普及法》、《广东省社会科学普及条例》和其他有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_4b067e99f7ea_37 : Rule :=
  ⟨"违反本条例其他规定的", "依照《中华人民共和国科学技术普及法》、《广东省社会科学普及条例》和其他有关法律、法规的规定予以处罚", .refer⟩
theorem rule_4b067e99f7ea_37 (e : Evidence) :
    inspectCase check_4b067e99f7ea_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b067e99f7ea_37.situation = .yes ∧ e.responseScope check_4b067e99f7ea_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b067e99f7ea_37.branch e = .yes ∧
    e.record check_4b067e99f7ea_37.branch check_4b067e99f7ea_37.response = .yes :=
  documented_iff check_4b067e99f7ea_37 e
example : tests check_4b067e99f7ea_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第五十六条（节选）　违反本条例第十四条第一款规定，擅自改变绿化用地面积、性质和用途或者破坏其地形、地貌、水体和植被的，责令限期改正，恢复原状，并按照改变的绿地面积处以该土地使用权基准地价三倍以上五倍以下的罚款；属划拨土地的，参考同类土地使用权基准地价处以三倍以上五倍以下的罚款。
责令事项及前提核对
-/
def check_68e198947cb1_56 : Rule :=
  ⟨"违反本条例第十四条第一款规定，擅自改变绿化用地面积、性质和用途或者破坏其地形、地貌、水体和植被的", "责令限期改正，恢复原状，并按照改变的绿地面积处以该土地使用权基准地价三倍以上五倍以下的罚款", .rectify⟩
theorem rule_68e198947cb1_56 (e : Evidence) :
    inspectCase check_68e198947cb1_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_68e198947cb1_56.situation = .yes ∧ e.responseScope check_68e198947cb1_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_68e198947cb1_56.branch e = .yes ∧
    e.record check_68e198947cb1_56.branch check_68e198947cb1_56.response = .yes :=
  documented_iff check_68e198947cb1_56 e
example : tests check_68e198947cb1_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第五十八条（节选）　违反本条例第二十四条第一款规定，绿化工程建设未按照有关标准和规范进行的，责令限期改正。
责令事项及前提核对
-/
def check_68e198947cb1_58 : Rule :=
  ⟨"违反本条例第二十四条第一款规定，绿化工程建设未按照有关标准和规范进行的", "责令限期改正", .rectify⟩
theorem rule_68e198947cb1_58 (e : Evidence) :
    inspectCase check_68e198947cb1_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_68e198947cb1_58.situation = .yes ∧ e.responseScope check_68e198947cb1_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_68e198947cb1_58.branch e = .yes ∧
    e.record check_68e198947cb1_58.branch check_68e198947cb1_58.response = .yes :=
  documented_iff check_68e198947cb1_58 e
example : tests check_68e198947cb1_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文节选
第十三条（节选）　教唆他人或提供条件给他人违反本规定的，按照其所教唆的行为或提供条件所实施的行为依照本规定第十条、第十一条、第十二条的规定予以处罚。
处理依据转引核对
-/
def check_3476dca8e565_13 : Rule :=
  ⟨"教唆他人或提供条件给他人违反本规定的", "按照其所教唆的行为或提供条件所实施的行为依照本规定第十条、第十一条、第十二条的规定予以处罚", .refer⟩
theorem rule_3476dca8e565_13 (e : Evidence) :
    inspectCase check_3476dca8e565_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3476dca8e565_13.situation = .yes ∧ e.responseScope check_3476dca8e565_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3476dca8e565_13.branch e = .yes ∧
    e.record check_3476dca8e565_13.branch check_3476dca8e565_13.response = .yes :=
  documented_iff check_3476dca8e565_13 e
example : tests check_3476dca8e565_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第四十四条（节选）　受理举报以及因职务行为接触举报线索的机关和单位及其工作人员违反本条例第三十九条第二款规定，泄露举报人身份信息和举报内容的，由其上级主管部门、监察机关或者所在单位责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_d5f65e098446_44 : Rule :=
  ⟨"受理举报以及因职务行为接触举报线索的机关和单位及其工作人员违反本条例第三十九条第二款规定，泄露举报人身份信息和举报内容的", "由其上级主管部门、监察机关或者所在单位责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_d5f65e098446_44 (e : Evidence) :
    inspectCase check_d5f65e098446_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5f65e098446_44.situation = .yes ∧ e.responseScope check_d5f65e098446_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5f65e098446_44.branch e = .yes ∧
    e.record check_d5f65e098446_44.branch check_d5f65e098446_44.response = .yes :=
  documented_iff check_d5f65e098446_44 e
example : tests check_d5f65e098446_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
