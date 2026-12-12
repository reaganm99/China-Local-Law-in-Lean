import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第三条（节选）　一枚印章管审批应当遵循精简、统一、效能、便民、公开的原则。
并列原则核对
-/
def check_674456536423_3 : Rule := ⟨.principles, "一枚印章管审批", "遵循", "精简", ["统一", "效能", "便民", "公开"]⟩
theorem rule_674456536423_3 (e : Evidence) :
    review check_674456536423_3 e = .unmet ↔ gap check_674456536423_3 e :=
  gap_iff check_674456536423_3 e
example : tests check_674456536423_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第十三条（节选）　五台山文化景观保护范围内从事道路、供水、供电、供气、供热等基础设施建设和开展其他建设活动，应当符合国土空间规划和五台山文化景观保护规划的要求，
规划方案核对
-/
def check_92055c2e7f47_13 : Rule := ⟨.planning, "五台山文化景观保护范围内从事道路、供水、供电、供气、供热等基础设施建设和开展其他建设活动，", "符合", "国土空间规划和五台山文化景观保护规划的要求", []⟩
theorem rule_92055c2e7f47_13 (e : Evidence) :
    review check_92055c2e7f47_13 e = .unmet ↔ gap check_92055c2e7f47_13 e :=
  gap_iff check_92055c2e7f47_13 e
example : tests check_92055c2e7f47_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第十条（节选）　人事行政部门审批人才中介服务机构，应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_e0cc60f4ad96_10 : Rule := ⟨.principles, "人事行政部门审批人才中介服务机构，", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_e0cc60f4ad96_10 (e : Evidence) :
    review check_e0cc60f4ad96_10 e = .unmet ↔ gap check_e0cc60f4ad96_10 e :=
  gap_iff check_e0cc60f4ad96_10 e
example : tests check_e0cc60f4ad96_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第三十四条（节选）　应聘人员应当遵守国家有关辞职、调动的政策规定，
规定要求核对
-/
def check_e0cc60f4ad96_34 : Rule := ⟨.provisions, "应聘人员", "遵守", "国家有关辞职、调动的政策规定", []⟩
theorem rule_e0cc60f4ad96_34 (e : Evidence) :
    review check_e0cc60f4ad96_34 e = .unmet ↔ gap check_e0cc60f4ad96_34 e :=
  gap_iff check_e0cc60f4ad96_34 e
example : tests check_e0cc60f4ad96_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第二十九条（节选）　实行企务公开应当遵守法律、法规以及国家和省其他有关规定，
规定要求核对
-/
def check_eae9ad3893a9_29 : Rule := ⟨.provisions, "实行企务公开", "遵守", "法律、法规以及国家和省其他有关规定", []⟩
theorem rule_eae9ad3893a9_29 (e : Evidence) :
    review check_eae9ad3893a9_29 e = .unmet ↔ gap check_eae9ad3893a9_29 e :=
  gap_iff check_eae9ad3893a9_29 e
example : tests check_eae9ad3893a9_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第二条（节选）　优化营商环境应当坚持市场化、法治化、国际化、便利化的原则，
并列原则核对
-/
def check_1d01b2bea735_2 : Rule := ⟨.principles, "优化营商环境", "坚持", "市场化", ["法治化", "国际化", "便利化"]⟩
theorem rule_1d01b2bea735_2 (e : Evidence) :
    review check_1d01b2bea735_2 e = .unmet ↔ gap check_1d01b2bea735_2 e :=
  gap_iff check_1d01b2bea735_2 e
example : tests check_1d01b2bea735_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第十五条（节选）　在传统村落保护范围内进行新建、扩建、改建和修缮等活动，应当符合传统村落保护发展规划，
规划方案核对
-/
def check_21c924dc56f4_15 : Rule := ⟨.planning, "在传统村落保护范围内进行新建、扩建、改建和修缮等活动，", "符合", "传统村落保护发展规划", []⟩
theorem rule_21c924dc56f4_15 (e : Evidence) :
    review check_21c924dc56f4_15 e = .unmet ↔ gap check_21c924dc56f4_15 e :=
  gap_iff check_21c924dc56f4_15 e
example : tests check_21c924dc56f4_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第五十一条（节选）　重建的公共体育场地设施，应当符合规划要求，
规划方案核对
-/
def check_87760d182a8a_51 : Rule := ⟨.planning, "重建的公共体育场地设施，", "符合", "规划要求", []⟩
theorem rule_87760d182a8a_51 (e : Evidence) :
    review check_87760d182a8a_51 e = .unmet ↔ gap check_87760d182a8a_51 e :=
  gap_iff check_87760d182a8a_51 e
example : tests check_87760d182a8a_51 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第十条（节选）　新建、改建、扩建供热工程应当符合供热专项规划，
规划方案核对
-/
def check_e238e6cd1021_10 : Rule := ⟨.planning, "新建、改建、扩建供热工程", "符合", "供热专项规划", []⟩
theorem rule_e238e6cd1021_10 (e : Evidence) :
    review check_e238e6cd1021_10 e = .unmet ↔ gap check_e238e6cd1021_10 e :=
  gap_iff check_e238e6cd1021_10 e
example : tests check_e238e6cd1021_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第三条（节选）　雁门关农牧交错带发展应当坚持生态优先、绿色发展、农牧结合、草畜一体、加工带动、产出适度的原则。
并列原则核对
-/
def check_a060a236c9e1_3 : Rule := ⟨.principles, "雁门关农牧交错带发展", "坚持", "生态优先", ["绿色发展", "农牧结合", "草畜一体", "加工带动", "产出适度"]⟩
theorem rule_a060a236c9e1_3 (e : Evidence) :
    review check_a060a236c9e1_3 e = .unmet ↔ gap check_a060a236c9e1_3 e :=
  gap_iff check_a060a236c9e1_3 e
example : tests check_a060a236c9e1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第七条（节选）　公路建设应当符合公路规划，
规划方案核对
-/
def check_42190a381f1e_7 : Rule := ⟨.planning, "公路建设", "符合", "公路规划", []⟩
theorem rule_42190a381f1e_7 (e : Evidence) :
    review check_42190a381f1e_7 e = .unmet ↔ gap check_42190a381f1e_7 e :=
  gap_iff check_42190a381f1e_7 e
