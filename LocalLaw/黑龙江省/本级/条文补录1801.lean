import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第七条（节选）　省人民政府、设区的市级人民政府应当根据上级乡村振兴规划，组织编制本级乡村振兴规划。
依明示要求办理
-/
def check_2774f6746c99_7 : Rule := ⟨"省人民政府、设区的市级人民政府", .instruction, "根据上级乡村振兴规划", "组织编制本级乡村振兴规划"⟩
theorem rule_2774f6746c99_7 (e : Evidence) :
    review check_2774f6746c99_7 e = .missing ↔ gap check_2774f6746c99_7 e :=
  gap_iff check_2774f6746c99_7 e
example : tests check_2774f6746c99_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第二十九条（节选）　管委会应当依照总体规划，加强地质公园内的环境、道路、路标、标识、照明、公厕、垃圾桶等公用设施的建设和管理，
依明示要求办理
-/
def check_c8471662bcb3_29 : Rule := ⟨"管委会", .instruction, "依照总体规划", "加强地质公园内的环境、道路、路标、标识、照明、公厕、垃圾桶等公用设施的建设和管理"⟩
theorem rule_c8471662bcb3_29 (e : Evidence) :
    review check_c8471662bcb3_29 e = .missing ↔ gap check_c8471662bcb3_29 e :=
  gap_iff check_c8471662bcb3_29 e
example : tests check_c8471662bcb3_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第二十八条（节选）　经注册的运动员，应当根据国家和省体育行政部门的规定，参加有关体育竞赛和运动队之间的人员交流。
依明示要求办理
-/
def check_bb38994544c2_28 : Rule := ⟨"经注册的运动员，", .instruction, "根据国家和省体育行政部门的规定", "参加有关体育竞赛和运动队之间的人员交流"⟩
theorem rule_bb38994544c2_28 (e : Evidence) :
    review check_bb38994544c2_28 e = .missing ↔ gap check_bb38994544c2_28 e :=
  gap_iff check_bb38994544c2_28 e
example : tests check_bb38994544c2_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第十三条（节选）　各级政务数据主管部门应当按照统一标准、规范，组织编制本级公共数据目录。
依明示要求办理
-/
def check_c60da1b0126d_13 : Rule := ⟨"各级政务数据主管部门", .instruction, "按照统一标准、规范", "组织编制本级公共数据目录"⟩
theorem rule_c60da1b0126d_13 (e : Evidence) :
    review check_c60da1b0126d_13 e = .missing ↔ gap check_c60da1b0126d_13 e :=
  gap_iff check_c60da1b0126d_13 e
example : tests check_c60da1b0126d_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第八条（节选）　县级以上公安机关应当根据工作需要和岗位空缺情况，提出招聘计划，
根据实际情况办理
-/
def check_1c05df9149d2_8 : Rule := ⟨"县级以上公安机关", .circumstance, "根据工作需要和岗位空缺情况", "提出招聘计划"⟩
theorem rule_1c05df9149d2_8 (e : Evidence) :
    review check_1c05df9149d2_8 e = .missing ↔ gap check_1c05df9149d2_8 e :=
  gap_iff check_1c05df9149d2_8 e
example : tests check_1c05df9149d2_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第二十条（节选）　农村公路建设应当按照档案管理有关规定，及时收集、整理、保存工程资料，
依明示要求办理
-/
def check_9f51e910a6a9_20 : Rule := ⟨"农村公路建设", .instruction, "按照档案管理有关规定", "及时收集、整理、保存工程资料"⟩
theorem rule_9f51e910a6a9_20 (e : Evidence) :
    review check_9f51e910a6a9_20 e = .missing ↔ gap check_9f51e910a6a9_20 e :=
  gap_iff check_9f51e910a6a9_20 e
