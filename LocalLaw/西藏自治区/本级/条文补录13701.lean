import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第四十二条（节选）　违反本条例规定的，依照《中华人民共和国就业促进法》《人力资源市场暂行条例》等有关规定予以处罚。
处理依据转引核对
-/
def check_be873c80843f_42 : Rule :=
  ⟨"违反本条例规定的", "依照《中华人民共和国就业促进法》《人力资源市场暂行条例》等有关规定予以处罚", .refer⟩
theorem rule_be873c80843f_42 (e : Evidence) :
    inspectCase check_be873c80843f_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_be873c80843f_42.situation = .yes ∧ e.responseScope check_be873c80843f_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_be873c80843f_42.branch e = .yes ∧
    e.record check_be873c80843f_42.branch check_be873c80843f_42.response = .yes :=
  documented_iff check_be873c80843f_42 e
example : tests check_be873c80843f_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第五十五条（节选）　违反本条例规定，各级人民政府、有关部门不履行优化营商环境职责，损害营商环境的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_dcc6233eef38_55 : Rule :=
  ⟨"违反本条例规定，各级人民政府、有关部门不履行优化营商环境职责，损害营商环境的", "由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分", .rectify⟩
theorem rule_dcc6233eef38_55 (e : Evidence) :
    inspectCase check_dcc6233eef38_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dcc6233eef38_55.situation = .yes ∧ e.responseScope check_dcc6233eef38_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dcc6233eef38_55.branch e = .yes ∧
    e.record check_dcc6233eef38_55.branch check_dcc6233eef38_55.response = .yes :=
  documented_iff check_dcc6233eef38_55 e
example : tests check_dcc6233eef38_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第二十八条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_3f3efb4dc3c9_28 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_3f3efb4dc3c9_28 (e : Evidence) :
    inspectCase check_3f3efb4dc3c9_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f3efb4dc3c9_28.situation = .yes ∧ e.responseScope check_3f3efb4dc3c9_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f3efb4dc3c9_28.branch e = .yes ∧
    e.record check_3f3efb4dc3c9_28.branch check_3f3efb4dc3c9_28.response = .yes :=
  documented_iff check_3f3efb4dc3c9_28 e
example : tests check_3f3efb4dc3c9_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第五十条（节选）　司法行政部门工作人员在司法鉴定管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_81acc089d611_50 : Rule :=
  ⟨"司法行政部门工作人员在司法鉴定管理工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_81acc089d611_50 (e : Evidence) :
    inspectCase check_81acc089d611_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81acc089d611_50.situation = .yes ∧ e.responseScope check_81acc089d611_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81acc089d611_50.branch e = .yes ∧
    e.record check_81acc089d611_50.branch check_81acc089d611_50.response = .yes :=
  documented_iff check_81acc089d611_50 e
example : tests check_81acc089d611_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第七十六条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律法规已有规定的，从其规定。
处理依据转引核对
-/
def check_72b689561d53_76 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，其他法律法规已有规定的", "从其规定", .refer⟩
theorem rule_72b689561d53_76 (e : Evidence) :
    inspectCase check_72b689561d53_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_72b689561d53_76.situation = .yes ∧ e.responseScope check_72b689561d53_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_72b689561d53_76.branch e = .yes ∧
    e.record check_72b689561d53_76.branch check_72b689561d53_76.response = .yes :=
  documented_iff check_72b689561d53_76 e
example : tests check_72b689561d53_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第五十六条（节选）　适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本办法规定送适龄儿童、少年接受义务教育的，由当地乡镇人民政府或者县级人民政府教育行政部门给予批评教育，责令限期改正。
责令事项及前提核对
-/
def check_b7c3d480147a_56 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本办法规定送适龄儿童、少年接受义务教育的", "由当地乡镇人民政府或者县级人民政府教育行政部门给予批评教育，责令限期改正", .rectify⟩
theorem rule_b7c3d480147a_56 (e : Evidence) :
    inspectCase check_b7c3d480147a_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7c3d480147a_56.situation = .yes ∧ e.responseScope check_b7c3d480147a_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7c3d480147a_56.branch e = .yes ∧
    e.record check_b7c3d480147a_56.branch check_b7c3d480147a_56.response = .yes :=
  documented_iff check_b7c3d480147a_56 e
