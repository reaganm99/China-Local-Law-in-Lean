import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第五十八条（节选）　国家机关及其工作人员未按照本条例的规定依法履行职责或者侵犯市场主体合法权益的，依法依规追究责任。
追责前提及认定核对
-/
def check_b0874dab98fa_58 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例的规定依法履行职责或者侵犯市场主体合法权益的", "依法依规追究责任", .liability⟩
theorem rule_b0874dab98fa_58 (e : Evidence) :
    inspectCase check_b0874dab98fa_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b0874dab98fa_58.situation = .yes ∧ e.responseScope check_b0874dab98fa_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b0874dab98fa_58.branch e = .yes ∧
    e.record check_b0874dab98fa_58.branch check_b0874dab98fa_58.response = .yes :=
  documented_iff check_b0874dab98fa_58 e
example : tests check_b0874dab98fa_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第四十四条（节选）　国家机关工作人员玩忽职守，滥用职权，利用职权索取他人财物，或者非法收受他人财物为他人谋利益，构成犯罪的，依法追究刑事责任；不构成犯罪的，给予处分。
追责前提及认定核对
-/
def check_fbe7b8f32a14_44 : Rule :=
  ⟨"国家机关工作人员玩忽职守，滥用职权，利用职权索取他人财物，或者非法收受他人财物为他人谋利益，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_fbe7b8f32a14_44 (e : Evidence) :
    inspectCase check_fbe7b8f32a14_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbe7b8f32a14_44.situation = .yes ∧ e.responseScope check_fbe7b8f32a14_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbe7b8f32a14_44.branch e = .yes ∧
    e.record check_fbe7b8f32a14_44.branch check_fbe7b8f32a14_44.response = .yes :=
  documented_iff check_fbe7b8f32a14_44 e
example : tests check_fbe7b8f32a14_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第五十八条（节选）　适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本办法规定送适龄儿童、少年入学接受义务教育的，由当地乡镇人民政府或者县级人民政府教育行政部门给予批评教育，责令限期改正。
责令事项及前提核对
-/
def check_824ff4829c3a_58 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本办法规定送适龄儿童、少年入学接受义务教育的", "由当地乡镇人民政府或者县级人民政府教育行政部门给予批评教育，责令限期改正", .rectify⟩
theorem rule_824ff4829c3a_58 (e : Evidence) :
    inspectCase check_824ff4829c3a_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_824ff4829c3a_58.situation = .yes ∧ e.responseScope check_824ff4829c3a_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_824ff4829c3a_58.branch e = .yes ∧
    e.record check_824ff4829c3a_58.branch check_824ff4829c3a_58.response = .yes :=
  documented_iff check_824ff4829c3a_58 e
example : tests check_824ff4829c3a_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第二十九条（节选）　市场监管部门的工作人员滥用职权，玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_21f017c20b8f_29 : Rule :=
  ⟨"市场监管部门的工作人员滥用职权，玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_21f017c20b8f_29 (e : Evidence) :
    inspectCase check_21f017c20b8f_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21f017c20b8f_29.situation = .yes ∧ e.responseScope check_21f017c20b8f_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21f017c20b8f_29.branch e = .yes ∧
    e.record check_21f017c20b8f_29.branch check_21f017c20b8f_29.response = .yes :=
  documented_iff check_21f017c20b8f_29 e
example : tests check_21f017c20b8f_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第五十一条（节选）　有义务协助代表执行代表职务而拒绝履行义务的，有关单位应当予以批评教育，直至给予处分。
处分对象及认定核对
-/
def check_934efe060df5_51 : Rule :=
  ⟨"有义务协助代表执行代表职务而拒绝履行义务的", "有关单位应当予以批评教育，直至给予处分", .discipline⟩
theorem rule_934efe060df5_51 (e : Evidence) :
    inspectCase check_934efe060df5_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_934efe060df5_51.situation = .yes ∧ e.responseScope check_934efe060df5_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_934efe060df5_51.branch e = .yes ∧
    e.record check_934efe060df5_51.branch check_934efe060df5_51.response = .yes :=
  documented_iff check_934efe060df5_51 e
example : tests check_934efe060df5_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第二十六条（节选）　违反本办法有关规定的，按照《中华人民共和国大气污染防治法》和《中华人民共和国大气污染防治法实施细则》的有关规定给予处罚。
处理依据转引核对
-/
def check_3bce4ed058a1_26 : Rule :=
  ⟨"违反本办法有关规定的", "按照《中华人民共和国大气污染防治法》和《中华人民共和国大气污染防治法实施细则》的有关规定给予处罚", .refer⟩