example : tests check_9f51e910a6a9_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第五条（节选）　县级以上发展和改革、财政、科技、建设、畜牧、环保、林业、国土资源、质量技术监督、工商行政管理、公安消防、劳动和社会保障等有关部门，应当依照有关法律、法规规定和各自的职责，做好农村可再生能源开发利用和管理的相关工作。
依明示要求办理
-/
def check_fbffbd5cd8bd_5 : Rule := ⟨"县级以上发展和改革、财政、科技、建设、畜牧、环保、林业、国土资源、质量技术监督、工商行政管理、公安消防、劳动和社会保障等有关部门，", .instruction, "依照有关法律、法规规定和各自的职责", "做好农村可再生能源开发利用和管理的相关工作"⟩
theorem rule_fbffbd5cd8bd_5 (e : Evidence) :
    review check_fbffbd5cd8bd_5 e = .missing ↔ gap check_fbffbd5cd8bd_5 e :=
  gap_iff check_fbffbd5cd8bd_5 e
example : tests check_fbffbd5cd8bd_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第三十二条（节选）　各级人力资源和社会保障行政部门应当根据财政部门的预算编制要求，编制本级城镇就业补助费年度预算，
依明示要求办理
-/
def check_84da2867285b_32 : Rule := ⟨"各级人力资源和社会保障行政部门", .instruction, "根据财政部门的预算编制要求", "编制本级城镇就业补助费年度预算"⟩
theorem rule_84da2867285b_32 (e : Evidence) :
    review check_84da2867285b_32 e = .missing ↔ gap check_84da2867285b_32 e :=
  gap_iff check_84da2867285b_32 e
example : tests check_84da2867285b_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第十九条（节选）　不可移动文物中的建（构）筑物实行分级保护，县级以上文物主管部门应当根据保护需要，制定文物保护单位和未定级不可移动文物的具体保护措施，
根据实际情况办理
-/
def check_6a7768162515_19 : Rule := ⟨"不可移动文物中的建（构）筑物实行分级保护，县级以上文物主管部门", .circumstance, "根据保护需要", "制定文物保护单位和未定级不可移动文物的具体保护措施"⟩
theorem rule_6a7768162515_19 (e : Evidence) :
    review check_6a7768162515_19 e = .missing ↔ gap check_6a7768162515_19 e :=
  gap_iff check_6a7768162515_19 e
example : tests check_6a7768162515_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第十四条（节选）　新区管委会应当根据新区发展的定位要求和总体规划，制定产业发展规划，
依明示要求办理
-/
def check_f25e31399f35_14 : Rule := ⟨"新区管委会", .instruction, "根据新区发展的定位要求和总体规划", "制定产业发展规划"⟩
theorem rule_f25e31399f35_14 (e : Evidence) :
    review check_f25e31399f35_14 e = .missing ↔ gap check_f25e31399f35_14 e :=
  gap_iff check_f25e31399f35_14 e
example : tests check_f25e31399f35_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第十九条（节选）　在哲学社会科学普及周期间，各级人民政府、有关主管部门、社科联和有关单位应当结合实际，组织开展多种形式的哲学社会科学普及活动。
结合特定情况办理
-/
def check_0f36afe8b8b3_19 : Rule := ⟨"在哲学社会科学普及周期间，各级人民政府、有关主管部门、社科联和有关单位", .consider, "结合实际", "组织开展多种形式的哲学社会科学普及活动"⟩
theorem rule_0f36afe8b8b3_19 (e : Evidence) :
    review check_0f36afe8b8b3_19 e = .missing ↔ gap check_0f36afe8b8b3_19 e :=
  gap_iff check_0f36afe8b8b3_19 e
example : tests check_0f36afe8b8b3_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第十二条（节选）　城市、县、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_2f5df1a2147b_12 : Rule := ⟨"城市、县、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_2f5df1a2147b_12 (e : Evidence) :
    review check_2f5df1a2147b_12 e = .missing ↔ gap check_2f5df1a2147b_12 e :=
  gap_iff check_2f5df1a2147b_12 e
example : tests check_2f5df1a2147b_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第三十一条（节选）　垃圾焚烧设施的运营单位，应当按照国家规定，采取有效措施，
依明示要求办理
-/
def check_97badc8bd6e7_31 : Rule := ⟨"垃圾焚烧设施的运营单位，", .instruction, "按照国家规定", "采取有效措施"⟩
theorem rule_97badc8bd6e7_31 (e : Evidence) :
    review check_97badc8bd6e7_31 e = .missing ↔ gap check_97badc8bd6e7_31 e :=
  gap_iff check_97badc8bd6e7_31 e