example : tests check_b7c3d480147a_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第五十九条（节选）　违反《中华人民共和国义务教育法》和本办法规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_b7c3d480147a_59 : Rule :=
  ⟨"违反《中华人民共和国义务教育法》和本办法规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b7c3d480147a_59 (e : Evidence) :
    inspectCase check_b7c3d480147a_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7c3d480147a_59.situation = .yes ∧ e.responseScope check_b7c3d480147a_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7c3d480147a_59.branch e = .yes ∧
    e.record check_b7c3d480147a_59.branch check_b7c3d480147a_59.response = .yes :=
  documented_iff check_b7c3d480147a_59 e
example : tests check_b7c3d480147a_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第三十九条（节选）　农牧民专业合作社理事长、理事、管理人员等弄虚作假骗取国家财政补助资金，侵占、挪用、私分农牧民专业合作社财产，或者侵害其他成员合法权益的，依法追究法律责任。
追责前提及认定核对
-/
def check_d65b11640eb8_39 : Rule :=
  ⟨"农牧民专业合作社理事长、理事、管理人员等弄虚作假骗取国家财政补助资金，侵占、挪用、私分农牧民专业合作社财产，或者侵害其他成员合法权益的", "依法追究法律责任", .liability⟩
theorem rule_d65b11640eb8_39 (e : Evidence) :
    inspectCase check_d65b11640eb8_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d65b11640eb8_39.situation = .yes ∧ e.responseScope check_d65b11640eb8_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d65b11640eb8_39.branch e = .yes ∧
    e.record check_d65b11640eb8_39.branch check_d65b11640eb8_39.response = .yes :=
  documented_iff check_d65b11640eb8_39 e
example : tests check_d65b11640eb8_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第四十一条（节选）　违反本办法规定，本办法未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_d65b11640eb8_41 : Rule :=
  ⟨"违反本办法规定，本办法未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_d65b11640eb8_41 (e : Evidence) :
    inspectCase check_d65b11640eb8_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d65b11640eb8_41.situation = .yes ∧ e.responseScope check_d65b11640eb8_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d65b11640eb8_41.branch e = .yes ∧
    e.record check_d65b11640eb8_41.branch check_d65b11640eb8_41.response = .yes :=
  documented_iff check_d65b11640eb8_41 e
example : tests check_d65b11640eb8_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第三十八条（节选）　违反本条例规定，国家机关工作人员在国家安全工作和涉及国家安全的活动中，不履行国家安全职责，滥用职权、玩忽职守、徇私舞弊的，依法追究法律责任。
追责前提及认定核对
-/
def check_c64de994d8bc_38 : Rule :=
  ⟨"违反本条例规定，国家机关工作人员在国家安全工作和涉及国家安全的活动中，不履行国家安全职责，滥用职权、玩忽职守、徇私舞弊的", "依法追究法律责任", .liability⟩
theorem rule_c64de994d8bc_38 (e : Evidence) :
    inspectCase check_c64de994d8bc_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c64de994d8bc_38.situation = .yes ∧ e.responseScope check_c64de994d8bc_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c64de994d8bc_38.branch e = .yes ∧
    e.record check_c64de994d8bc_38.branch check_c64de994d8bc_38.response = .yes :=
  documented_iff check_c64de994d8bc_38 e
example : tests check_c64de994d8bc_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第五十三条（节选）　违反本办法规定，本办法未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_b0e19c782bc7_53 : Rule :=
  ⟨"违反本办法规定，本办法未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_b0e19c782bc7_53 (e : Evidence) :
    inspectCase check_b0e19c782bc7_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b0e19c782bc7_53.situation = .yes ∧ e.responseScope check_b0e19c782bc7_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b0e19c782bc7_53.branch e = .yes ∧
    e.record check_b0e19c782bc7_53.branch check_b0e19c782bc7_53.response = .yes :=
  documented_iff check_b0e19c782bc7_53 e