example : tests check_42190a381f1e_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第二十三条（节选）　经许可在公路上增设平面交叉道口与公路搭接的路段，应当符合《公路养护技术规范》的有关规定，
规定要求核对
-/
def check_42190a381f1e_23 : Rule := ⟨.provisions, "经许可在公路上增设平面交叉道口与公路搭接的路段，", "符合", "《公路养护技术规范》的有关规定", []⟩
theorem rule_42190a381f1e_23 (e : Evidence) :
    review check_42190a381f1e_23 e = .unmet ↔ gap check_42190a381f1e_23 e :=
  gap_iff check_42190a381f1e_23 e
example : tests check_42190a381f1e_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第三条（节选）　促进制造业高质量发展，应当遵循市场主导、政府引导、创新驱动、开放协作、数实融合、绿色低碳、统筹推进、重点突破的原则。
并列原则核对
-/
def check_f217ee8a4972_3 : Rule := ⟨.principles, "促进制造业高质量发展，", "遵循", "市场主导", ["政府引导", "创新驱动", "开放协作", "数实融合", "绿色低碳", "统筹推进", "重点突破"]⟩
theorem rule_f217ee8a4972_3 (e : Evidence) :
    review check_f217ee8a4972_3 e = .unmet ↔ gap check_f217ee8a4972_3 e :=
  gap_iff check_f217ee8a4972_3 e
example : tests check_f217ee8a4972_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第三条（节选）　历史文化名城、名镇、名村、街区和历史建筑的保护应当坚持科学规划、严格保护、合理利用的原则。
并列原则核对
-/
def check_19d203796cb7_3 : Rule := ⟨.principles, "历史文化名城、名镇、名村、街区和历史建筑的保护", "坚持", "科学规划", ["严格保护", "合理利用"]⟩
theorem rule_19d203796cb7_3 (e : Evidence) :
    review check_19d203796cb7_3 e = .unmet ↔ gap check_19d203796cb7_3 e :=
  gap_iff check_19d203796cb7_3 e
example : tests check_19d203796cb7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第三条（节选）　房屋征收与补偿应当遵循决策民主、程序正当、补偿公平、结果公开的原则。
并列原则核对
-/
def check_26b4a3b2de48_3 : Rule := ⟨.principles, "房屋征收与补偿", "遵循", "决策民主", ["程序正当", "补偿公平", "结果公开"]⟩
theorem rule_26b4a3b2de48_3 (e : Evidence) :
    review check_26b4a3b2de48_3 e = .unmet ↔ gap check_26b4a3b2de48_3 e :=
  gap_iff check_26b4a3b2de48_3 e
example : tests check_26b4a3b2de48_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第十条（节选）　生活垃圾治理相关专项规划应当符合本行政区域国民经济和社会发展、国土空间、生态环境保护等规划，
规划方案核对
-/
def check_87fdbc05e6f0_10 : Rule := ⟨.planning, "生活垃圾治理相关专项规划", "符合", "本行政区域国民经济和社会发展、国土空间、生态环境保护等规划", []⟩
theorem rule_87fdbc05e6f0_10 (e : Evidence) :
    review check_87fdbc05e6f0_10 e = .unmet ↔ gap check_87fdbc05e6f0_10 e :=
  gap_iff check_87fdbc05e6f0_10 e
example : tests check_87fdbc05e6f0_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第四十五条（节选）　从事建筑垃圾运输服务的单位应当符合国家和本省有关规定，
规定要求核对
-/
def check_87fdbc05e6f0_45 : Rule := ⟨.provisions, "从事建筑垃圾运输服务的单位", "符合", "国家和本省有关规定", []⟩
theorem rule_87fdbc05e6f0_45 (e : Evidence) :
    review check_87fdbc05e6f0_45 e = .unmet ↔ gap check_87fdbc05e6f0_45 e :=
  gap_iff check_87fdbc05e6f0_45 e
example : tests check_87fdbc05e6f0_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第二十三条（节选）　从事车辆修理、清洗、装饰和再生资源回收的，应当符合城乡容貌管理的要求，
规定要求核对
-/
def check_6a364033d690_23 : Rule := ⟨.provisions, "从事车辆修理、清洗、装饰和再生资源回收的，", "符合", "城乡容貌管理的要求", []⟩
theorem rule_6a364033d690_23 (e : Evidence) :
    review check_6a364033d690_23 e = .unmet ↔ gap check_6a364033d690_23 e :=
  gap_iff check_6a364033d690_23 e
example : tests check_6a364033d690_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第三十六条（节选）　村容村貌建设应当符合乡村规划，
规划方案核对
-/
def check_6a364033d690_36 : Rule := ⟨.planning, "村容村貌建设", "符合", "乡村规划", []⟩
theorem rule_6a364033d690_36 (e : Evidence) :
    review check_6a364033d690_36 e = .unmet ↔ gap check_6a364033d690_36 e :=
  gap_iff check_6a364033d690_36 e
example : tests check_6a364033d690_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第四十三条（节选）　利用城镇空间设置的户外广告、导向牌、指路标志牌、招牌和区域地图等应当符合有关法律、法规的规定和技术规范。
标准规范核对
-/
def check_6a364033d690_43 : Rule := ⟨.technical, "利用城镇空间设置的户外广告、导向牌、指路标志牌、招牌和区域地图等", "符合", "有关法律、法规的规定和技术规范", []⟩
theorem rule_6a364033d690_43 (e : Evidence) :
    review check_6a364033d690_43 e = .unmet ↔ gap check_6a364033d690_43 e :=
  gap_iff check_6a364033d690_43 e
example : tests check_6a364033d690_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第四十八条（节选）　垃圾收集点、转运站和处置场所的设置应当符合国家标准、技术规范和相关规定，
规定要求核对
-/
def check_6a364033d690_48 : Rule := ⟨.provisions, "垃圾收集点、转运站和处置场所的设置", "符合", "国家标准、技术规范和相关规定", []⟩
theorem rule_6a364033d690_48 (e : Evidence) :
    review check_6a364033d690_48 e = .unmet ↔ gap check_6a364033d690_48 e :=
  gap_iff check_6a364033d690_48 e