example : tests check_97badc8bd6e7_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第四十二条（节选）　宗教团体、宗教院校、宗教活动场所应当按照银行结算账户管理规定，申请开立单位银行结算账户；
依明示要求办理
-/
def check_38e54e2cbd06_42 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", .instruction, "按照银行结算账户管理规定", "申请开立单位银行结算账户"⟩
theorem rule_38e54e2cbd06_42 (e : Evidence) :
    review check_38e54e2cbd06_42 e = .missing ↔ gap check_38e54e2cbd06_42 e :=
  gap_iff check_38e54e2cbd06_42 e
example : tests check_38e54e2cbd06_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第五条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织应当根据实际情况和归侨、侨眷的特点，给予适当照顾。
根据实际情况办理
-/
def check_4a7fc570db0b_5 : Rule := ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织", .circumstance, "根据实际情况和归侨、侨眷的特点", "给予适当照顾"⟩
theorem rule_4a7fc570db0b_5 (e : Evidence) :
    review check_4a7fc570db0b_5 e = .missing ↔ gap check_4a7fc570db0b_5 e :=
  gap_iff check_4a7fc570db0b_5 e
example : tests check_4a7fc570db0b_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第二十八条（节选）　工会应当根据经费独立原则，建立预算、决算和经费审查监督制度。
依明示要求办理
-/
def check_d15cef4cd80c_28 : Rule := ⟨"工会", .instruction, "根据经费独立原则", "建立预算、决算和经费审查监督制度"⟩
theorem rule_d15cef4cd80c_28 (e : Evidence) :
    review check_d15cef4cd80c_28 e = .missing ↔ gap check_d15cef4cd80c_28 e :=
  gap_iff check_d15cef4cd80c_28 e
example : tests check_d15cef4cd80c_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第四十六条（节选）　新建、改建、扩建的建设项目应当按照有关规范、标准和规定，配套建设无障碍设施并按照标准设置国际通用的无障碍标志，
依明示要求办理
-/
def check_0c10d98d54c1_46 : Rule := ⟨"新建、改建、扩建的建设项目", .instruction, "按照有关规范、标准和规定", "配套建设无障碍设施并按照标准设置国际通用的无障碍标志"⟩
theorem rule_0c10d98d54c1_46 (e : Evidence) :
    review check_0c10d98d54c1_46 e = .missing ↔ gap check_0c10d98d54c1_46 e :=
  gap_iff check_0c10d98d54c1_46 e
example : tests check_0c10d98d54c1_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第二十条（节选）　县级以上人民政府及有关部门应当根据国家和本省重大发展战略、发展规划、以及本地区经济社会发展需要，完善促进民营经济投资政策措施；
根据实际情况办理
-/
def check_ed5cd00fb3b2_20 : Rule := ⟨"县级以上人民政府及有关部门", .circumstance, "根据国家和本省重大发展战略、发展规划、以及本地区经济社会发展需要", "完善促进民营经济投资政策措施"⟩
theorem rule_ed5cd00fb3b2_20 (e : Evidence) :
    review check_ed5cd00fb3b2_20 e = .missing ↔ gap check_ed5cd00fb3b2_20 e :=
  gap_iff check_ed5cd00fb3b2_20 e
example : tests check_ed5cd00fb3b2_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第三十三条（节选）　城市水土流失治理应当按照功能要求科学规划，统筹实施。
依明示要求办理
-/
def check_6a7349b3b443_33 : Rule := ⟨"城市水土流失治理", .instruction, "按照功能要求科学规划", "统筹实施"⟩
theorem rule_6a7349b3b443_33 (e : Evidence) :
    review check_6a7349b3b443_33 e = .missing ↔ gap check_6a7349b3b443_33 e :=
  gap_iff check_6a7349b3b443_33 e
example : tests check_6a7349b3b443_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第八条（节选）　有关设区的市级、县级人民政府应当按照水生态环境保护规划确定的水生态环境质量改善目标的要求，编制限期达标规划，
依明示要求办理
-/
def check_2c25f6946a96_8 : Rule := ⟨"有关设区的市级、县级人民政府", .instruction, "按照水生态环境保护规划确定的水生态环境质量改善目标的要求", "编制限期达标规划"⟩
theorem rule_2c25f6946a96_8 (e : Evidence) :
    review check_2c25f6946a96_8 e = .missing ↔ gap check_2c25f6946a96_8 e :=
  gap_iff check_2c25f6946a96_8 e