example : tests check_b0e19c782bc7_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第四十七条（节选）　违反本办法规定，应当给予处罚的其他行为，依照有关法律、法规予以处罚；造成财产损失或者其他损害的，依法承担民事责任；涉嫌犯罪的，移交司法机关处理。
处罚条件及认定核对
-/
def check_c06d4353a3e2_47 : Rule :=
  ⟨"违反本办法规定", "应当给予处罚的其他行为，依照有关法律、法规予以处罚", .impose⟩
theorem rule_c06d4353a3e2_47 (e : Evidence) :
    inspectCase check_c06d4353a3e2_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c06d4353a3e2_47.situation = .yes ∧ e.responseScope check_c06d4353a3e2_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c06d4353a3e2_47.branch e = .yes ∧
    e.record check_c06d4353a3e2_47.branch check_c06d4353a3e2_47.response = .yes :=
  documented_iff check_c06d4353a3e2_47 e
example : tests check_c06d4353a3e2_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第七十二条（节选）　违反本办法规定，本办法未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_4bf38e4a815f_72 : Rule :=
  ⟨"违反本办法规定，本办法未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_4bf38e4a815f_72 (e : Evidence) :
    inspectCase check_4bf38e4a815f_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4bf38e4a815f_72.situation = .yes ∧ e.responseScope check_4bf38e4a815f_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4bf38e4a815f_72.branch e = .yes ∧
    e.record check_4bf38e4a815f_72.branch check_4bf38e4a815f_72.response = .yes :=
  documented_iff check_4bf38e4a815f_72 e
example : tests check_4bf38e4a815f_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第五十四条（节选）　违反本办法规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_2baa97a9bbce_54 : Rule :=
  ⟨"违反本办法规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2baa97a9bbce_54 (e : Evidence) :
    inspectCase check_2baa97a9bbce_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2baa97a9bbce_54.situation = .yes ∧ e.responseScope check_2baa97a9bbce_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2baa97a9bbce_54.branch e = .yes ∧
    e.record check_2baa97a9bbce_54.branch check_2baa97a9bbce_54.response = .yes :=
  documented_iff check_2baa97a9bbce_54 e
example : tests check_2baa97a9bbce_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第六十四条（节选）　违反本办法规定，应当承担法律责任的其他行为，依照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_1dfd55235607_64 : Rule :=
  ⟨"违反本办法规定", "应当承担法律责任的其他行为，依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_1dfd55235607_64 (e : Evidence) :
    inspectCase check_1dfd55235607_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1dfd55235607_64.situation = .yes ∧ e.responseScope check_1dfd55235607_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1dfd55235607_64.branch e = .yes ∧
    e.record check_1dfd55235607_64.branch check_1dfd55235607_64.response = .yes :=
  documented_iff check_1dfd55235607_64 e
example : tests check_1dfd55235607_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第九条（节选）　消费者在购买、使用商品或者接受服务时，其生命健康权、姓名权、肖像权、名誉权、荣誉权和个人隐私等人身权或者财产受到损害的，有权要求经营者停止侵害、恢复名誉、消除影响、赔礼道歉，并赔偿损失。
赔偿和致损归属核对
-/
def check_eb986fca3ed3_9 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务时，其生命健康权、姓名权、肖像权、名誉权、荣誉权和个人隐私等人身权或者财产受到损害的", "有权要求经营者停止侵害、恢复名誉、消除影响、赔礼道歉，并赔偿损失", .compensate⟩
theorem rule_eb986fca3ed3_9 (e : Evidence) :
    inspectCase check_eb986fca3ed3_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb986fca3ed3_9.situation = .yes ∧ e.responseScope check_eb986fca3ed3_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb986fca3ed3_9.branch e = .yes ∧
    e.record check_eb986fca3ed3_9.branch check_eb986fca3ed3_9.response = .yes :=
  documented_iff check_eb986fca3ed3_9 e