example : tests check_6a364033d690_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第八条（节选）　城市供水工程建设，应当符合国土空间规划，
规划方案核对
-/
def check_30a492a1f802_8 : Rule := ⟨.planning, "城市供水工程建设，", "符合", "国土空间规划", []⟩
theorem rule_30a492a1f802_8 (e : Evidence) :
    review check_30a492a1f802_8 e = .unmet ↔ gap check_30a492a1f802_8 e :=
  gap_iff check_30a492a1f802_8 e
example : tests check_30a492a1f802_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第三条（节选）　房地产交易，应当遵循合法、自愿、公平和诚实信用的原则。
并列原则核对
-/
def check_f9c337ff9d6b_3 : Rule := ⟨.principles, "房地产交易，", "遵循", "合法", ["自愿", "公平和诚实信用"]⟩
theorem rule_f9c337ff9d6b_3 (e : Evidence) :
    review check_f9c337ff9d6b_3 e = .unmet ↔ gap check_f9c337ff9d6b_3 e :=
  gap_iff check_f9c337ff9d6b_3 e
example : tests check_f9c337ff9d6b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第三十七条（节选）　公有住房和廉租住房租金，应当执行政府价格主管部门制定的标准，
标准规范核对
-/
def check_f9c337ff9d6b_37 : Rule := ⟨.technical, "公有住房和廉租住房租金，", "执行", "政府价格主管部门制定的标准", []⟩
theorem rule_f9c337ff9d6b_37 (e : Evidence) :
    review check_f9c337ff9d6b_37 e = .unmet ↔ gap check_f9c337ff9d6b_37 e :=
  gap_iff check_f9c337ff9d6b_37 e
example : tests check_f9c337ff9d6b_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第八条（节选）　学生应当遵守法律法规和学校管理制度，
规定要求核对
-/
def check_e27fb7a7b4a1_8 : Rule := ⟨.provisions, "学生", "遵守", "法律法规和学校管理制度", []⟩
theorem rule_e27fb7a7b4a1_8 (e : Evidence) :
    review check_e27fb7a7b4a1_8 e = .unmet ↔ gap check_e27fb7a7b4a1_8 e :=
  gap_iff check_e27fb7a7b4a1_8 e
example : tests check_e27fb7a7b4a1_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第六条（节选）　宗教团体、宗教院校、宗教活动场所和信教公民应当遵守宪法、法律、法规以及国家有关规定，
规定要求核对
-/
def check_3db002981768_6 : Rule := ⟨.provisions, "宗教团体、宗教院校、宗教活动场所和信教公民", "遵守", "宪法、法律、法规以及国家有关规定", []⟩
theorem rule_3db002981768_6 (e : Evidence) :
    review check_3db002981768_6 e = .unmet ↔ gap check_3db002981768_6 e :=
  gap_iff check_3db002981768_6 e
example : tests check_3db002981768_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第九条（节选）　设立宗教活动场所应当坚持合理布局、依法审批的原则，
并列原则核对
-/
def check_3db002981768_9 : Rule := ⟨.principles, "设立宗教活动场所", "坚持", "合理布局", ["依法审批"]⟩
theorem rule_3db002981768_9 (e : Evidence) :
    review check_3db002981768_9 e = .unmet ↔ gap check_3db002981768_9 e :=
  gap_iff check_3db002981768_9 e
example : tests check_3db002981768_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第二条（节选）　普通话和规范汉字的使用，应当符合国家通用语言文字的规范和标准。
标准规范核对
-/
def check_9d43749ef6bb_2 : Rule := ⟨.technical, "普通话和规范汉字的使用，", "符合", "国家通用语言文字的规范和标准", []⟩
theorem rule_9d43749ef6bb_2 (e : Evidence) :
    review check_9d43749ef6bb_2 e = .unmet ↔ gap check_9d43749ef6bb_2 e :=
  gap_iff check_9d43749ef6bb_2 e
example : tests check_9d43749ef6bb_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第十一条（节选）　汉语文出版物和信息技术产品用语用字，应当符合国家通用语言文字的规范和标准。
标准规范核对
-/
def check_9d43749ef6bb_11 : Rule := ⟨.technical, "汉语文出版物和信息技术产品用语用字，", "符合", "国家通用语言文字的规范和标准", []⟩
theorem rule_9d43749ef6bb_11 (e : Evidence) :
    review check_9d43749ef6bb_11 e = .unmet ↔ gap check_9d43749ef6bb_11 e :=
  gap_iff check_9d43749ef6bb_11 e
example : tests check_9d43749ef6bb_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第十六条（节选）　人名用字应当符合国家汉字人名规范。
规定要求核对
-/
def check_9d43749ef6bb_16 : Rule := ⟨.provisions, "人名用字", "符合", "国家汉字人名规范", []⟩
theorem rule_9d43749ef6bb_16 (e : Evidence) :
    review check_9d43749ef6bb_16 e = .unmet ↔ gap check_9d43749ef6bb_16 e :=
  gap_iff check_9d43749ef6bb_16 e
example : tests check_9d43749ef6bb_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第十八条（节选）　使用汉字、标点符号、汉语拼音等，应当执行《现代汉语通用字表》《简化字总表》《标点符号用法》《汉语拼音方案》和《汉语拼音正词法基本规则》等标准。
标准规范核对
-/
def check_9d43749ef6bb_18 : Rule := ⟨.technical, "使用汉字、标点符号、汉语拼音等，", "执行", "《现代汉语通用字表》《简化字总表》《标点符号用法》《汉语拼音方案》和《汉语拼音正词法基本规则》等标准", []⟩
theorem rule_9d43749ef6bb_18 (e : Evidence) :
    review check_9d43749ef6bb_18 e = .unmet ↔ gap check_9d43749ef6bb_18 e :=
  gap_iff check_9d43749ef6bb_18 e
example : tests check_9d43749ef6bb_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第二十条（节选）　国防教育教材的编写、审查、出版、发行，应当符合《全民国防教育大纲》的规定。
规定要求核对
-/
def check_f9f04e62cf01_20 : Rule := ⟨.provisions, "国防教育教材的编写、审查、出版、发行，", "符合", "《全民国防教育大纲》的规定", []⟩
theorem rule_f9f04e62cf01_20 (e : Evidence) :
    review check_f9f04e62cf01_20 e = .unmet ↔ gap check_f9f04e62cf01_20 e :=
  gap_iff check_f9f04e62cf01_20 e
