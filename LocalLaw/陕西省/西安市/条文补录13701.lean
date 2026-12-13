import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第四十四条（节选）　违反本条例规定，受委托银行、担保机构、评估机构不按委托合同履行约定的业务，或者在办理委托业务中，违反住房公积金管理规定的，由管理中心责令其限期改正并可以暂停其委托业务。
责令事项及前提核对
-/
def check_aa3fb0c3dd9d_44 : Rule :=
  ⟨"违反本条例规定，受委托银行、担保机构、评估机构不按委托合同履行约定的业务，或者在办理委托业务中，违反住房公积金管理规定的", "由管理中心责令其限期改正并可以暂停其委托业务", .rectify⟩
theorem rule_aa3fb0c3dd9d_44 (e : Evidence) :
    inspectCase check_aa3fb0c3dd9d_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa3fb0c3dd9d_44.situation = .yes ∧ e.responseScope check_aa3fb0c3dd9d_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa3fb0c3dd9d_44.branch e = .yes ∧
    e.record check_aa3fb0c3dd9d_44.branch check_aa3fb0c3dd9d_44.response = .yes :=
  documented_iff check_aa3fb0c3dd9d_44 e
example : tests check_aa3fb0c3dd9d_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第二十二条（节选）　经营者在保险公司投保的商品或者服务项目给消费者造成损害的，由经营者负责赔偿消费者的损失。
赔偿和致损归属核对
-/
def check_7193f0a2cdcc_22 : Rule :=
  ⟨"经营者在保险公司投保的商品或者服务项目给消费者造成损害的", "由经营者负责赔偿消费者的损失", .compensate⟩
theorem rule_7193f0a2cdcc_22 (e : Evidence) :
    inspectCase check_7193f0a2cdcc_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7193f0a2cdcc_22.situation = .yes ∧ e.responseScope check_7193f0a2cdcc_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7193f0a2cdcc_22.branch e = .yes ∧
    e.record check_7193f0a2cdcc_22.branch check_7193f0a2cdcc_22.response = .yes :=
  documented_iff check_7193f0a2cdcc_22 e
example : tests check_7193f0a2cdcc_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第七十一条（节选）　供电、供水、供气、供热相关企业对养老机构违反本条例规定收费的，由价格主管部门依照有关法律法规规定予以处罚。
处罚条件及认定核对
-/
def check_9d9c457ca49c_71 : Rule :=
  ⟨"供电、供水、供气、供热相关企业对养老机构违反本条例规定收费的", "由价格主管部门依照有关法律法规规定予以处罚", .impose⟩
theorem rule_9d9c457ca49c_71 (e : Evidence) :
    inspectCase check_9d9c457ca49c_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d9c457ca49c_71.situation = .yes ∧ e.responseScope check_9d9c457ca49c_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d9c457ca49c_71.branch e = .yes ∧
    e.record check_9d9c457ca49c_71.branch check_9d9c457ca49c_71.response = .yes :=
  documented_iff check_9d9c457ca49c_71 e
example : tests check_9d9c457ca49c_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第二十八条（节选）　砍伐、损毁、擅自移植古树名木，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_61d81efdf0f2_28 : Rule :=
  ⟨"砍伐、损毁、擅自移植古树名木，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_61d81efdf0f2_28 (e : Evidence) :
    inspectCase check_61d81efdf0f2_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_61d81efdf0f2_28.situation = .yes ∧ e.responseScope check_61d81efdf0f2_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_61d81efdf0f2_28.branch e = .yes ∧
    e.record check_61d81efdf0f2_28.branch check_61d81efdf0f2_28.response = .yes :=
  documented_iff check_61d81efdf0f2_28 e
example : tests check_61d81efdf0f2_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第二十五条（节选）　盗掘古墓、非法收购文物或者有其他严重破坏遗址行为，构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_ae25c5f531da_25 : Rule :=
  ⟨"盗掘古墓、非法收购文物或者有其他严重破坏遗址行为，构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_ae25c5f531da_25 (e : Evidence) :
    inspectCase check_ae25c5f531da_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ae25c5f531da_25.situation = .yes ∧ e.responseScope check_ae25c5f531da_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ae25c5f531da_25.branch e = .yes ∧
    e.record check_ae25c5f531da_25.branch check_ae25c5f531da_25.response = .yes :=
  documented_iff check_ae25c5f531da_25 e
example : tests check_ae25c5f531da_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第五十八条（节选）　规划行政管理部门违法作出规划许可的，由本级人民政府或上级规划行政管理部门依据职权责令其撤销或者直接撤销规划许可。
责令事项及前提核对
-/
def check_c9ea1e6622f2_58 : Rule :=
  ⟨"规划行政管理部门违法作出规划许可的", "由本级人民政府或上级规划行政管理部门依据职权责令其撤销或者直接撤销规划许可", .rectify⟩