example : tests check_eb986fca3ed3_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第三十八条（节选）　卫生计生行政部门及其工作人员在献血、用血的监督管理工作中，玩忽职守，造成严重后果，尚不构成犯罪的，依法给予行政处分；涉嫌犯罪的，移送司法机关处理。
处分对象及认定核对
-/
def check_942944ab0fa6_38 : Rule :=
  ⟨"卫生计生行政部门及其工作人员在献血、用血的监督管理工作中，玩忽职守，造成严重后果，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_942944ab0fa6_38 (e : Evidence) :
    inspectCase check_942944ab0fa6_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_942944ab0fa6_38.situation = .yes ∧ e.responseScope check_942944ab0fa6_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_942944ab0fa6_38.branch e = .yes ∧
    e.record check_942944ab0fa6_38.branch check_942944ab0fa6_38.response = .yes :=
  documented_iff check_942944ab0fa6_38 e
example : tests check_942944ab0fa6_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第六十三条（节选）　矿山安全监督人员和安全管理人员滥用职权，玩忽职守，徇私舞弊，构成犯罪的，依法追究刑事责任；不构成犯罪的，由所在单位或上级机关给予行政处分。
追责前提及认定核对
-/
def check_6dd67b2d6b66_63 : Rule :=
  ⟨"矿山安全监督人员和安全管理人员滥用职权，玩忽职守，徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6dd67b2d6b66_63 (e : Evidence) :
    inspectCase check_6dd67b2d6b66_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6dd67b2d6b66_63.situation = .yes ∧ e.responseScope check_6dd67b2d6b66_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6dd67b2d6b66_63.branch e = .yes ∧
    e.record check_6dd67b2d6b66_63.branch check_6dd67b2d6b66_63.response = .yes :=
  documented_iff check_6dd67b2d6b66_63 e
example : tests check_6dd67b2d6b66_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第三十八条（节选）　违反本办法规定，本办法未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_6a78d5be8e88_38 : Rule :=
  ⟨"违反本办法规定，本办法未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_6a78d5be8e88_38 (e : Evidence) :
    inspectCase check_6a78d5be8e88_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6a78d5be8e88_38.situation = .yes ∧ e.responseScope check_6a78d5be8e88_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6a78d5be8e88_38.branch e = .yes ∧
    e.record check_6a78d5be8e88_38.branch check_6a78d5be8e88_38.response = .yes :=
  documented_iff check_6a78d5be8e88_38 e
example : tests check_6a78d5be8e88_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第五十六条（节选）　违反本办法其他规定的，依照法律法规的相关规定处罚。
处理依据转引核对
-/
def check_8d22e6f31869_56 : Rule :=
  ⟨"违反本办法其他规定的", "依照法律法规的相关规定处罚", .refer⟩
theorem rule_8d22e6f31869_56 (e : Evidence) :
    inspectCase check_8d22e6f31869_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8d22e6f31869_56.situation = .yes ∧ e.responseScope check_8d22e6f31869_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8d22e6f31869_56.branch e = .yes ∧
    e.record check_8d22e6f31869_56.branch check_8d22e6f31869_56.response = .yes :=
  documented_iff check_8d22e6f31869_56 e
example : tests check_8d22e6f31869_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第六十九条（节选）　违反本办法第二十条规定，未按照要求建设专用地震监测台网或者强震动监测设施的，由县级以上人民政府负责管理地震工作的部门或者机构责令改正,采取相应的补救措施；逾期不改正的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
责令事项及前提核对
-/
def check_c8a4fd7ea7a5_69 : Rule :=
  ⟨"违反本办法第二十条规定，未按照要求建设专用地震监测台网或者强震动监测设施的", "由县级以上人民政府负责管理地震工作的部门或者机构责令改正,采取相应的补救措施", .rectify⟩
theorem rule_c8a4fd7ea7a5_69 (e : Evidence) :
    inspectCase check_c8a4fd7ea7a5_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8a4fd7ea7a5_69.situation = .yes ∧ e.responseScope check_c8a4fd7ea7a5_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8a4fd7ea7a5_69.branch e = .yes ∧
    e.record check_c8a4fd7ea7a5_69.branch check_c8a4fd7ea7a5_69.response = .yes :=
  documented_iff check_c8a4fd7ea7a5_69 e
example : tests check_c8a4fd7ea7a5_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第二十四条（节选）　对违反《中华人民共和国集会游行示威法》和本办法的，依法追究法律责任。
追责前提及认定核对
-/
def check_c081b77cdcfa_24 : Rule :=
  ⟨"对违反《中华人民共和国集会游行示威法》和本办法的", "依法追究法律责任", .liability⟩