example : tests check_f9f04e62cf01_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第二十二条（节选）　以划拨方式取得的国有土地使用权的转让、租赁、抵押，应当遵守国家和本省有关规定。
规定要求核对
-/
def check_d2a70db78af1_22 : Rule := ⟨.provisions, "以划拨方式取得的国有土地使用权的转让、租赁、抵押，", "遵守", "国家和本省有关规定", []⟩
theorem rule_d2a70db78af1_22 (e : Evidence) :
    review check_d2a70db78af1_22 e = .unmet ↔ gap check_d2a70db78af1_22 e :=
  gap_iff check_d2a70db78af1_22 e
example : tests check_d2a70db78af1_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第三十条（节选）　在道路上设置收费站、检查站应当符合道路交通安全、畅通的要求。
规定要求核对
-/
def check_4729a5747ba5_30 : Rule := ⟨.provisions, "在道路上设置收费站、检查站", "符合", "道路交通安全、畅通的要求", []⟩
theorem rule_4729a5747ba5_30 (e : Evidence) :
    review check_4729a5747ba5_30 e = .unmet ↔ gap check_4729a5747ba5_30 e :=
  gap_iff check_4729a5747ba5_30 e
example : tests check_4729a5747ba5_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第三条（节选）　小杂粮产业发展应当坚持政府引导、市场主导、创新驱动、品牌引领、绿色发展的原则。
并列原则核对
-/
def check_8ff6659734f8_3 : Rule := ⟨.principles, "小杂粮产业发展", "坚持", "政府引导", ["市场主导", "创新驱动", "品牌引领", "绿色发展"]⟩
theorem rule_8ff6659734f8_3 (e : Evidence) :
    review check_8ff6659734f8_3 e = .unmet ↔ gap check_8ff6659734f8_3 e :=
  gap_iff check_8ff6659734f8_3 e
example : tests check_8ff6659734f8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第四条（节选）　工程建设项目招标投标活动应当遵循公开、公平、公正和诚实信用的原则。
并列原则核对
-/
def check_18b91f7b3923_4 : Rule := ⟨.principles, "工程建设项目招标投标活动", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_18b91f7b3923_4 (e : Evidence) :
    review check_18b91f7b3923_4 e = .unmet ↔ gap check_18b91f7b3923_4 e :=
  gap_iff check_18b91f7b3923_4 e
example : tests check_18b91f7b3923_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第三条（节选）　平遥古城保护应当遵循科学规划、整体保护、合理利用、统一管理的原则，
并列原则核对
-/
def check_5b7b12dccc7e_3 : Rule := ⟨.principles, "平遥古城保护", "遵循", "科学规划", ["整体保护", "合理利用", "统一管理"]⟩
theorem rule_5b7b12dccc7e_3 (e : Evidence) :
    review check_5b7b12dccc7e_3 e = .unmet ↔ gap check_5b7b12dccc7e_3 e :=
  gap_iff check_5b7b12dccc7e_3 e
example : tests check_5b7b12dccc7e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文节选
第三条（节选）　康养产业发展应当坚持政府引导、市场主导、绿色发展、突出特色、产业融合的原则。
并列原则核对
-/
def check_d7c93ab30446_3 : Rule := ⟨.principles, "康养产业发展", "坚持", "政府引导", ["市场主导", "绿色发展", "突出特色", "产业融合"]⟩
theorem rule_d7c93ab30446_3 (e : Evidence) :
    review check_d7c93ab30446_3 e = .unmet ↔ gap check_d7c93ab30446_3 e :=
  gap_iff check_d7c93ab30446_3 e
example : tests check_d7c93ab30446_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文节选
第十九条（节选）　康养服务项目应当符合国家和本省有关标准。
标准规范核对
-/
def check_d7c93ab30446_19 : Rule := ⟨.technical, "康养服务项目", "符合", "国家和本省有关标准", []⟩
theorem rule_d7c93ab30446_19 (e : Evidence) :
    review check_d7c93ab30446_19 e = .unmet ↔ gap check_d7c93ab30446_19 e :=
  gap_iff check_d7c93ab30446_19 e
example : tests check_d7c93ab30446_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第四条（节选）　开展慈善活动，应当遵循合法、自愿、诚信、非营利的原则，
并列原则核对
-/
def check_62dfd32adbe0_4 : Rule := ⟨.principles, "开展慈善活动，", "遵循", "合法", ["自愿", "诚信", "非营利"]⟩
theorem rule_62dfd32adbe0_4 (e : Evidence) :
    review check_62dfd32adbe0_4 e = .unmet ↔ gap check_62dfd32adbe0_4 e :=
  gap_iff check_62dfd32adbe0_4 e
example : tests check_62dfd32adbe0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第四十八条（节选）　国家机关应当遵循公正、公平、便民的原则，
并列原则核对
-/
def check_a5742c337488_48 : Rule := ⟨.principles, "国家机关", "遵循", "公正", ["公平", "便民"]⟩
theorem rule_a5742c337488_48 (e : Evidence) :
    review check_a5742c337488_48 e = .unmet ↔ gap check_a5742c337488_48 e :=
  gap_iff check_a5742c337488_48 e
example : tests check_a5742c337488_48 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第四条（节选）　旅游资源开发应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_42fac611b41c_4 : Rule := ⟨.provisions, "旅游资源开发", "遵守", "有关法律、法规的规定", []⟩
theorem rule_42fac611b41c_4 (e : Evidence) :
    review check_42fac611b41c_4 e = .unmet ↔ gap check_42fac611b41c_4 e :=
  gap_iff check_42fac611b41c_4 e
example : tests check_42fac611b41c_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第十八条（节选）　市（地）、县（市、区）旅游资源开发、利用和保护规划，应当符合全省旅游资源开发、利用和保护规划，
规划方案核对
-/
def check_d1eefdaebe9d_18 : Rule := ⟨.planning, "市（地）、县（市、区）旅游资源开发、利用和保护规划，", "符合", "全省旅游资源开发、利用和保护规划", []⟩
theorem rule_d1eefdaebe9d_18 (e : Evidence) :
    review check_d1eefdaebe9d_18 e = .unmet ↔ gap check_d1eefdaebe9d_18 e :=
  gap_iff check_d1eefdaebe9d_18 e