theorem rule_c9ea1e6622f2_58 (e : Evidence) :
    inspectCase check_c9ea1e6622f2_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c9ea1e6622f2_58.situation = .yes ∧ e.responseScope check_c9ea1e6622f2_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c9ea1e6622f2_58.branch e = .yes ∧
    e.record check_c9ea1e6622f2_58.branch check_c9ea1e6622f2_58.response = .yes :=
  documented_iff check_c9ea1e6622f2_58 e
example : tests check_c9ea1e6622f2_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第六十三条（节选）　违反本条例第五十二条、第五十三条规定，擅自移动城市照明设施、接用路灯电源、占用路灯线杆或者未按规定安装临时道路照明设施以及从事损害城市照明设施相关活动的，依照《陕西省城市市政公用设施管理条例》处罚。
处理依据转引核对
-/
def check_138cc67b1861_63 : Rule :=
  ⟨"违反本条例第五十二条、第五十三条规定，擅自移动城市照明设施、接用路灯电源、占用路灯线杆或者未按规定安装临时道路照明设施以及从事损害城市照明设施相关活动的", "依照《陕西省城市市政公用设施管理条例》处罚", .refer⟩
theorem rule_138cc67b1861_63 (e : Evidence) :
    inspectCase check_138cc67b1861_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_138cc67b1861_63.situation = .yes ∧ e.responseScope check_138cc67b1861_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_138cc67b1861_63.branch e = .yes ∧
    e.record check_138cc67b1861_63.branch check_138cc67b1861_63.response = .yes :=
  documented_iff check_138cc67b1861_63 e
example : tests check_138cc67b1861_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第六十六条（节选）　相关部门不按照本条例规定提供相关信息的，按照省、市有关规定处理，并依法追究直接负责的主管人员和其他直接责任人员的责任。
处理依据转引核对
-/
def check_d115a318d2bd_66 : Rule :=
  ⟨"相关部门不按照本条例规定提供相关信息的", "按照省、市有关规定处理，并依法追究直接负责的主管人员和其他直接责任人员的责任", .refer⟩
theorem rule_d115a318d2bd_66 (e : Evidence) :
    inspectCase check_d115a318d2bd_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d115a318d2bd_66.situation = .yes ∧ e.responseScope check_d115a318d2bd_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d115a318d2bd_66.branch e = .yes ∧
    e.record check_d115a318d2bd_66.branch check_d115a318d2bd_66.response = .yes :=
  documented_iff check_d115a318d2bd_66 e
example : tests check_d115a318d2bd_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第三十三条（节选）　违反本条例规定，建设工程勘察、设计单位将所承揽的建设工程勘察、设计转包的，责令改正，没收违法所得，并处合同约定的勘察费、设计费百分之二十五以上百分之五十以下罚款。
责令事项及前提核对
-/
def check_09679902a487_33 : Rule :=
  ⟨"违反本条例规定，建设工程勘察、设计单位将所承揽的建设工程勘察、设计转包的", "责令改正，没收违法所得，并处合同约定的勘察费、设计费百分之二十五以上百分之五十以下罚款", .rectify⟩
theorem rule_09679902a487_33 (e : Evidence) :
    inspectCase check_09679902a487_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_09679902a487_33.situation = .yes ∧ e.responseScope check_09679902a487_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_09679902a487_33.branch e = .yes ∧
    e.record check_09679902a487_33.branch check_09679902a487_33.response = .yes :=
  documented_iff check_09679902a487_33 e
example : tests check_09679902a487_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第二十二条（节选）　违反本条例第十三条第二项规定，血站未依法保护献血者个人信息，造成信息泄露的，依照《中华人民共和国个人信息保护法》有关规定进行处罚。
处理依据转引核对
-/
def check_9bda1af5ee4e_22 : Rule :=
  ⟨"违反本条例第十三条第二项规定，血站未依法保护献血者个人信息，造成信息泄露的", "依照《中华人民共和国个人信息保护法》有关规定进行处罚", .refer⟩
theorem rule_9bda1af5ee4e_22 (e : Evidence) :
    inspectCase check_9bda1af5ee4e_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9bda1af5ee4e_22.situation = .yes ∧ e.responseScope check_9bda1af5ee4e_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9bda1af5ee4e_22.branch e = .yes ∧
    e.record check_9bda1af5ee4e_22.branch check_9bda1af5ee4e_22.response = .yes :=
  documented_iff check_9bda1af5ee4e_22 e
example : tests check_9bda1af5ee4e_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第五十四条（节选）　违反本条例规定，企业事业单位和其他生产经营者受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
责令事项及前提核对
-/
def check_0ca721803c3d_54 : Rule :=
  ⟨"违反本条例规定，企业事业单位和其他生产经营者受到罚款处罚，被责令改正，拒不改正的", "依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚", .rectify⟩
theorem rule_0ca721803c3d_54 (e : Evidence) :
    inspectCase check_0ca721803c3d_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ca721803c3d_54.situation = .yes ∧ e.responseScope check_0ca721803c3d_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ca721803c3d_54.branch e = .yes ∧
    e.record check_0ca721803c3d_54.branch check_0ca721803c3d_54.response = .yes :=
  documented_iff check_0ca721803c3d_54 e