theorem rule_c081b77cdcfa_24 (e : Evidence) :
    inspectCase check_c081b77cdcfa_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c081b77cdcfa_24.situation = .yes ∧ e.responseScope check_c081b77cdcfa_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c081b77cdcfa_24.branch e = .yes ∧
    e.record check_c081b77cdcfa_24.branch check_c081b77cdcfa_24.response = .yes :=
  documented_iff check_c081b77cdcfa_24 e
example : tests check_c081b77cdcfa_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第四十九条（节选）　违反本办法规定，本办法未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_ded72bf6e466_49 : Rule :=
  ⟨"违反本办法规定，本办法未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_ded72bf6e466_49 (e : Evidence) :
    inspectCase check_ded72bf6e466_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ded72bf6e466_49.situation = .yes ∧ e.responseScope check_ded72bf6e466_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ded72bf6e466_49.branch e = .yes ∧
    e.record check_ded72bf6e466_49.branch check_ded72bf6e466_49.response = .yes :=
  documented_iff check_ded72bf6e466_49 e
example : tests check_ded72bf6e466_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第三十一条（节选）　违反本条例第十二条第十二项、第十三条、第十四条第一款规定的，依照《中华人民共和国文物保护法》的有关规定予以处罚。
处理依据转引核对
-/
def check_bc75d3aab00d_31 : Rule :=
  ⟨"违反本条例第十二条第十二项、第十三条、第十四条第一款规定的", "依照《中华人民共和国文物保护法》的有关规定予以处罚", .refer⟩
theorem rule_bc75d3aab00d_31 (e : Evidence) :
    inspectCase check_bc75d3aab00d_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc75d3aab00d_31.situation = .yes ∧ e.responseScope check_bc75d3aab00d_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc75d3aab00d_31.branch e = .yes ∧
    e.record check_bc75d3aab00d_31.branch check_bc75d3aab00d_31.response = .yes :=
  documented_iff check_bc75d3aab00d_31 e
example : tests check_bc75d3aab00d_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第三十二条（节选）　违反本条例第二十三条第一款规定的，由自治区文物行政部门责令停止违法行为，没收违法所得，并追究文物保护管理机构相关责任人的责任；涉嫌犯罪的，移送司法机关处理。
责令事项及前提核对
-/
def check_bc75d3aab00d_32 : Rule :=
  ⟨"违反本条例第二十三条第一款规定的", "由自治区文物行政部门责令停止违法行为，没收违法所得，并追究文物保护管理机构相关责任人的责任", .rectify⟩
theorem rule_bc75d3aab00d_32 (e : Evidence) :
    inspectCase check_bc75d3aab00d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc75d3aab00d_32.situation = .yes ∧ e.responseScope check_bc75d3aab00d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc75d3aab00d_32.branch e = .yes ∧
    e.record check_bc75d3aab00d_32.branch check_bc75d3aab00d_32.response = .yes :=
  documented_iff check_bc75d3aab00d_32 e
example : tests check_bc75d3aab00d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第二十五条（节选）　违反本条例规定的行为，依照有关法律、法规进行处分、处罚。
处理依据转引核对
-/
def check_c480ad08e44b_25 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规进行处分、处罚", .refer⟩
theorem rule_c480ad08e44b_25 (e : Evidence) :
    inspectCase check_c480ad08e44b_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c480ad08e44b_25.situation = .yes ∧ e.responseScope check_c480ad08e44b_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c480ad08e44b_25.branch e = .yes ∧
    e.record check_c480ad08e44b_25.branch check_c480ad08e44b_25.response = .yes :=
  documented_iff check_c480ad08e44b_25 e
example : tests check_c480ad08e44b_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第七十二条（节选）　县级以上人民政府对文化市场行政主管部门及其工作人员违反本条例规定的，应当予以通报批评，对负责人、直接责任人依法给予行政处分；情节严重的，依法给予降级、撤职或者开除。
处分对象及认定核对
-/
def check_b62d991f8e76_72 : Rule :=
  ⟨"县级以上人民政府对文化市场行政主管部门及其工作人员违反本条例规定的", "应当予以通报批评，对负责人、直接责任人依法给予行政处分", .discipline⟩