example : tests check_d1eefdaebe9d_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第十九条（节选）　旅游景区、景点经营权的转让，应当符合国家和省的有关规定，
规定要求核对
-/
def check_d1eefdaebe9d_19 : Rule := ⟨.provisions, "旅游景区、景点经营权的转让，", "符合", "国家和省的有关规定", []⟩
theorem rule_d1eefdaebe9d_19 (e : Evidence) :
    review check_d1eefdaebe9d_19 e = .unmet ↔ gap check_d1eefdaebe9d_19 e :=
  gap_iff check_d1eefdaebe9d_19 e
example : tests check_d1eefdaebe9d_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第二十一条（节选）　国内外投资者开发旅游资源，兴建旅游设施，应当符合旅游资源开发、利用和保护规划，
规划方案核对
-/
def check_d1eefdaebe9d_21 : Rule := ⟨.planning, "国内外投资者开发旅游资源，兴建旅游设施，", "符合", "旅游资源开发、利用和保护规划", []⟩
theorem rule_d1eefdaebe9d_21 (e : Evidence) :
    review check_d1eefdaebe9d_21 e = .unmet ↔ gap check_d1eefdaebe9d_21 e :=
  gap_iff check_d1eefdaebe9d_21 e
example : tests check_d1eefdaebe9d_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第四十五条（节选）　旅游景区、景点的门票价格，必须执行政府价格主管部门的规定，
规定要求核对
-/
def check_d1eefdaebe9d_45 : Rule := ⟨.provisions, "旅游景区、景点的门票价格，", "执行", "政府价格主管部门的规定", []⟩
theorem rule_d1eefdaebe9d_45 (e : Evidence) :
    review check_d1eefdaebe9d_45 e = .unmet ↔ gap check_d1eefdaebe9d_45 e :=
  gap_iff check_d1eefdaebe9d_45 e
example : tests check_d1eefdaebe9d_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第十三条（节选）　固定无线电台（站）的选址，应当符合城乡规划、土地利用总体规划和环境保护及电磁辐射防护要求。
规定要求核对
-/
def check_86d81edf253f_13 : Rule := ⟨.provisions, "固定无线电台（站）的选址，", "符合", "城乡规划、土地利用总体规划和环境保护及电磁辐射防护要求", []⟩
theorem rule_86d81edf253f_13 (e : Evidence) :
    review check_86d81edf253f_13 e = .unmet ↔ gap check_86d81edf253f_13 e :=
  gap_iff check_86d81edf253f_13 e
example : tests check_86d81edf253f_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第三十一条（节选）　辐射无线电波的非无线电设备应当符合国家标准和国家无线电管理的有关规定。
规定要求核对
-/
def check_86d81edf253f_31 : Rule := ⟨.provisions, "辐射无线电波的非无线电设备", "符合", "国家标准和国家无线电管理的有关规定", []⟩
theorem rule_86d81edf253f_31 (e : Evidence) :
    review check_86d81edf253f_31 e = .unmet ↔ gap check_86d81edf253f_31 e :=
  gap_iff check_86d81edf253f_31 e
example : tests check_86d81edf253f_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第二条（节选）　村民委员会的选举，应当坚持村民自治和公开、公平、公正的原则。
并列原则核对
-/
def check_f0dd1ae32a6b_2 : Rule := ⟨.principles, "村民委员会的选举，", "坚持", "村民自治和公开", ["公平", "公正"]⟩
theorem rule_f0dd1ae32a6b_2 (e : Evidence) :
    review check_f0dd1ae32a6b_2 e = .unmet ↔ gap check_f0dd1ae32a6b_2 e :=
  gap_iff check_f0dd1ae32a6b_2 e
example : tests check_f0dd1ae32a6b_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第十条（节选）　国有林单位申请设立森林公园，应当符合当地森林公园发展规划。
规划方案核对
-/
def check_11f5a6be7026_10 : Rule := ⟨.planning, "国有林单位申请设立森林公园，", "符合", "当地森林公园发展规划", []⟩
theorem rule_11f5a6be7026_10 (e : Evidence) :
    review check_11f5a6be7026_10 e = .unmet ↔ gap check_11f5a6be7026_10 e :=
  gap_iff check_11f5a6be7026_10 e
example : tests check_11f5a6be7026_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第二十二条（节选）　森林公园内建设各类永久性设施，应当符合森林公园总体规划，
规划方案核对
-/
def check_11f5a6be7026_22 : Rule := ⟨.planning, "森林公园内建设各类永久性设施，", "符合", "森林公园总体规划", []⟩
theorem rule_11f5a6be7026_22 (e : Evidence) :
    review check_11f5a6be7026_22 e = .unmet ↔ gap check_11f5a6be7026_22 e :=
  gap_iff check_11f5a6be7026_22 e
example : tests check_11f5a6be7026_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第二十六条（节选）　既有民用建筑节能改造应当符合民用建筑节能强制性标准，
标准规范核对
-/
def check_fe8bf1208709_26 : Rule := ⟨.technical, "既有民用建筑节能改造", "符合", "民用建筑节能强制性标准", []⟩
theorem rule_fe8bf1208709_26 (e : Evidence) :
    review check_fe8bf1208709_26 e = .unmet ↔ gap check_fe8bf1208709_26 e :=
  gap_iff check_fe8bf1208709_26 e
example : tests check_fe8bf1208709_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第三条（节选）　民营经济发展促进工作应当坚持完善服务、市场调节、依法规范、公平竞争、保障权益的原则。
并列原则核对
-/
def check_f5bc3fadea96_3 : Rule := ⟨.principles, "民营经济发展促进工作", "坚持", "完善服务", ["市场调节", "依法规范", "公平竞争", "保障权益"]⟩
theorem rule_f5bc3fadea96_3 (e : Evidence) :
    review check_f5bc3fadea96_3 e = .unmet ↔ gap check_f5bc3fadea96_3 e :=
  gap_iff check_f5bc3fadea96_3 e