theorem rule_3bce4ed058a1_26 (e : Evidence) :
    inspectCase check_3bce4ed058a1_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bce4ed058a1_26.situation = .yes ∧ e.responseScope check_3bce4ed058a1_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bce4ed058a1_26.branch e = .yes ∧
    e.record check_3bce4ed058a1_26.branch check_3bce4ed058a1_26.response = .yes :=
  documented_iff check_3bce4ed058a1_26 e
example : tests check_3bce4ed058a1_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第二十一条（节选）　国家工作人员损害归侨、侨眷权益的，由其所在工作单位或者上级主管机关责令改正或者给予行政处分；情节严重，构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_34be0b939556_21 : Rule :=
  ⟨"国家工作人员损害归侨、侨眷权益的", "由其所在工作单位或者上级主管机关责令改正或者给予行政处分", .rectify⟩
theorem rule_34be0b939556_21 (e : Evidence) :
    inspectCase check_34be0b939556_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34be0b939556_21.situation = .yes ∧ e.responseScope check_34be0b939556_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34be0b939556_21.branch e = .yes ∧
    e.record check_34be0b939556_21.branch check_34be0b939556_21.response = .yes :=
  documented_iff check_34be0b939556_21 e
example : tests check_34be0b939556_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第五十条（节选）　违反本办法其他规定的，依照测绘法和有关行政法规的规定处罚。
处理依据转引核对
-/
def check_21a7bf31c675_50 : Rule :=
  ⟨"违反本办法其他规定的", "依照测绘法和有关行政法规的规定处罚", .refer⟩
theorem rule_21a7bf31c675_50 (e : Evidence) :
    inspectCase check_21a7bf31c675_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21a7bf31c675_50.situation = .yes ∧ e.responseScope check_21a7bf31c675_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21a7bf31c675_50.branch e = .yes ∧
    e.record check_21a7bf31c675_50.branch check_21a7bf31c675_50.response = .yes :=
  documented_iff check_21a7bf31c675_50 e
example : tests check_21a7bf31c675_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第四十一条（节选）　矿山安全监督人员和安全管理人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；不构成犯罪的，给予行政处分。
追责前提及认定核对
-/
def check_92ee84967417_41 : Rule :=
  ⟨"矿山安全监督人员和安全管理人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_92ee84967417_41 (e : Evidence) :
    inspectCase check_92ee84967417_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92ee84967417_41.situation = .yes ∧ e.responseScope check_92ee84967417_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92ee84967417_41.branch e = .yes ∧
    e.record check_92ee84967417_41.branch check_92ee84967417_41.response = .yes :=
  documented_iff check_92ee84967417_41 e
example : tests check_92ee84967417_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第二十条（节选）　对违反《中华人民共和国集会游行示威法》和本办法的，依法追究法律责任。
追责前提及认定核对
-/
def check_50a0708a700a_20 : Rule :=
  ⟨"对违反《中华人民共和国集会游行示威法》和本办法的", "依法追究法律责任", .liability⟩
theorem rule_50a0708a700a_20 (e : Evidence) :
    inspectCase check_50a0708a700a_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50a0708a700a_20.situation = .yes ∧ e.responseScope check_50a0708a700a_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50a0708a700a_20.branch e = .yes ∧
    e.record check_50a0708a700a_20.branch check_50a0708a700a_20.response = .yes :=
  documented_iff check_50a0708a700a_20 e
example : tests check_50a0708a700a_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第二十四条（节选）　户外广告的内容违反广告法规定的，由工商行政管理机关根据广告法的规定处罚。
处罚条件及认定核对
-/
def check_0466b24a3275_24 : Rule :=
  ⟨"户外广告的内容违反广告法规定的", "由工商行政管理机关根据广告法的规定处罚", .impose⟩
theorem rule_0466b24a3275_24 (e : Evidence) :
    inspectCase check_0466b24a3275_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0466b24a3275_24.situation = .yes ∧ e.responseScope check_0466b24a3275_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0466b24a3275_24.branch e = .yes ∧
    e.record check_0466b24a3275_24.branch check_0466b24a3275_24.response = .yes :=
  documented_iff check_0466b24a3275_24 e