theorem rule_b62d991f8e76_72 (e : Evidence) :
    inspectCase check_b62d991f8e76_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b62d991f8e76_72.situation = .yes ∧ e.responseScope check_b62d991f8e76_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b62d991f8e76_72.branch e = .yes ∧
    e.record check_b62d991f8e76_72.branch check_b62d991f8e76_72.response = .yes :=
  documented_iff check_b62d991f8e76_72 e
example : tests check_b62d991f8e76_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第七十三条（节选）　违反本条例规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_b62d991f8e76_73 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b62d991f8e76_73 (e : Evidence) :
    inspectCase check_b62d991f8e76_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b62d991f8e76_73.situation = .yes ∧ e.responseScope check_b62d991f8e76_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b62d991f8e76_73.branch e = .yes ∧
    e.record check_b62d991f8e76_73.branch check_b62d991f8e76_73.response = .yes :=
  documented_iff check_b62d991f8e76_73 e
example : tests check_b62d991f8e76_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第四十九条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_a8e2555458c8_49 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_a8e2555458c8_49 (e : Evidence) :
    inspectCase check_a8e2555458c8_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a8e2555458c8_49.situation = .yes ∧ e.responseScope check_a8e2555458c8_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a8e2555458c8_49.branch e = .yes ∧
    e.record check_a8e2555458c8_49.branch check_a8e2555458c8_49.response = .yes :=
  documented_iff check_a8e2555458c8_49 e
example : tests check_a8e2555458c8_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第四十八条（节选）　气象主管机构和有关部门的工作人员在气候资源开发利用和保护工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，由相关部门依法给予行政处分。
处分对象及认定核对
-/
def check_94a51d5fa0e1_48 : Rule :=
  ⟨"气象主管机构和有关部门的工作人员在气候资源开发利用和保护工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "由相关部门依法给予行政处分", .discipline⟩
theorem rule_94a51d5fa0e1_48 (e : Evidence) :
    inspectCase check_94a51d5fa0e1_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94a51d5fa0e1_48.situation = .yes ∧ e.responseScope check_94a51d5fa0e1_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94a51d5fa0e1_48.branch e = .yes ∧
    e.record check_94a51d5fa0e1_48.branch check_94a51d5fa0e1_48.response = .yes :=
  documented_iff check_94a51d5fa0e1_48 e
example : tests check_94a51d5fa0e1_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第六十一条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_1b3607fc53e0_61 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_1b3607fc53e0_61 (e : Evidence) :
    inspectCase check_1b3607fc53e0_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b3607fc53e0_61.situation = .yes ∧ e.responseScope check_1b3607fc53e0_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b3607fc53e0_61.branch e = .yes ∧
    e.record check_1b3607fc53e0_61.branch check_1b3607fc53e0_61.response = .yes :=
  documented_iff check_1b3607fc53e0_61 e
example : tests check_1b3607fc53e0_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第四十四条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_b60c080c7ac0_44 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_b60c080c7ac0_44 (e : Evidence) :
    inspectCase check_b60c080c7ac0_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b60c080c7ac0_44.situation = .yes ∧ e.responseScope check_b60c080c7ac0_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b60c080c7ac0_44.branch e = .yes ∧
    e.record check_b60c080c7ac0_44.branch check_b60c080c7ac0_44.response = .yes :=
  documented_iff check_b60c080c7ac0_44 e
example : tests check_b60c080c7ac0_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第四十三条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_78fb7a790ec8_43 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_78fb7a790ec8_43 (e : Evidence) :
    inspectCase check_78fb7a790ec8_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_78fb7a790ec8_43.situation = .yes ∧ e.responseScope check_78fb7a790ec8_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_78fb7a790ec8_43.branch e = .yes ∧
    e.record check_78fb7a790ec8_43.branch check_78fb7a790ec8_43.response = .yes :=
  documented_iff check_78fb7a790ec8_43 e