example : tests check_f5bc3fadea96_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第三条（节选）　开发利用和保护气候资源应当坚持统筹规划、科学开发、合理利用、趋利避害的原则。
并列原则核对
-/
def check_8722c52b9c5c_3 : Rule := ⟨.principles, "开发利用和保护气候资源", "坚持", "统筹规划", ["科学开发", "合理利用", "趋利避害"]⟩
theorem rule_8722c52b9c5c_3 (e : Evidence) :
    review check_8722c52b9c5c_3 e = .unmet ↔ gap check_8722c52b9c5c_3 e :=
  gap_iff check_8722c52b9c5c_3 e
example : tests check_8722c52b9c5c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第二十五条（节选）　任何单位和个人向水工程的水源区、输水配水渠系内排水时，其水质必须符合国家规定的用水户水质标准。
标准规范核对
-/
def check_3de1d05ccfc0_25 : Rule := ⟨.technical, "任何单位和个人向水工程的水源区、输水配水渠系内排水时，其水质", "符合", "国家规定的用水户水质标准", []⟩
theorem rule_3de1d05ccfc0_25 (e : Evidence) :
    review check_3de1d05ccfc0_25 e = .unmet ↔ gap check_3de1d05ccfc0_25 e :=
  gap_iff check_3de1d05ccfc0_25 e
example : tests check_3de1d05ccfc0_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第四十二条（节选）　用于洗浴等涉及健康的循环用水必须符合国家规定的卫生标准。
标准规范核对
-/
def check_1afa8a0a96d5_42 : Rule := ⟨.technical, "用于洗浴等涉及健康的循环用水", "符合", "国家规定的卫生标准", []⟩
theorem rule_1afa8a0a96d5_42 (e : Evidence) :
    review check_1afa8a0a96d5_42 e = .unmet ↔ gap check_1afa8a0a96d5_42 e :=
  gap_iff check_1afa8a0a96d5_42 e
example : tests check_1afa8a0a96d5_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第四条（节选）　永久性生态公益林保护应当遵循政府主导、统一管理、严格保护的原则。
并列原则核对
-/
def check_52ff6c746df4_4 : Rule := ⟨.principles, "永久性生态公益林保护", "遵循", "政府主导", ["统一管理", "严格保护"]⟩
theorem rule_52ff6c746df4_4 (e : Evidence) :
    review check_52ff6c746df4_4 e = .unmet ↔ gap check_52ff6c746df4_4 e :=
  gap_iff check_52ff6c746df4_4 e
example : tests check_52ff6c746df4_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第三十条（节选）　涉及林木采伐的应当执行森林采伐限额管理规定，
规定要求核对
-/
def check_52ff6c746df4_30 : Rule := ⟨.provisions, "涉及林木采伐的", "执行", "森林采伐限额管理规定", []⟩
theorem rule_52ff6c746df4_30 (e : Evidence) :
    review check_52ff6c746df4_30 e = .unmet ↔ gap check_52ff6c746df4_30 e :=
  gap_iff check_52ff6c746df4_30 e
example : tests check_52ff6c746df4_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第十三条（节选）　流域内新建水工程及其设施应当符合流域水资源管理和水环境保护综合规划和专业规划的要求，
规划方案核对
-/
def check_e47aae4d68ce_13 : Rule := ⟨.planning, "流域内新建水工程及其设施", "符合", "流域水资源管理和水环境保护综合规划和专业规划的要求", []⟩
theorem rule_e47aae4d68ce_13 (e : Evidence) :
    review check_e47aae4d68ce_13 e = .unmet ↔ gap check_e47aae4d68ce_13 e :=
  gap_iff check_e47aae4d68ce_13 e
example : tests check_e47aae4d68ce_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第四条（节选）　在汾河流域进行生态修复与保护应当坚持统一规划、保护优先、因地制宜、科学修复的原则。
并列原则核对
-/
def check_900383ee45fc_4 : Rule := ⟨.principles, "在汾河流域进行生态修复与保护", "坚持", "统一规划", ["保护优先", "因地制宜", "科学修复"]⟩
theorem rule_900383ee45fc_4 (e : Evidence) :
    review check_900383ee45fc_4 e = .unmet ↔ gap check_900383ee45fc_4 e :=
  gap_iff check_900383ee45fc_4 e
example : tests check_900383ee45fc_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第二十六条（节选）　汾河流域水量调度应当遵循总量控制、断面流量控制、分级管理的原则，
并列原则核对
-/
def check_900383ee45fc_26 : Rule := ⟨.principles, "汾河流域水量调度", "遵循", "总量控制", ["断面流量控制", "分级管理"]⟩
theorem rule_900383ee45fc_26 (e : Evidence) :
    review check_900383ee45fc_26 e = .unmet ↔ gap check_900383ee45fc_26 e :=
  gap_iff check_900383ee45fc_26 e
example : tests check_900383ee45fc_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第二十八条（节选）　在河道管理和保护范围内建设拦河、跨河建筑物、构筑物，铺设跨河管道、电缆，应当符合国家规定的防洪标准和其他有关的技术要求，
标准规范核对
-/
def check_900383ee45fc_28 : Rule := ⟨.technical, "在河道管理和保护范围内建设拦河、跨河建筑物、构筑物，铺设跨河管道、电缆，", "符合", "国家规定的防洪标准和其他有关的技术要求", []⟩
theorem rule_900383ee45fc_28 (e : Evidence) :
    review check_900383ee45fc_28 e = .unmet ↔ gap check_900383ee45fc_28 e :=
  gap_iff check_900383ee45fc_28 e
example : tests check_900383ee45fc_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第二十四条（节选）　利用河道进行灌溉、供水、水力发电、渔业养殖等活动，应当符合河道整治、防洪、水域岸线保护利用规划和有关技术要求。
标准规范核对
-/
def check_5fd285067b00_24 : Rule := ⟨.technical, "利用河道进行灌溉、供水、水力发电、渔业养殖等活动，", "符合", "河道整治、防洪、水域岸线保护利用规划和有关技术要求", []⟩
theorem rule_5fd285067b00_24 (e : Evidence) :
    review check_5fd285067b00_24 e = .unmet ↔ gap check_5fd285067b00_24 e :=
  gap_iff check_5fd285067b00_24 e