example : tests check_0ca721803c3d_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第三十一条（节选）　违反本条例规定的其他行为，其他法律、法规规定行政处罚的，依照其规定进行处罚。
处理依据转引核对
-/
def check_a364d2d0eba5_31 : Rule :=
  ⟨"违反本条例规定的其他行为，其他法律、法规规定行政处罚的", "依照其规定进行处罚", .refer⟩
theorem rule_a364d2d0eba5_31 (e : Evidence) :
    inspectCase check_a364d2d0eba5_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a364d2d0eba5_31.situation = .yes ∧ e.responseScope check_a364d2d0eba5_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a364d2d0eba5_31.branch e = .yes ∧
    e.record check_a364d2d0eba5_31.branch check_a364d2d0eba5_31.response = .yes :=
  documented_iff check_a364d2d0eba5_31 e
example : tests check_a364d2d0eba5_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规规定另有行政处罚规定的，依照其规定处罚。
处理依据转引核对
-/
def check_4aaf1f404228_23 : Rule :=
  ⟨"违反本条例规定，法律、行政法规规定另有行政处罚规定的", "依照其规定处罚", .refer⟩
theorem rule_4aaf1f404228_23 (e : Evidence) :
    inspectCase check_4aaf1f404228_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4aaf1f404228_23.situation = .yes ∧ e.responseScope check_4aaf1f404228_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4aaf1f404228_23.branch e = .yes ∧
    e.record check_4aaf1f404228_23.branch check_4aaf1f404228_23.response = .yes :=
  documented_iff check_4aaf1f404228_23 e
example : tests check_4aaf1f404228_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第四十二条（节选）　董事长、经理（厂长）侵占企业财产、挪用企业资金、在企业外部从事与其任职企业业务相同经营活动的，由企业责令退还侵占的财产和挪用的资金，并由企业按企业章程予以处理；需要追究刑事责任的，由司法机关依法追究刑事责任。
责令事项及前提核对
-/
def check_76c98eb6d021_42 : Rule :=
  ⟨"董事长、经理（厂长）侵占企业财产、挪用企业资金、在企业外部从事与其任职企业业务相同经营活动的", "由企业责令退还侵占的财产和挪用的资金，并由企业按企业章程予以处理", .rectify⟩
theorem rule_76c98eb6d021_42 (e : Evidence) :
    inspectCase check_76c98eb6d021_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76c98eb6d021_42.situation = .yes ∧ e.responseScope check_76c98eb6d021_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76c98eb6d021_42.branch e = .yes ∧
    e.record check_76c98eb6d021_42.branch check_76c98eb6d021_42.response = .yes :=
  documented_iff check_76c98eb6d021_42 e
example : tests check_76c98eb6d021_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第二十二条（节选）　违反本条例第十九条规定，在蔬菜基地内建窑、建坟或者擅自建房、挖砂、采石、采矿、取土等，破坏种植条件的，由资源规划主管部门、农业农村行政主管部门等按照职责责令限期改正或者治理，依照有关法律法规的规定处罚。
责令事项及前提核对
-/
def check_3b62a3db8c7f_22 : Rule :=
  ⟨"违反本条例第十九条规定，在蔬菜基地内建窑、建坟或者擅自建房、挖砂、采石、采矿、取土等，破坏种植条件的", "由资源规划主管部门、农业农村行政主管部门等按照职责责令限期改正或者治理，依照有关法律法规的规定处罚", .rectify⟩
theorem rule_3b62a3db8c7f_22 (e : Evidence) :
    inspectCase check_3b62a3db8c7f_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b62a3db8c7f_22.situation = .yes ∧ e.responseScope check_3b62a3db8c7f_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b62a3db8c7f_22.branch e = .yes ∧
    e.record check_3b62a3db8c7f_22.branch check_3b62a3db8c7f_22.response = .yes :=
  documented_iff check_3b62a3db8c7f_22 e
example : tests check_3b62a3db8c7f_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第五十五条（节选）　违反本条例第三十条第二款规定，机动车、非机动车遇有学龄前儿童、中小学生列队横过车行道时，未停车让行的，对机动车处二百元罚款，非机动车处五十元罚款。
处罚条件及认定核对
-/
def check_7a974c3dd5b4_55 : Rule :=
  ⟨"违反本条例第三十条第二款规定，机动车、非机动车遇有学龄前儿童、中小学生列队横过车行道时，未停车让行的", "对机动车处二百元罚款，非机动车处五十元罚款", .impose⟩
theorem rule_7a974c3dd5b4_55 (e : Evidence) :
    inspectCase check_7a974c3dd5b4_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a974c3dd5b4_55.situation = .yes ∧ e.responseScope check_7a974c3dd5b4_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a974c3dd5b4_55.branch e = .yes ∧
    e.record check_7a974c3dd5b4_55.branch check_7a974c3dd5b4_55.response = .yes :=
  documented_iff check_7a974c3dd5b4_55 e
example : tests check_7a974c3dd5b4_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