example : tests check_78fb7a790ec8_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第三十一条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_f134837770a5_31 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_f134837770a5_31 (e : Evidence) :
    inspectCase check_f134837770a5_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f134837770a5_31.situation = .yes ∧ e.responseScope check_f134837770a5_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f134837770a5_31.branch e = .yes ∧
    e.record check_f134837770a5_31.branch check_f134837770a5_31.response = .yes :=
  documented_iff check_f134837770a5_31 e
example : tests check_f134837770a5_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第六十二条（节选）　违反本条例规定，不办理勘查许可证、采矿许可证变更登记或者注销登记手续的，责令改正；逾期不改正的，吊销勘查许可证、采矿许可证。
责令事项及前提核对
-/
def check_94352a7cabee_62 : Rule :=
  ⟨"违反本条例规定，不办理勘查许可证、采矿许可证变更登记或者注销登记手续的", "责令改正", .rectify⟩
theorem rule_94352a7cabee_62 (e : Evidence) :
    inspectCase check_94352a7cabee_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94352a7cabee_62.situation = .yes ∧ e.responseScope check_94352a7cabee_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94352a7cabee_62.branch e = .yes ∧
    e.record check_94352a7cabee_62.branch check_94352a7cabee_62.response = .yes :=
  documented_iff check_94352a7cabee_62 e
example : tests check_94352a7cabee_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第六十六条（节选）　违反本条例第四十九条、第五十条、第五十一条规定的，依照有关法律、法规规定处罚；给他人的生产、生活造成损失的，依法给予赔偿。
处理依据转引核对
-/
def check_94352a7cabee_66 : Rule :=
  ⟨"违反本条例第四十九条、第五十条、第五十一条规定的", "依照有关法律、法规规定处罚", .refer⟩
theorem rule_94352a7cabee_66 (e : Evidence) :
    inspectCase check_94352a7cabee_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94352a7cabee_66.situation = .yes ∧ e.responseScope check_94352a7cabee_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94352a7cabee_66.branch e = .yes ∧
    e.record check_94352a7cabee_66.branch check_94352a7cabee_66.response = .yes :=
  documented_iff check_94352a7cabee_66 e
example : tests check_94352a7cabee_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第三十九条（节选）　对打击报复职工代表、侵犯其合法权益，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_573444d651a1_39 : Rule :=
  ⟨"对打击报复职工代表、侵犯其合法权益，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_573444d651a1_39 (e : Evidence) :
    inspectCase check_573444d651a1_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_573444d651a1_39.situation = .yes ∧ e.responseScope check_573444d651a1_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_573444d651a1_39.branch e = .yes ∧
    e.record check_573444d651a1_39.branch check_573444d651a1_39.response = .yes :=
  documented_iff check_573444d651a1_39 e
example : tests check_573444d651a1_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第七十七条（节选）　未经批准，擅自挖掘道路、占用道路施工或者从事其他影响道路交通安全活动的，由道路主管部门责令停止违法行为，并恢复原状；致使通行的人员、车辆及其他财产遭受损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_cd73cbb174f5_77 : Rule :=
  ⟨"未经批准，擅自挖掘道路、占用道路施工或者从事其他影响道路交通安全活动的", "由道路主管部门责令停止违法行为，并恢复原状", .rectify⟩
theorem rule_cd73cbb174f5_77 (e : Evidence) :
    inspectCase check_cd73cbb174f5_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd73cbb174f5_77.situation = .yes ∧ e.responseScope check_cd73cbb174f5_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd73cbb174f5_77.branch e = .yes ∧
    e.record check_cd73cbb174f5_77.branch check_cd73cbb174f5_77.response = .yes :=
  documented_iff check_cd73cbb174f5_77 e
example : tests check_cd73cbb174f5_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第六十一条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_0ee86020247a_61 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_0ee86020247a_61 (e : Evidence) :
    inspectCase check_0ee86020247a_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ee86020247a_61.situation = .yes ∧ e.responseScope check_0ee86020247a_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ee86020247a_61.branch e = .yes ∧
    e.record check_0ee86020247a_61.branch check_0ee86020247a_61.response = .yes :=
  documented_iff check_0ee86020247a_61 e