example : tests check_5fd285067b00_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第三条（节选）　泉域水资源保护应当坚持统筹规划、保护优先、集约利用、系统治理的原则。
并列原则核对
-/
def check_24e5e4512db4_3 : Rule := ⟨.principles, "泉域水资源保护", "坚持", "统筹规划", ["保护优先", "集约利用", "系统治理"]⟩
theorem rule_24e5e4512db4_3 (e : Evidence) :
    review check_24e5e4512db4_3 e = .unmet ↔ gap check_24e5e4512db4_3 e :=
  gap_iff check_24e5e4512db4_3 e
example : tests check_24e5e4512db4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第三条（节选）　燃气管理工作应当遵循统筹规划、许可准入、保障安全、确保供应、规范服务、节能高效的原则。
并列原则核对
-/
def check_4af4c06e380b_3 : Rule := ⟨.principles, "燃气管理工作", "遵循", "统筹规划", ["许可准入", "保障安全", "确保供应", "规范服务", "节能高效"]⟩
theorem rule_4af4c06e380b_3 (e : Evidence) :
    review check_4af4c06e380b_3 e = .unmet ↔ gap check_4af4c06e380b_3 e :=
  gap_iff check_4af4c06e380b_3 e
example : tests check_4af4c06e380b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第七条（节选）　物业服务区域的划分，应当遵循规划在先、自然分割、功能完善、便民利民的原则，
并列原则核对
-/
def check_17b1f4937134_7 : Rule := ⟨.principles, "物业服务区域的划分，", "遵循", "规划在先", ["自然分割", "功能完善", "便民利民"]⟩
theorem rule_17b1f4937134_7 (e : Evidence) :
    review check_17b1f4937134_7 e = .unmet ↔ gap check_17b1f4937134_7 e :=
  gap_iff check_17b1f4937134_7 e
example : tests check_17b1f4937134_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第三条（节选）　电动自行车管理应当遵循科学规划、依法管理、协同共治、保障安全的原则。
并列原则核对
-/
def check_dadaa28b07cc_3 : Rule := ⟨.principles, "电动自行车管理", "遵循", "科学规划", ["依法管理", "协同共治", "保障安全"]⟩
theorem rule_dadaa28b07cc_3 (e : Evidence) :
    review check_dadaa28b07cc_3 e = .unmet ↔ gap check_dadaa28b07cc_3 e :=
  gap_iff check_dadaa28b07cc_3 e
example : tests check_dadaa28b07cc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第八条（节选）　生产、销售的电动自行车和蓄电池、充电器、乘员头盔等配套产品，应当符合国家标准；
标准规范核对
-/
def check_dadaa28b07cc_8 : Rule := ⟨.technical, "生产、销售的电动自行车和蓄电池、充电器、乘员头盔等配套产品，", "符合", "国家标准", []⟩
theorem rule_dadaa28b07cc_8 (e : Evidence) :
    review check_dadaa28b07cc_8 e = .unmet ↔ gap check_dadaa28b07cc_8 e :=
  gap_iff check_dadaa28b07cc_8 e
example : tests check_dadaa28b07cc_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第二十四条（节选）　电动自行车停放场所、充换电设施的规划建设，应当符合消防技术标准和管理规定，
规定要求核对
-/
def check_dadaa28b07cc_24 : Rule := ⟨.provisions, "电动自行车停放场所、充换电设施的规划建设，", "符合", "消防技术标准和管理规定", []⟩
theorem rule_dadaa28b07cc_24 (e : Evidence) :
    review check_dadaa28b07cc_24 e = .unmet ↔ gap check_dadaa28b07cc_24 e :=
  gap_iff check_dadaa28b07cc_24 e
example : tests check_dadaa28b07cc_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第十四条（节选）　畜禽定点屠宰厂（场）应当执行国家待宰静养有关标准，
标准规范核对
-/
def check_0bf1c96b9d2f_14 : Rule := ⟨.technical, "畜禽定点屠宰厂（场）", "执行", "国家待宰静养有关标准", []⟩
theorem rule_0bf1c96b9d2f_14 (e : Evidence) :
    review check_0bf1c96b9d2f_14 e = .unmet ↔ gap check_0bf1c96b9d2f_14 e :=
  gap_iff check_0bf1c96b9d2f_14 e
example : tests check_0bf1c96b9d2f_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第三条（节选）　社会信用工作应当坚持政府推动、社会共建、公开公正、信息共享、保护权益、奖惩结合的原则。
并列原则核对
-/
def check_6a9c7b1d79ed_3 : Rule := ⟨.principles, "社会信用工作", "坚持", "政府推动", ["社会共建", "公开公正", "信息共享", "保护权益", "奖惩结合"]⟩
theorem rule_6a9c7b1d79ed_3 (e : Evidence) :
    review check_6a9c7b1d79ed_3 e = .unmet ↔ gap check_6a9c7b1d79ed_3 e :=
  gap_iff check_6a9c7b1d79ed_3 e
example : tests check_6a9c7b1d79ed_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第三十六条（节选）　信用服务机构使用、加工信用信息，提供信用产品，应当遵循合法、客观、公正、审慎、安全的原则，
并列原则核对
-/
def check_6a9c7b1d79ed_36 : Rule := ⟨.principles, "信用服务机构使用、加工信用信息，提供信用产品，", "遵循", "合法", ["客观", "公正", "审慎", "安全"]⟩
theorem rule_6a9c7b1d79ed_36 (e : Evidence) :
    review check_6a9c7b1d79ed_36 e = .unmet ↔ gap check_6a9c7b1d79ed_36 e :=
  gap_iff check_6a9c7b1d79ed_36 e
example : tests check_6a9c7b1d79ed_36 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第十七条（节选）　私营企业应当执行国家对女职工和未成年工特殊的劳动保护规定，
规定要求核对
-/
def check_8ebf19f43179_17 : Rule := ⟨.provisions, "私营企业", "执行", "国家对女职工和未成年工特殊的劳动保护规定", []⟩
theorem rule_8ebf19f43179_17 (e : Evidence) :
    review check_8ebf19f43179_17 e = .unmet ↔ gap check_8ebf19f43179_17 e :=
  gap_iff check_8ebf19f43179_17 e
example : tests check_8ebf19f43179_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第十三条（节选）　制定应急预案应当符合《中华人民共和国突发事件应对法》第十八条的规定。
规定要求核对
-/
def check_3b529a425401_13 : Rule := ⟨.provisions, "制定应急预案", "符合", "《中华人民共和国突发事件应对法》第十八条的规定", []⟩
theorem rule_3b529a425401_13 (e : Evidence) :
    review check_3b529a425401_13 e = .unmet ↔ gap check_3b529a425401_13 e :=
  gap_iff check_3b529a425401_13 e