example : tests check_2c25f6946a96_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第三十四条（节选）　畜禽养殖场应当根据养殖规模和污染防治需要，配套建设节水控污养殖设施以及防雨、防渗、防溢流的畜禽粪污的贮存、处理、利用设施，
根据实际情况办理
-/
def check_2c25f6946a96_34 : Rule := ⟨"畜禽养殖场", .circumstance, "根据养殖规模和污染防治需要", "配套建设节水控污养殖设施以及防雨、防渗、防溢流的畜禽粪污的贮存、处理、利用设施"⟩
theorem rule_2c25f6946a96_34 (e : Evidence) :
    review check_2c25f6946a96_34 e = .missing ↔ gap check_2c25f6946a96_34 e :=
  gap_iff check_2c25f6946a96_34 e
example : tests check_2c25f6946a96_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第七条（节选）　律师协会、基层法律服务工作者协会应当根据各自职责，指导和支持律师事务所、基层法律服务所、律师、基层法律服务工作者参与法律援助工作，
依明示要求办理
-/
def check_f3f7af0b30d0_7 : Rule := ⟨"律师协会、基层法律服务工作者协会", .instruction, "根据各自职责", "指导和支持律师事务所、基层法律服务所、律师、基层法律服务工作者参与法律援助工作"⟩
theorem rule_f3f7af0b30d0_7 (e : Evidence) :
    review check_f3f7af0b30d0_7 e = .missing ↔ gap check_f3f7af0b30d0_7 e :=
  gap_iff check_f3f7af0b30d0_7 e
example : tests check_f3f7af0b30d0_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第十六条（节选）　供电、供水、供气、物流等单位应当根据税务机关核定税额和纳税评估等需要，提供从事生产经营的纳税人用电、用水、用气量及收发货物等情况。
根据实际情况办理
-/
def check_edb296c1ed6e_16 : Rule := ⟨"供电、供水、供气、物流等单位", .circumstance, "根据税务机关核定税额和纳税评估等需要", "提供从事生产经营的纳税人用电、用水、用气量及收发货物等情况"⟩
theorem rule_edb296c1ed6e_16 (e : Evidence) :
    review check_edb296c1ed6e_16 e = .missing ↔ gap check_edb296c1ed6e_16 e :=
  gap_iff check_edb296c1ed6e_16 e
example : tests check_edb296c1ed6e_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第十六条（节选）　市、县级人民政府应当按照全省高标准农田建设规划，制定本行政区域的高标准农田建设总体方案和年度实施方案，
依明示要求办理
-/
def check_cb770fcd9e39_16 : Rule := ⟨"市、县级人民政府", .instruction, "按照全省高标准农田建设规划", "制定本行政区域的高标准农田建设总体方案和年度实施方案"⟩
theorem rule_cb770fcd9e39_16 (e : Evidence) :
    review check_cb770fcd9e39_16 e = .missing ↔ gap check_cb770fcd9e39_16 e :=
  gap_iff check_cb770fcd9e39_16 e
example : tests check_cb770fcd9e39_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第二十五条（节选）　县级以上农业农村、市场监督管理等行政主管部门，应当按照各自职责，加强对农药生产、经营和使用的管理。
依明示要求办理
-/
def check_cb770fcd9e39_25 : Rule := ⟨"县级以上农业农村、市场监督管理等行政主管部门，", .instruction, "按照各自职责", "加强对农药生产、经营和使用的管理"⟩
theorem rule_cb770fcd9e39_25 (e : Evidence) :
    review check_cb770fcd9e39_25 e = .missing ↔ gap check_cb770fcd9e39_25 e :=
  gap_iff check_cb770fcd9e39_25 e
example : tests check_cb770fcd9e39_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第五十条（节选）　省农业农村、自然资源行政主管部门应当按照各自职责，分别建立耕地质量详查和土地等级评价制度，
依明示要求办理
-/
def check_cb770fcd9e39_50 : Rule := ⟨"省农业农村、自然资源行政主管部门", .instruction, "按照各自职责", "分别建立耕地质量详查和土地等级评价制度"⟩
theorem rule_cb770fcd9e39_50 (e : Evidence) :
    review check_cb770fcd9e39_50 e = .missing ↔ gap check_cb770fcd9e39_50 e :=
  gap_iff check_cb770fcd9e39_50 e