example : tests check_0ee86020247a_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第五十八条（节选）　邮政企业、快递企业违反本条例第二十三条第一款、第二款规定，不建立或者不执行收寄验视制度或者寄递国家禁止寄递物品的，对邮政企业直接负责的主管人员和其他直接责任人员给予处分；对快递企业，邮政管理机构可以责令停业整顿直至吊销其快递业务经营许可证。
处分对象及认定核对
-/
def check_0d2d1d5d9e34_58 : Rule :=
  ⟨"邮政企业、快递企业违反本条例第二十三条第一款、第二款规定，不建立或者不执行收寄验视制度或者寄递国家禁止寄递物品的", "对邮政企业直接负责的主管人员和其他直接责任人员给予处分", .discipline⟩
theorem rule_0d2d1d5d9e34_58 (e : Evidence) :
    inspectCase check_0d2d1d5d9e34_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d2d1d5d9e34_58.situation = .yes ∧ e.responseScope check_0d2d1d5d9e34_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d2d1d5d9e34_58.branch e = .yes ∧
    e.record check_0d2d1d5d9e34_58.branch check_0d2d1d5d9e34_58.response = .yes :=
  documented_iff check_0d2d1d5d9e34_58 e
example : tests check_0d2d1d5d9e34_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第六十三条（节选）　违反本条例规定，邮政管理机构工作人员在监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_0d2d1d5d9e34_63 : Rule :=
  ⟨"违反本条例规定，邮政管理机构工作人员在监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0d2d1d5d9e34_63 (e : Evidence) :
    inspectCase check_0d2d1d5d9e34_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d2d1d5d9e34_63.situation = .yes ∧ e.responseScope check_0d2d1d5d9e34_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d2d1d5d9e34_63.branch e = .yes ∧
    e.record check_0d2d1d5d9e34_63.branch check_0d2d1d5d9e34_63.response = .yes :=
  documented_iff check_0d2d1d5d9e34_63 e
example : tests check_0d2d1d5d9e34_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第五十九条（节选）　违反本条例第三十二条第一款、第三十三条、第三十五条、第三十七条规定的，由邮电通信主管部门或其授权的邮电部门责令恢复原状、承担修复费用和赔偿阻断通信所造成的经济损失；构成犯罪的，由司法机关追究刑事责任。
责令事项及前提核对
-/
def check_c351da1cef2c_59 : Rule :=
  ⟨"违反本条例第三十二条第一款、第三十三条、第三十五条、第三十七条规定的", "由邮电通信主管部门或其授权的邮电部门责令恢复原状、承担修复费用和赔偿阻断通信所造成的经济损失", .rectify⟩
theorem rule_c351da1cef2c_59 (e : Evidence) :
    inspectCase check_c351da1cef2c_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c351da1cef2c_59.situation = .yes ∧ e.responseScope check_c351da1cef2c_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c351da1cef2c_59.branch e = .yes ∧
    e.record check_c351da1cef2c_59.branch check_c351da1cef2c_59.response = .yes :=
  documented_iff check_c351da1cef2c_59 e
example : tests check_c351da1cef2c_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第六十二条（节选）　违反本条例第五十条第(一)款规定的，由邮电通信主管部门或其授权的邮电部门责令限期缴纳和足额缴纳，并加收滞纳金；欠资邮件予以退回；逾期仍不缴纳和不足额缴纳的，停止提供使用邮电业务。
责令事项及前提核对
-/
def check_c351da1cef2c_62 : Rule :=
  ⟨"违反本条例第五十条第(一)款规定的", "由邮电通信主管部门或其授权的邮电部门责令限期缴纳和足额缴纳，并加收滞纳金", .rectify⟩
theorem rule_c351da1cef2c_62 (e : Evidence) :
    inspectCase check_c351da1cef2c_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c351da1cef2c_62.situation = .yes ∧ e.responseScope check_c351da1cef2c_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c351da1cef2c_62.branch e = .yes ∧
    e.record check_c351da1cef2c_62.branch check_c351da1cef2c_62.response = .yes :=
  documented_iff check_c351da1cef2c_62 e
example : tests check_c351da1cef2c_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