example : tests check_3b529a425401_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第十八条（节选）　在红色文化遗址建设控制地带内进行工程建设的，应当符合红色文化遗址保护规划的要求，
规划方案核对
-/
def check_22c37e5f6dd7_18 : Rule := ⟨.planning, "在红色文化遗址建设控制地带内进行工程建设的，", "符合", "红色文化遗址保护规划的要求", []⟩
theorem rule_22c37e5f6dd7_18 (e : Evidence) :
    review check_22c37e5f6dd7_18 e = .unmet ↔ gap check_22c37e5f6dd7_18 e :=
  gap_iff check_22c37e5f6dd7_18 e
example : tests check_22c37e5f6dd7_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第二十三条（节选）　红色文化遗址的修缮，应当遵循不改变遗址原状、最小干预的原则，
并列原则核对
-/
def check_22c37e5f6dd7_23 : Rule := ⟨.principles, "红色文化遗址的修缮，", "遵循", "不改变遗址原状", ["最小干预"]⟩
theorem rule_22c37e5f6dd7_23 (e : Evidence) :
    review check_22c37e5f6dd7_23 e = .unmet ↔ gap check_22c37e5f6dd7_23 e :=
  gap_iff check_22c37e5f6dd7_23 e
example : tests check_22c37e5f6dd7_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第二十九条（节选）　建筑工程的建设、设计、施工、监理等单位应当执行国家和省有关建筑节能标准。
标准规范核对
-/
def check_97994a3462b1_29 : Rule := ⟨.technical, "建筑工程的建设、设计、施工、监理等单位", "执行", "国家和省有关建筑节能标准", []⟩
theorem rule_97994a3462b1_29 (e : Evidence) :
    review check_97994a3462b1_29 e = .unmet ↔ gap check_97994a3462b1_29 e :=
  gap_iff check_97994a3462b1_29 e
example : tests check_97994a3462b1_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第三十条（节选）　营运机动车辆、船舶的能耗应当符合国家规定的能耗标准，
标准规范核对
-/
def check_97994a3462b1_30 : Rule := ⟨.technical, "营运机动车辆、船舶的能耗", "符合", "国家规定的能耗标准", []⟩
theorem rule_97994a3462b1_30 (e : Evidence) :
    review check_97994a3462b1_30 e = .unmet ↔ gap check_97994a3462b1_30 e :=
  gap_iff check_97994a3462b1_30 e
example : tests check_97994a3462b1_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第三条（节选）　行政执法应当遵循职权法定、公平公正、程序正当、高效便民、权责统一的原则。
并列原则核对
-/
def check_c7eb78371378_3 : Rule := ⟨.principles, "行政执法", "遵循", "职权法定", ["公平公正", "程序正当", "高效便民", "权责统一"]⟩
theorem rule_c7eb78371378_3 (e : Evidence) :
    review check_c7eb78371378_3 e = .unmet ↔ gap check_c7eb78371378_3 e :=
  gap_iff check_c7eb78371378_3 e
example : tests check_c7eb78371378_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第二十五条（节选）　通信设施建设应当符合电磁辐射防护标准。
标准规范核对
-/
def check_c877cf91a0ca_25 : Rule := ⟨.technical, "通信设施建设", "符合", "电磁辐射防护标准", []⟩
theorem rule_c877cf91a0ca_25 (e : Evidence) :
    review check_c877cf91a0ca_25 e = .unmet ↔ gap check_c877cf91a0ca_25 e :=
  gap_iff check_c877cf91a0ca_25 e
example : tests check_c877cf91a0ca_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第三十七条（节选）　货物运输超限超载治理工作应当坚持政府主导、部门联动、源头治理、属地管理的原则。
并列原则核对
-/
def check_299b4f41a4cb_37 : Rule := ⟨.principles, "货物运输超限超载治理工作", "坚持", "政府主导", ["部门联动", "源头治理", "属地管理"]⟩
theorem rule_299b4f41a4cb_37 (e : Evidence) :
    review check_299b4f41a4cb_37 e = .unmet ↔ gap check_299b4f41a4cb_37 e :=
  gap_iff check_299b4f41a4cb_37 e
example : tests check_299b4f41a4cb_37 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第四条（节选）　预防和制止餐饮浪费工作应当坚持政府主导、部门监管、行业自律、个人约束的原则。
并列原则核对
-/
def check_d1ab33cc2c2b_4 : Rule := ⟨.principles, "预防和制止餐饮浪费工作", "坚持", "政府主导", ["部门监管", "行业自律", "个人约束"]⟩
theorem rule_d1ab33cc2c2b_4 (e : Evidence) :
    review check_d1ab33cc2c2b_4 e = .unmet ↔ gap check_d1ab33cc2c2b_4 e :=
  gap_iff check_d1ab33cc2c2b_4 e
example : tests check_d1ab33cc2c2b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第二十条（节选）　风景名胜区的保护与利用，应当坚持保护优先、利用服从保护的原则。
并列原则核对
-/
def check_3b799e172a21_20 : Rule := ⟨.principles, "风景名胜区的保护与利用，", "坚持", "保护优先", ["利用服从保护"]⟩
theorem rule_3b799e172a21_20 (e : Evidence) :
    review check_3b799e172a21_20 e = .unmet ↔ gap check_3b799e172a21_20 e :=
  gap_iff check_3b799e172a21_20 e
example : tests check_3b799e172a21_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第三条（节选）　高速公路管理应当遵循依法规范、集中统一、安全高效、畅通便民的原则。
并列原则核对
-/
def check_bc3d1024eb4a_3 : Rule := ⟨.principles, "高速公路管理", "遵循", "依法规范", ["集中统一", "安全高效", "畅通便民"]⟩
theorem rule_bc3d1024eb4a_3 (e : Evidence) :
    review check_bc3d1024eb4a_3 e = .unmet ↔ gap check_bc3d1024eb4a_3 e :=
  gap_iff check_bc3d1024eb4a_3 e
example : tests check_bc3d1024eb4a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