example : tests check_cb770fcd9e39_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第四条（节选）　县级以上人民政府应当根据国民经济和社会发展规划，制定本行政区域道路运输发展规划，
依明示要求办理
-/
def check_12453068b92d_4 : Rule := ⟨"县级以上人民政府", .instruction, "根据国民经济和社会发展规划", "制定本行政区域道路运输发展规划"⟩
theorem rule_12453068b92d_4 (e : Evidence) :
    review check_12453068b92d_4 e = .missing ↔ gap check_12453068b92d_4 e :=
  gap_iff check_12453068b92d_4 e
example : tests check_12453068b92d_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第二十一条（节选）　市、县级道路运输管理机构应当根据旅游发展规划、文化和旅游主管部门公布的旅游市场情况，开通、调整旅游客运班线。
根据实际情况办理
-/
def check_12453068b92d_21 : Rule := ⟨"市、县级道路运输管理机构", .circumstance, "根据旅游发展规划、文化和旅游主管部门公布的旅游市场情况", "开通、调整旅游客运班线"⟩
theorem rule_12453068b92d_21 (e : Evidence) :
    review check_12453068b92d_21 e = .missing ↔ gap check_12453068b92d_21 e :=
  gap_iff check_12453068b92d_21 e
example : tests check_12453068b92d_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第五条（节选）　县级以上人民政府其他有关部门，应当按照各自职责，共同做好野生动物保护工作。
依明示要求办理
-/
def check_1ee7c0d77968_5 : Rule := ⟨"县级以上人民政府其他有关部门，", .instruction, "按照各自职责", "共同做好野生动物保护工作"⟩
theorem rule_1ee7c0d77968_5 (e : Evidence) :
    review check_1ee7c0d77968_5 e = .missing ↔ gap check_1ee7c0d77968_5 e :=
  gap_iff check_1ee7c0d77968_5 e
example : tests check_1ee7c0d77968_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第四十二条（节选）　新闻媒体应当按照抗震救灾指挥机构的统一要求，保证地震灾区灾情和抗震救灾情况报道的快捷畅通，
依明示要求办理
-/
def check_8120980145dc_42 : Rule := ⟨"新闻媒体", .instruction, "按照抗震救灾指挥机构的统一要求", "保证地震灾区灾情和抗震救灾情况报道的快捷畅通"⟩
theorem rule_8120980145dc_42 (e : Evidence) :
    review check_8120980145dc_42 e = .missing ↔ gap check_8120980145dc_42 e :=
  gap_iff check_8120980145dc_42 e
example : tests check_8120980145dc_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第七条（节选）　革命老区应当根据国家和省扶持政策，发挥自身优势和潜力，
依明示要求办理
-/
def check_1c689c164d0a_7 : Rule := ⟨"革命老区", .instruction, "根据国家和省扶持政策", "发挥自身优势和潜力"⟩
theorem rule_1c689c164d0a_7 (e : Evidence) :
    review check_1c689c164d0a_7 e = .missing ↔ gap check_1c689c164d0a_7 e :=
  gap_iff check_1c689c164d0a_7 e
example : tests check_1c689c164d0a_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第十四条（节选）　设区的市级、县级人民政府卫生健康行政部门应当结合当地人口分布特征、食品消费结构、居民饮食习惯等区域特点，制定本级食品安全风险监测实施方案，
结合特定情况办理
-/
def check_0060519ef94d_14 : Rule := ⟨"设区的市级、县级人民政府卫生健康行政部门", .consider, "结合当地人口分布特征、食品消费结构、居民饮食习惯等区域特点", "制定本级食品安全风险监测实施方案"⟩
theorem rule_0060519ef94d_14 (e : Evidence) :
    review check_0060519ef94d_14 e = .missing ↔ gap check_0060519ef94d_14 e :=
  gap_iff check_0060519ef94d_14 e
example : tests check_0060519ef94d_14 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