example : tests check_0466b24a3275_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第三十八条（节选）　业主大会、业主委员会作出的决定违反法律、法规的，物业所在地的县级人民政府房地产行政主管部门或者街道办事处、乡（镇）人民政府，应当责令限期改正或者撤销其决定，并通告全体业主。
责令事项及前提核对
-/
def check_e5747f0801cf_38 : Rule :=
  ⟨"业主大会、业主委员会作出的决定违反法律、法规的", "物业所在地的县级人民政府房地产行政主管部门或者街道办事处、乡（镇）人民政府，应当责令限期改正或者撤销其决定，并通告全体业主", .rectify⟩
theorem rule_e5747f0801cf_38 (e : Evidence) :
    inspectCase check_e5747f0801cf_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5747f0801cf_38.situation = .yes ∧ e.responseScope check_e5747f0801cf_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5747f0801cf_38.branch e = .yes ∧
    e.record check_e5747f0801cf_38.branch check_e5747f0801cf_38.response = .yes :=
  documented_iff check_e5747f0801cf_38 e
example : tests check_e5747f0801cf_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第六十九条（节选）　违反国家规定造成生态环境损害的，依法承担生态环境损害赔偿责任。
赔偿和致损归属核对
-/
def check_d11045ed66cf_69 : Rule :=
  ⟨"违反国家规定造成生态环境损害的", "依法承担生态环境损害赔偿责任", .compensate⟩
theorem rule_d11045ed66cf_69 (e : Evidence) :
    inspectCase check_d11045ed66cf_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d11045ed66cf_69.situation = .yes ∧ e.responseScope check_d11045ed66cf_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d11045ed66cf_69.branch e = .yes ∧
    e.record check_d11045ed66cf_69.branch check_d11045ed66cf_69.response = .yes :=
  documented_iff check_d11045ed66cf_69 e
example : tests check_d11045ed66cf_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第五十七条（节选）　违反本条例规定，采取破坏性开采方法开采矿产资源的，由县级以上人民政府地质矿产主管部门处以相当于矿产资源损失价值百分之五十以下的罚款。
处罚条件及认定核对
-/
def check_06a1ef19c08b_57 : Rule :=
  ⟨"违反本条例规定，采取破坏性开采方法开采矿产资源的", "由县级以上人民政府地质矿产主管部门处以相当于矿产资源损失价值百分之五十以下的罚款", .impose⟩
theorem rule_06a1ef19c08b_57 (e : Evidence) :
    inspectCase check_06a1ef19c08b_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06a1ef19c08b_57.situation = .yes ∧ e.responseScope check_06a1ef19c08b_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06a1ef19c08b_57.branch e = .yes ∧
    e.record check_06a1ef19c08b_57.branch check_06a1ef19c08b_57.response = .yes :=
  documented_iff check_06a1ef19c08b_57 e
example : tests check_06a1ef19c08b_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第五十九条（节选）　违反本条例规定，收购和销售国家统一收购的矿产品的，由县级以上人民政府工商行政管理部门没收矿产品和违法所得，可以并处违法所得一倍以下的罚款。
处罚条件及认定核对
-/
def check_06a1ef19c08b_59 : Rule :=
  ⟨"违反本条例规定，收购和销售国家统一收购的矿产品的", "由县级以上人民政府工商行政管理部门没收矿产品和违法所得，可以并处违法所得一倍以下的罚款", .impose⟩
theorem rule_06a1ef19c08b_59 (e : Evidence) :
    inspectCase check_06a1ef19c08b_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06a1ef19c08b_59.situation = .yes ∧ e.responseScope check_06a1ef19c08b_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06a1ef19c08b_59.branch e = .yes ∧
    e.record check_06a1ef19c08b_59.branch check_06a1ef19c08b_59.response = .yes :=
  documented_iff check_06a1ef19c08b_59 e
example : tests check_06a1ef19c08b_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第六十一条（节选）　地质矿产主管部门和其他有关部门的工作人员徇私舞弊、滥用职权或者玩忽职守，违反本条例规定批准勘查、开采矿产资源和颁发勘查许可证、采矿许可证，或者对违法采矿行为不依法予以制止、处罚，构成犯罪的，依法追究刑事责任；不构成犯罪的，给予行政处分。
追责前提及认定核对
-/
def check_06a1ef19c08b_61 : Rule :=
  ⟨"地质矿产主管部门和其他有关部门的工作人员徇私舞弊、滥用职权或者玩忽职守，违反本条例规定批准勘查、开采矿产资源和颁发勘查许可证、采矿许可证，或者对违法采矿行为不依法予以制止、处罚，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_06a1ef19c08b_61 (e : Evidence) :
    inspectCase check_06a1ef19c08b_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06a1ef19c08b_61.situation = .yes ∧ e.responseScope check_06a1ef19c08b_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06a1ef19c08b_61.branch e = .yes ∧
    e.record check_06a1ef19c08b_61.branch check_06a1ef19c08b_61.response = .yes :=
  documented_iff check_06a1ef19c08b_61 e
example : tests check_06a1ef19c08b_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第三十条（节选）　违反本条例有关规定的行为，《中华人民共和国科学技术普及法》已有规定的，依法予以处罚。
处罚条件及认定核对
-/
def check_1c0ae4883950_30 : Rule :=
  ⟨"违反本条例有关规定的行为，《中华人民共和国科学技术普及法》已有规定的", "依法予以处罚", .impose⟩
theorem rule_1c0ae4883950_30 (e : Evidence) :
    inspectCase check_1c0ae4883950_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c0ae4883950_30.situation = .yes ∧ e.responseScope check_1c0ae4883950_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c0ae4883950_30.branch e = .yes ∧
    e.record check_1c0ae4883950_30.branch check_1c0ae4883950_30.response = .yes :=
  documented_iff check_1c0ae4883950_30 e
example : tests check_1c0ae4883950_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第十五条（节选）　退还扣押、查封的财物时，当事人应凭单验收，扣押财物丢失、损坏的，执法机关应负责赔偿。
赔偿和致损归属核对
-/
def check_0ae117306670_15 : Rule :=
  ⟨"退还扣押、查封的财物时，当事人应凭单验收，扣押财物丢失、损坏的", "执法机关应负责赔偿", .compensate⟩
theorem rule_0ae117306670_15 (e : Evidence) :
    inspectCase check_0ae117306670_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ae117306670_15.situation = .yes ∧ e.responseScope check_0ae117306670_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ae117306670_15.branch e = .yes ∧
    e.record check_0ae117306670_15.branch check_0ae117306670_15.response = .yes :=
  documented_iff check_0ae117306670_15 e
example : tests check_0ae117306670_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第二十九条（节选）　省机构编制工作部门违反本条例规定审批行政机构和编制的，由省人民政府撤销违法批准的机构和编制，对责任人依法给予行政处分。
处分对象及认定核对
-/
def check_889904a46535_29 : Rule :=
  ⟨"省机构编制工作部门违反本条例规定审批行政机构和编制的", "由省人民政府撤销违法批准的机构和编制，对责任人依法给予行政处分", .discipline⟩
theorem rule_889904a46535_29 (e : Evidence) :
    inspectCase check_889904a46535_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_889904a46535_29.situation = .yes ∧ e.responseScope check_889904a46535_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_889904a46535_29.branch e = .yes ∧
    e.record check_889904a46535_29.branch check_889904a46535_29.response = .yes :=
  documented_iff check_889904a46535_29 e
example : tests check_889904a46535_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第五十一条（节选）　违反本条例规定，食品摊贩经营散装白酒、裱花蛋糕、生食水产品、凉菜以及其他不符合食品安全标准的食品的，由食品安全监管部门没收违法所得和违法经营的食品及其原料，并处以三百元以上一千五百元以下的罚款；情节严重的，撤销食品摊贩登记卡。
处罚条件及认定核对
-/
def check_356f829d330f_51 : Rule :=
  ⟨"违反本条例规定，食品摊贩经营散装白酒、裱花蛋糕、生食水产品、凉菜以及其他不符合食品安全标准的食品的", "由食品安全监管部门没收违法所得和违法经营的食品及其原料，并处以三百元以上一千五百元以下的罚款", .impose⟩
theorem rule_356f829d330f_51 (e : Evidence) :
    inspectCase check_356f829d330f_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_356f829d330f_51.situation = .yes ∧ e.responseScope check_356f829d330f_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_356f829d330f_51.branch e = .yes ∧
    e.record check_356f829d330f_51.branch check_356f829d330f_51.response = .yes :=
  documented_iff check_356f829d330f_51 e
example : tests check_356f829d330f_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
