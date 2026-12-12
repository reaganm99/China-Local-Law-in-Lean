import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第三条（节选）　专利促进与保护工作应当遵循激励创新、有效运用、依法保护、科学管理和便捷服务的原则。
并列原则核对
-/
def check_732d5ae21aba_3 : Rule := ⟨.principles, "专利促进与保护工作", "遵循", "激励创新", ["有效运用", "依法保护", "科学管理和便捷服务"]⟩
theorem rule_732d5ae21aba_3 (e : Evidence) :
    review check_732d5ae21aba_3 e = .unmet ↔ gap check_732d5ae21aba_3 e :=
  gap_iff check_732d5ae21aba_3 e
example : tests check_732d5ae21aba_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第五十一条（节选）　从事中医药的对外交流与合作，应当遵守国家有关法律、法规和自治区的有关规定。
规定要求核对
-/
def check_ee63266b09b3_51 : Rule := ⟨.provisions, "从事中医药的对外交流与合作，", "遵守", "国家有关法律、法规和自治区的有关规定", []⟩
theorem rule_ee63266b09b3_51 (e : Evidence) :
    review check_ee63266b09b3_51 e = .unmet ↔ gap check_ee63266b09b3_51 e :=
  gap_iff check_ee63266b09b3_51 e
example : tests check_ee63266b09b3_51 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第九条（节选）　新建矿山应当执行绿色矿山建设标准，
标准规范核对
-/
def check_53686dbd0bf8_9 : Rule := ⟨.technical, "新建矿山", "执行", "绿色矿山建设标准", []⟩
theorem rule_53686dbd0bf8_9 (e : Evidence) :
    review check_53686dbd0bf8_9 e = .unmet ↔ gap check_53686dbd0bf8_9 e :=
  gap_iff check_53686dbd0bf8_9 e
example : tests check_53686dbd0bf8_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文节选
第三条（节选）　价格监督检查应当遵循合法、公正、公开的原则，
并列原则核对
-/
def check_b691a735d832_3 : Rule := ⟨.principles, "价格监督检查", "遵循", "合法", ["公正", "公开"]⟩
theorem rule_b691a735d832_3 (e : Evidence) :
    review check_b691a735d832_3 e = .unmet ↔ gap check_b691a735d832_3 e :=
  gap_iff check_b691a735d832_3 e
example : tests check_b691a735d832_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第十九条（节选）　元上都遗址保护范围和建设控制地带内的建设项目应当符合《元上都遗址保护总体规划》和《元上都遗址保护管理规划》规定的要求，
规定要求核对
-/
def check_853764cc5acd_19 : Rule := ⟨.provisions, "元上都遗址保护范围和建设控制地带内的建设项目", "符合", "《元上都遗址保护总体规划》和《元上都遗址保护管理规划》规定的要求", []⟩
theorem rule_853764cc5acd_19 (e : Evidence) :
    review check_853764cc5acd_19 e = .unmet ↔ gap check_853764cc5acd_19 e :=
  gap_iff check_853764cc5acd_19 e
example : tests check_853764cc5acd_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第三十二条（节选）　公益性体育健身设施的建设应当遵循统筹安排、合理布局、方便群众和规范实用的原则。
并列原则核对
-/
def check_1ed447b22618_32 : Rule := ⟨.principles, "公益性体育健身设施的建设", "遵循", "统筹安排", ["合理布局", "方便群众和规范实用"]⟩
theorem rule_1ed447b22618_32 (e : Evidence) :
    review check_1ed447b22618_32 e = .unmet ↔ gap check_1ed447b22618_32 e :=
  gap_iff check_1ed447b22618_32 e
example : tests check_1ed447b22618_32 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第二十一条（节选）　向社会公开披露公共信用信息应当符合法律、法规的规定，
规定要求核对
-/
def check_d3c87271b1e8_21 : Rule := ⟨.provisions, "向社会公开披露公共信用信息", "符合", "法律、法规的规定", []⟩
theorem rule_d3c87271b1e8_21 (e : Evidence) :
    review check_d3c87271b1e8_21 e = .unmet ↔ gap check_d3c87271b1e8_21 e :=
  gap_iff check_d3c87271b1e8_21 e
example : tests check_d3c87271b1e8_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第六条（节选）　公证机构办理公证，应当坚持合法、客观、公正的原则。
并列原则核对
-/
def check_72f411ea4910_6 : Rule := ⟨.principles, "公证机构办理公证，", "坚持", "合法", ["客观", "公正"]⟩
theorem rule_72f411ea4910_6 (e : Evidence) :
    review check_72f411ea4910_6 e = .unmet ↔ gap check_72f411ea4910_6 e :=
  gap_iff check_72f411ea4910_6 e
example : tests check_72f411ea4910_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第二十一条（节选）　申请领取种子生产经营许可证应当符合国务院农业农村主管部门的相关规定。
规定要求核对
-/
def check_f5708e579131_21 : Rule := ⟨.provisions, "申请领取种子生产经营许可证", "符合", "国务院农业农村主管部门的相关规定", []⟩
theorem rule_f5708e579131_21 (e : Evidence) :
    review check_f5708e579131_21 e = .unmet ↔ gap check_f5708e579131_21 e :=
  gap_iff check_f5708e579131_21 e
example : tests check_f5708e579131_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第五十五条（节选）　嘎查村民委员会自行筹集村道建设、养护资金的，应当遵循个体自愿、量力而行的原则，
并列原则核对
-/
def check_96b796410faf_55 : Rule := ⟨.principles, "嘎查村民委员会自行筹集村道建设、养护资金的，", "遵循", "个体自愿", ["量力而行"]⟩
theorem rule_96b796410faf_55 (e : Evidence) :
    review check_96b796410faf_55 e = .unmet ↔ gap check_96b796410faf_55 e :=
  gap_iff check_96b796410faf_55 e
example : tests check_96b796410faf_55 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第十一条（节选）　农村牧区饮用水供水工程的设计、施工应当符合法律、法规的规定和工程建设标准；
标准规范核对
-/
def check_0448ab8b6778_11 : Rule := ⟨.technical, "农村牧区饮用水供水工程的设计、施工", "符合", "法律、法规的规定和工程建设标准", []⟩
theorem rule_0448ab8b6778_11 (e : Evidence) :
    review check_0448ab8b6778_11 e = .unmet ↔ gap check_0448ab8b6778_11 e :=
  gap_iff check_0448ab8b6778_11 e
example : tests check_0448ab8b6778_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第十八条（节选）　供水单位使用的涉及饮用水卫生安全的产品应当符合国家卫生标准和卫生规范，
规定要求核对
-/
def check_0448ab8b6778_18 : Rule := ⟨.provisions, "供水单位使用的涉及饮用水卫生安全的产品", "符合", "国家卫生标准和卫生规范", []⟩
theorem rule_0448ab8b6778_18 (e : Evidence) :
    review check_0448ab8b6778_18 e = .unmet ↔ gap check_0448ab8b6778_18 e :=
  gap_iff check_0448ab8b6778_18 e
example : tests check_0448ab8b6778_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第十三条（节选）　农牧业机械生产、维修、作业等应当执行国家标准、行业标准。
标准规范核对
-/
def check_f030eb92fbd2_13 : Rule := ⟨.technical, "农牧业机械生产、维修、作业等", "执行", "国家标准、行业标准", []⟩
theorem rule_f030eb92fbd2_13 (e : Evidence) :
    review check_f030eb92fbd2_13 e = .unmet ↔ gap check_f030eb92fbd2_13 e :=
  gap_iff check_f030eb92fbd2_13 e
example : tests check_f030eb92fbd2_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第十九条（节选）　开展农牧业机械作业有偿服务，应当符合国家及自治区有关规定和质量标准，
标准规范核对
-/
def check_f030eb92fbd2_19 : Rule := ⟨.technical, "开展农牧业机械作业有偿服务，", "符合", "国家及自治区有关规定和质量标准", []⟩
theorem rule_f030eb92fbd2_19 (e : Evidence) :
    review check_f030eb92fbd2_19 e = .unmet ↔ gap check_f030eb92fbd2_19 e :=
  gap_iff check_f030eb92fbd2_19 e
example : tests check_f030eb92fbd2_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第八条（节选）　农用薄膜生产者应当遵守国家和自治区有关农用薄膜的行业规范，
规定要求核对
-/
def check_9d63519564a1_8 : Rule := ⟨.provisions, "农用薄膜生产者", "遵守", "国家和自治区有关农用薄膜的行业规范", []⟩
theorem rule_9d63519564a1_8 (e : Evidence) :
    review check_9d63519564a1_8 e = .unmet ↔ gap check_9d63519564a1_8 e :=
  gap_iff check_9d63519564a1_8 e
example : tests check_9d63519564a1_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第六条（节选）　用人单位应当遵守劳动保障法律、法规和国家其他有关规定，
规定要求核对
-/
def check_84d842b52e57_6 : Rule := ⟨.provisions, "用人单位", "遵守", "劳动保障法律、法规和国家其他有关规定", []⟩
theorem rule_84d842b52e57_6 (e : Evidence) :
    review check_84d842b52e57_6 e = .unmet ↔ gap check_84d842b52e57_6 e :=
  gap_iff check_84d842b52e57_6 e
example : tests check_84d842b52e57_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第四条（节选）　保护区的管理应当坚持保护优先、科学规划、合理利用、永续发展的原则，
并列原则核对
-/
def check_67ce7b90eb86_4 : Rule := ⟨.principles, "保护区的管理", "坚持", "保护优先", ["科学规划", "合理利用", "永续发展"]⟩
theorem rule_67ce7b90eb86_4 (e : Evidence) :
    review check_67ce7b90eb86_4 e = .unmet ↔ gap check_67ce7b90eb86_4 e :=
  gap_iff check_67ce7b90eb86_4 e
example : tests check_67ce7b90eb86_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第十七条（节选）　船舶排放含油污水、生活污水，应当符合船舶污染物排放标准。
标准规范核对
-/
def check_67ce7b90eb86_17 : Rule := ⟨.technical, "船舶排放含油污水、生活污水，", "符合", "船舶污染物排放标准", []⟩
theorem rule_67ce7b90eb86_17 (e : Evidence) :
    review check_67ce7b90eb86_17 e = .unmet ↔ gap check_67ce7b90eb86_17 e :=
  gap_iff check_67ce7b90eb86_17 e
example : tests check_67ce7b90eb86_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第二十五条（节选）　在保护区依法从事有关建设、经营、利用等活动，应当符合保护区总体规划。
规划方案核对
-/
def check_67ce7b90eb86_25 : Rule := ⟨.planning, "在保护区依法从事有关建设、经营、利用等活动，", "符合", "保护区总体规划", []⟩
theorem rule_67ce7b90eb86_25 (e : Evidence) :
    review check_67ce7b90eb86_25 e = .unmet ↔ gap check_67ce7b90eb86_25 e :=
  gap_iff check_67ce7b90eb86_25 e
example : tests check_67ce7b90eb86_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第三条（节选）　房屋征收与补偿应当遵循决策民主、程序正当、补偿公平、结果公开的原则。
并列原则核对
-/
def check_ffa789dfe62e_3 : Rule := ⟨.principles, "房屋征收与补偿", "遵循", "决策民主", ["程序正当", "补偿公平", "结果公开"]⟩
theorem rule_ffa789dfe62e_3 (e : Evidence) :
    review check_ffa789dfe62e_3 e = .unmet ↔ gap check_ffa789dfe62e_3 e :=
  gap_iff check_ffa789dfe62e_3 e
example : tests check_ffa789dfe62e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第九条（节选）　确需征收房屋的各项建设活动，应当符合国民经济和社会发展规划、土地利用总体规划、城乡规划和专项规划。
规划方案核对
-/
def check_ffa789dfe62e_9 : Rule := ⟨.planning, "确需征收房屋的各项建设活动，", "符合", "国民经济和社会发展规划、土地利用总体规划、城乡规划和专项规划", []⟩
theorem rule_ffa789dfe62e_9 (e : Evidence) :
    review check_ffa789dfe62e_9 e = .unmet ↔ gap check_ffa789dfe62e_9 e :=
  gap_iff check_ffa789dfe62e_9 e
example : tests check_ffa789dfe62e_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第三条（节选）　地方金融监督管理工作应当遵循安全审慎、规范高效、创新发展的原则，
并列原则核对
-/
def check_a9879d8c88d0_3 : Rule := ⟨.principles, "地方金融监督管理工作", "遵循", "安全审慎", ["规范高效", "创新发展"]⟩
theorem rule_a9879d8c88d0_3 (e : Evidence) :
    review check_a9879d8c88d0_3 e = .unmet ↔ gap check_a9879d8c88d0_3 e :=
  gap_iff check_a9879d8c88d0_3 e
example : tests check_a9879d8c88d0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第十三条（节选）　生活垃圾处理设施选址应当坚持布局科学合理、严守生态保护红线、兼顾区域统筹的原则，
并列原则核对
-/
def check_e14b1fca1121_13 : Rule := ⟨.principles, "生活垃圾处理设施选址", "坚持", "布局科学合理", ["严守生态保护红线", "兼顾区域统筹"]⟩
theorem rule_e14b1fca1121_13 (e : Evidence) :
    review check_e14b1fca1121_13 e = .unmet ↔ gap check_e14b1fca1121_13 e :=
  gap_iff check_e14b1fca1121_13 e
example : tests check_e14b1fca1121_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第二十七条（节选）　收集、运输、处理城乡生活垃圾，应当遵守国家有关环境保护和环境卫生管理的规定，
规定要求核对
-/
def check_e14b1fca1121_27 : Rule := ⟨.provisions, "收集、运输、处理城乡生活垃圾，", "遵守", "国家有关环境保护和环境卫生管理的规定", []⟩
theorem rule_e14b1fca1121_27 (e : Evidence) :
    review check_e14b1fca1121_27 e = .unmet ↔ gap check_e14b1fca1121_27 e :=
  gap_iff check_e14b1fca1121_27 e
example : tests check_e14b1fca1121_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第十三条（节选）　城乡规划的编制和实施应当遵守国家、自治区有关技术标准、规范和规定。
规定要求核对
-/
def check_cb61adabdd67_13 : Rule := ⟨.provisions, "城乡规划的编制和实施", "遵守", "国家、自治区有关技术标准、规范和规定", []⟩
theorem rule_cb61adabdd67_13 (e : Evidence) :
    review check_cb61adabdd67_13 e = .unmet ↔ gap check_cb61adabdd67_13 e :=
  gap_iff check_cb61adabdd67_13 e
example : tests check_cb61adabdd67_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第三十条（节选）　各项建设用地和建设工程应当符合城乡规划，
规划方案核对
-/
def check_cb61adabdd67_30 : Rule := ⟨.planning, "各项建设用地和建设工程", "符合", "城乡规划", []⟩
theorem rule_cb61adabdd67_30 (e : Evidence) :
    review check_cb61adabdd67_30 e = .unmet ↔ gap check_cb61adabdd67_30 e :=
  gap_iff check_cb61adabdd67_30 e
example : tests check_cb61adabdd67_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第十条（节选）　确定房地产开发项目，应当符合国土空间规划、年度建设用地计划和房地产开发年度计划的要求；
规定要求核对
-/
def check_d7887108c40f_10 : Rule := ⟨.provisions, "确定房地产开发项目，", "符合", "国土空间规划、年度建设用地计划和房地产开发年度计划的要求", []⟩
theorem rule_d7887108c40f_10 (e : Evidence) :
    review check_d7887108c40f_10 e = .unmet ↔ gap check_d7887108c40f_10 e :=
  gap_iff check_d7887108c40f_10 e
example : tests check_d7887108c40f_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第二十八条（节选）　计算商品房面积，应当执行国家《房产测量规范》标准。
标准规范核对
-/
def check_d7887108c40f_28 : Rule := ⟨.technical, "计算商品房面积，", "执行", "国家《房产测量规范》标准", []⟩
theorem rule_d7887108c40f_28 (e : Evidence) :
    review check_d7887108c40f_28 e = .unmet ↔ gap check_d7887108c40f_28 e :=
  gap_iff check_d7887108c40f_28 e
example : tests check_d7887108c40f_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第四条（节选）　城镇供热管理应当遵循统一规划、保障安全、规范服务、节能环保的原则。
并列原则核对
-/
def check_bf8296c44935_4 : Rule := ⟨.principles, "城镇供热管理", "遵循", "统一规划", ["保障安全", "规范服务", "节能环保"]⟩
theorem rule_bf8296c44935_4 (e : Evidence) :
    review check_bf8296c44935_4 e = .unmet ↔ gap check_bf8296c44935_4 e :=
  gap_iff check_bf8296c44935_4 e
example : tests check_bf8296c44935_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第九条（节选）　新建、改建、扩建供热工程，应当符合供热专项规划，
规划方案核对
-/
def check_bf8296c44935_9 : Rule := ⟨.planning, "新建、改建、扩建供热工程，", "符合", "供热专项规划", []⟩
theorem rule_bf8296c44935_9 (e : Evidence) :
    review check_bf8296c44935_9 e = .unmet ↔ gap check_bf8296c44935_9 e :=
  gap_iff check_bf8296c44935_9 e
example : tests check_bf8296c44935_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第十四条（节选）　新建建筑应当符合国家建筑节能标准。
标准规范核对
-/
def check_bf8296c44935_14 : Rule := ⟨.technical, "新建建筑", "符合", "国家建筑节能标准", []⟩
theorem rule_bf8296c44935_14 (e : Evidence) :
    review check_bf8296c44935_14 e = .unmet ↔ gap check_bf8296c44935_14 e :=
  gap_iff check_bf8296c44935_14 e
example : tests check_bf8296c44935_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第十九条（节选）　城镇绿化工程施工应当符合绿化工程建设管理有关规定。
规定要求核对
-/
def check_06852a159302_19 : Rule := ⟨.provisions, "城镇绿化工程施工", "符合", "绿化工程建设管理有关规定", []⟩
theorem rule_06852a159302_19 (e : Evidence) :
    review check_06852a159302_19 e = .unmet ↔ gap check_06852a159302_19 e :=
  gap_iff check_06852a159302_19 e
example : tests check_06852a159302_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第四十一条（节选）　因公共利益确需开发利用的，应当符合国家有关建设规范，
标准规范核对
-/
def check_06852a159302_41 : Rule := ⟨.technical, "因公共利益确需开发利用的，", "符合", "国家有关建设规范", []⟩
theorem rule_06852a159302_41 (e : Evidence) :
    review check_06852a159302_41 e = .unmet ↔ gap check_06852a159302_41 e :=
  gap_iff check_06852a159302_41 e
example : tests check_06852a159302_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第五条（节选）　宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民应当遵守宪法、法律、法规和规章，
规定要求核对
-/
def check_2e018201071f_5 : Rule := ⟨.provisions, "宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民", "遵守", "宪法、法律、法规和规章", []⟩
theorem rule_2e018201071f_5 (e : Evidence) :
    review check_2e018201071f_5 e = .unmet ↔ gap check_2e018201071f_5 e :=
  gap_iff check_2e018201071f_5 e
example : tests check_2e018201071f_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第十二条（节选）　宗教院校、宗教活动场所和宗教教职人员应当遵守宗教团体制定的规章制度。
规定要求核对
-/
def check_2e018201071f_12 : Rule := ⟨.provisions, "宗教院校、宗教活动场所和宗教教职人员", "遵守", "宗教团体制定的规章制度", []⟩
theorem rule_2e018201071f_12 (e : Evidence) :
    review check_2e018201071f_12 e = .unmet ↔ gap check_2e018201071f_12 e :=
  gap_iff check_2e018201071f_12 e
example : tests check_2e018201071f_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第四十一条（节选）　开展宗教活动应当符合法律、法规的规定，
规定要求核对
-/
def check_2e018201071f_41 : Rule := ⟨.provisions, "开展宗教活动", "符合", "法律、法规的规定", []⟩
theorem rule_2e018201071f_41 (e : Evidence) :
    review check_2e018201071f_41 e = .unmet ↔ gap check_2e018201071f_41 e :=
  gap_iff check_2e018201071f_41 e
example : tests check_2e018201071f_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第四十六条（节选）　互联网宗教信息服务的内容应当符合有关法律、法规、规章和宗教事务管理的相关规定。
规定要求核对
-/
def check_2e018201071f_46 : Rule := ⟨.provisions, "互联网宗教信息服务的内容", "符合", "有关法律、法规、规章和宗教事务管理的相关规定", []⟩
theorem rule_2e018201071f_46 (e : Evidence) :
    review check_2e018201071f_46 e = .unmet ↔ gap check_2e018201071f_46 e :=
  gap_iff check_2e018201071f_46 e
example : tests check_2e018201071f_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第十条（节选）　国家通用语言文字的使用，应当符合国家通用语言文字的规范和标准。
标准规范核对
-/
def check_8b478eeaee30_10 : Rule := ⟨.technical, "国家通用语言文字的使用，", "符合", "国家通用语言文字的规范和标准", []⟩
theorem rule_8b478eeaee30_10 (e : Evidence) :
    review check_8b478eeaee30_10 e = .unmet ↔ gap check_8b478eeaee30_10 e :=
  gap_iff check_8b478eeaee30_10 e
example : tests check_8b478eeaee30_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第八条（节选）　下级国土空间总体规划应当符合上级国土空间总体规划。
规划方案核对
-/
def check_6e04ed47fe64_8 : Rule := ⟨.planning, "下级国土空间总体规划", "符合", "上级国土空间总体规划", []⟩
theorem rule_6e04ed47fe64_8 (e : Evidence) :
    review check_6e04ed47fe64_8 e = .unmet ↔ gap check_6e04ed47fe64_8 e :=
  gap_iff check_6e04ed47fe64_8 e
example : tests check_6e04ed47fe64_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第四十五条（节选）　新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路等，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_19b0aed66228_45 : Rule := ⟨.technical, "新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路等，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_19b0aed66228_45 (e : Evidence) :
    review check_19b0aed66228_45 e = .unmet ↔ gap check_19b0aed66228_45 e :=
  gap_iff check_19b0aed66228_45 e
example : tests check_19b0aed66228_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第二十八条（节选）　自治区行业用水定额应当符合国家有关技术标准和技术通则要求，
规定要求核对
-/
def check_f3810f119ebd_28 : Rule := ⟨.provisions, "自治区行业用水定额", "符合", "国家有关技术标准和技术通则要求", []⟩
theorem rule_f3810f119ebd_28 (e : Evidence) :
    review check_f3810f119ebd_28 e = .unmet ↔ gap check_f3810f119ebd_28 e :=
  gap_iff check_f3810f119ebd_28 e
example : tests check_f3810f119ebd_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第三十六条（节选）　建筑工程的建设、设计、施工和监理单位，应当遵守建筑节能标准。
标准规范核对
-/
def check_bba3928a378a_36 : Rule := ⟨.technical, "建筑工程的建设、设计、施工和监理单位，", "遵守", "建筑节能标准", []⟩
theorem rule_bba3928a378a_36 (e : Evidence) :
    review check_bba3928a378a_36 e = .unmet ↔ gap check_bba3928a378a_36 e :=
  gap_iff check_bba3928a378a_36 e
example : tests check_bba3928a378a_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第三十七条（节选）　有关部门在编制城市详细规划和镇详细规划时，建筑物的布局、形状、朝向、通风和绿化等，应当符合建筑节能的标准。
标准规范核对
-/
def check_bba3928a378a_37 : Rule := ⟨.technical, "有关部门在编制城市详细规划和镇详细规划时，建筑物的布局、形状、朝向、通风和绿化等，", "符合", "建筑节能的标准", []⟩
theorem rule_bba3928a378a_37 (e : Evidence) :
    review check_bba3928a378a_37 e = .unmet ↔ gap check_bba3928a378a_37 e :=
  gap_iff check_bba3928a378a_37 e
example : tests check_bba3928a378a_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第六条（节选）　药品的生产企业、经营企业和医疗机构应当遵守国家药品价格管理的有关规定，
规定要求核对
-/
def check_a3bd5ca8520a_6 : Rule := ⟨.provisions, "药品的生产企业、经营企业和医疗机构", "遵守", "国家药品价格管理的有关规定", []⟩
theorem rule_a3bd5ca8520a_6 (e : Evidence) :
    review check_a3bd5ca8520a_6 e = .unmet ↔ gap check_a3bd5ca8520a_6 e :=
  gap_iff check_a3bd5ca8520a_6 e
example : tests check_a3bd5ca8520a_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第八条（节选）　调解应当遵循合法、自愿的原则，
并列原则核对
-/
def check_87f5d04844de_8 : Rule := ⟨.principles, "调解", "遵循", "合法", ["自愿"]⟩
theorem rule_87f5d04844de_8 (e : Evidence) :
    review check_87f5d04844de_8 e = .unmet ↔ gap check_87f5d04844de_8 e :=
  gap_iff check_87f5d04844de_8 e
example : tests check_87f5d04844de_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第十七条（节选）　从自治区口岸临时入境的外国籍机动车和驾驶人，应当遵守我国的道路交通安全法律、法规及规章，
规定要求核对
-/
def check_01492ff1935c_17 : Rule := ⟨.provisions, "从自治区口岸临时入境的外国籍机动车和驾驶人，", "遵守", "我国的道路交通安全法律、法规及规章", []⟩
theorem rule_01492ff1935c_17 (e : Evidence) :
    review check_01492ff1935c_17 e = .unmet ↔ gap check_01492ff1935c_17 e :=
  gap_iff check_01492ff1935c_17 e
example : tests check_01492ff1935c_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第二十条（节选）　交通技术监控设备的设置应当遵循科学、规范、合理的原则，
并列原则核对
-/
def check_01492ff1935c_20 : Rule := ⟨.principles, "交通技术监控设备的设置", "遵循", "科学", ["规范", "合理"]⟩
theorem rule_01492ff1935c_20 (e : Evidence) :
    review check_01492ff1935c_20 e = .unmet ↔ gap check_01492ff1935c_20 e :=
  gap_iff check_01492ff1935c_20 e
example : tests check_01492ff1935c_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第十条（节选）　建设国家重要能源和战略资源基地，应当符合国土空间规划和用途管制要求，
规定要求核对
-/
def check_ef5c8663406c_10 : Rule := ⟨.provisions, "建设国家重要能源和战略资源基地，", "符合", "国土空间规划和用途管制要求", []⟩
theorem rule_ef5c8663406c_10 (e : Evidence) :
    review check_ef5c8663406c_10 e = .unmet ↔ gap check_ef5c8663406c_10 e :=
  gap_iff check_ef5c8663406c_10 e
example : tests check_ef5c8663406c_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第十条（节选）　自然人、法人和非法人组织应当遵守生态环境保护法律法规，
规定要求核对
-/
def check_32c322bcd58d_10 : Rule := ⟨.provisions, "自然人、法人和非法人组织", "遵守", "生态环境保护法律法规", []⟩
theorem rule_32c322bcd58d_10 (e : Evidence) :
    review check_32c322bcd58d_10 e = .unmet ↔ gap check_32c322bcd58d_10 e :=
  gap_iff check_32c322bcd58d_10 e
example : tests check_32c322bcd58d_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第九十一条（节选）　受教育者应当遵守国家法律、法规和学校的管理制度，
规定要求核对
-/
def check_b3f9693070ff_91 : Rule := ⟨.provisions, "受教育者", "遵守", "国家法律、法规和学校的管理制度", []⟩
theorem rule_b3f9693070ff_91 (e : Evidence) :
    review check_b3f9693070ff_91 e = .unmet ↔ gap check_b3f9693070ff_91 e :=
  gap_iff check_b3f9693070ff_91 e
example : tests check_b3f9693070ff_91 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第十一条（节选）　自治区人民政府应当遵循安全可靠、自主可控、技术先进、适度超前、共建共享、覆盖城乡、服务便捷的原则，
并列原则核对
-/
def check_dcd531c30732_11 : Rule := ⟨.principles, "自治区人民政府", "遵循", "安全可靠", ["自主可控", "技术先进", "适度超前", "共建共享", "覆盖城乡", "服务便捷"]⟩
theorem rule_dcd531c30732_11 (e : Evidence) :
    review check_dcd531c30732_11 e = .unmet ↔ gap check_dcd531c30732_11 e :=
  gap_iff check_dcd531c30732_11 e
example : tests check_dcd531c30732_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第三条（节选）　发展旅游业应当坚持保护优先、科学规划、合理利用的原则，
并列原则核对
-/
def check_0a3696357db0_3 : Rule := ⟨.principles, "发展旅游业", "坚持", "保护优先", ["科学规划", "合理利用"]⟩
theorem rule_0a3696357db0_3 (e : Evidence) :
    review check_0a3696357db0_3 e = .unmet ↔ gap check_0a3696357db0_3 e :=
  gap_iff check_0a3696357db0_3 e
example : tests check_0a3696357db0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第二十一条（节选）　研制、生产、进口、销售和维修的无线电发射设备，其频率、频段、功率等技术指标应当符合国家无线电管理的有关规定。
规定要求核对
-/
def check_d214ececace4_21 : Rule := ⟨.provisions, "研制、生产、进口、销售和维修的无线电发射设备，其频率、频段、功率等技术指标", "符合", "国家无线电管理的有关规定", []⟩
theorem rule_d214ececace4_21 (e : Evidence) :
    review check_d214ececace4_21 e = .unmet ↔ gap check_d214ececace4_21 e :=
  gap_iff check_d214ececace4_21 e
example : tests check_d214ececace4_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第九条（节选）　新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路等，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_98fb0441b9e6_9 : Rule := ⟨.technical, "新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路等，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_98fb0441b9e6_9 (e : Evidence) :
    review check_98fb0441b9e6_9 e = .unmet ↔ gap check_98fb0441b9e6_9 e :=
  gap_iff check_98fb0441b9e6_9 e
example : tests check_98fb0441b9e6_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第三十二条（节选）　残疾人携带服务犬出入公共场所、使用交通运输设施和公共交通运输工具的，应当遵守国家有关规定，
规定要求核对
-/
def check_98fb0441b9e6_32 : Rule := ⟨.provisions, "残疾人携带服务犬出入公共场所、使用交通运输设施和公共交通运输工具的，", "遵守", "国家有关规定", []⟩
theorem rule_98fb0441b9e6_32 (e : Evidence) :
    review check_98fb0441b9e6_32 e = .unmet ↔ gap check_98fb0441b9e6_32 e :=
  gap_iff check_98fb0441b9e6_32 e
example : tests check_98fb0441b9e6_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第三条（节选）　民用建筑节能和绿色建筑发展应当坚持节约资源、减少排放、生态环保、技术先进、安全可靠、经济合理和因地制宜的原则。
并列原则核对
-/
def check_10b765ff0dd5_3 : Rule := ⟨.principles, "民用建筑节能和绿色建筑发展", "坚持", "节约资源", ["减少排放", "生态环保", "技术先进", "安全可靠", "经济合理和因地制宜"]⟩
theorem rule_10b765ff0dd5_3 (e : Evidence) :
    review check_10b765ff0dd5_3 e = .unmet ↔ gap check_10b765ff0dd5_3 e :=
  gap_iff check_10b765ff0dd5_3 e
example : tests check_10b765ff0dd5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第二十九条（节选）　重要气象设施建设项目应当符合重要气象设施建设规划要求，
规划方案核对
-/
def check_eb56db333575_29 : Rule := ⟨.planning, "重要气象设施建设项目", "符合", "重要气象设施建设规划要求", []⟩
theorem rule_eb56db333575_29 (e : Evidence) :
    review check_eb56db333575_29 e = .unmet ↔ gap check_eb56db333575_29 e :=
  gap_iff check_eb56db333575_29 e
example : tests check_eb56db333575_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第三条（节选）　河湖保护和管理应当遵循生态优先、统筹规划、系统治理、合理利用的原则。
并列原则核对
-/
def check_9e9a8bd937d9_3 : Rule := ⟨.principles, "河湖保护和管理", "遵循", "生态优先", ["统筹规划", "系统治理", "合理利用"]⟩
theorem rule_9e9a8bd937d9_3 (e : Evidence) :
    review check_9e9a8bd937d9_3 e = .unmet ↔ gap check_9e9a8bd937d9_3 e :=
  gap_iff check_9e9a8bd937d9_3 e
example : tests check_9e9a8bd937d9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第十五条（节选）　河湖管理范围内的滩地利用，应当符合行洪、输水以及岸线分区保护和管理要求。
规定要求核对
-/
def check_9e9a8bd937d9_15 : Rule := ⟨.provisions, "河湖管理范围内的滩地利用，", "符合", "行洪、输水以及岸线分区保护和管理要求", []⟩
theorem rule_9e9a8bd937d9_15 (e : Evidence) :
    review check_9e9a8bd937d9_15 e = .unmet ↔ gap check_9e9a8bd937d9_15 e :=
  gap_iff check_9e9a8bd937d9_15 e
example : tests check_9e9a8bd937d9_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第三十九条（节选）　编制地图应当遵守国家有关地图内容表示规定，
规定要求核对
-/
def check_4b2772e0d3f8_39 : Rule := ⟨.provisions, "编制地图", "遵守", "国家有关地图内容表示规定", []⟩
theorem rule_4b2772e0d3f8_39 (e : Evidence) :
    review check_4b2772e0d3f8_39 e = .unmet ↔ gap check_4b2772e0d3f8_39 e :=
  gap_iff check_4b2772e0d3f8_39 e
example : tests check_4b2772e0d3f8_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第十五条（节选）　建设工程的消防设计、施工应当符合国家工程建设消防技术标准。
标准规范核对
-/
def check_f1006d1b24f5_15 : Rule := ⟨.technical, "建设工程的消防设计、施工", "符合", "国家工程建设消防技术标准", []⟩
theorem rule_f1006d1b24f5_15 (e : Evidence) :
    review check_f1006d1b24f5_15 e = .unmet ↔ gap check_f1006d1b24f5_15 e :=
  gap_iff check_f1006d1b24f5_15 e
example : tests check_f1006d1b24f5_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第四十三条（节选）　用火、用电和设置工棚、宿舍等临时建筑应当符合消防安全要求。
规定要求核对
-/
def check_f1006d1b24f5_43 : Rule := ⟨.provisions, "用火、用电和设置工棚、宿舍等临时建筑", "符合", "消防安全要求", []⟩
theorem rule_f1006d1b24f5_43 (e : Evidence) :
    review check_f1006d1b24f5_43 e = .unmet ↔ gap check_f1006d1b24f5_43 e :=
  gap_iff check_f1006d1b24f5_43 e
example : tests check_f1006d1b24f5_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第二十八条（节选）　在湿地范围内依法开展生态旅游的，建设旅游设施、确定旅游线路应当符合湿地保护规划要求，
规划方案核对
-/
def check_a1bf5b9fc344_28 : Rule := ⟨.planning, "在湿地范围内依法开展生态旅游的，建设旅游设施、确定旅游线路", "符合", "湿地保护规划要求", []⟩
theorem rule_a1bf5b9fc344_28 (e : Evidence) :
    review check_a1bf5b9fc344_28 e = .unmet ↔ gap check_a1bf5b9fc344_28 e :=
  gap_iff check_a1bf5b9fc344_28 e
example : tests check_a1bf5b9fc344_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第十六条（节选）　燃气工程的设计应当执行有关法律、法规和国家、自治区有关标准，
标准规范核对
-/
def check_ef5ac17367ca_16 : Rule := ⟨.technical, "燃气工程的设计", "执行", "有关法律、法规和国家、自治区有关标准", []⟩
theorem rule_ef5ac17367ca_16 (e : Evidence) :
    review check_ef5ac17367ca_16 e = .unmet ↔ gap check_ef5ac17367ca_16 e :=
  gap_iff check_ef5ac17367ca_16 e
example : tests check_ef5ac17367ca_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第二十四条（节选）　燃气经营者选用的燃气贮罐、气瓶和调压器等燃气设备应当符合国家规定的标准，
标准规范核对
-/
def check_ef5ac17367ca_24 : Rule := ⟨.technical, "燃气经营者选用的燃气贮罐、气瓶和调压器等燃气设备", "符合", "国家规定的标准", []⟩
theorem rule_ef5ac17367ca_24 (e : Evidence) :
    review check_ef5ac17367ca_24 e = .unmet ↔ gap check_ef5ac17367ca_24 e :=
  gap_iff check_ef5ac17367ca_24 e
example : tests check_ef5ac17367ca_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第三十五条（节选）　燃气燃烧器具的安装、维修和所使用的材料、配件应当符合国家有关标准，
标准规范核对
-/
def check_ef5ac17367ca_35 : Rule := ⟨.technical, "燃气燃烧器具的安装、维修和所使用的材料、配件", "符合", "国家有关标准", []⟩
theorem rule_ef5ac17367ca_35 (e : Evidence) :
    review check_ef5ac17367ca_35 e = .unmet ↔ gap check_ef5ac17367ca_35 e :=
  gap_iff check_ef5ac17367ca_35 e
example : tests check_ef5ac17367ca_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第三十二条（节选）　生态环境监测机构以及从事在线监测设备维护、运营等生态环境服务活动的机构及其从业人员接受委托提供生态环境相关服务，应当遵守相关法律、法规、标准和技术规范的要求，
规定要求核对
-/
def check_9dc84a2dd00b_32 : Rule := ⟨.provisions, "生态环境监测机构以及从事在线监测设备维护、运营等生态环境服务活动的机构及其从业人员接受委托提供生态环境相关服务，", "遵守", "相关法律、法规、标准和技术规范的要求", []⟩
theorem rule_9dc84a2dd00b_32 (e : Evidence) :
    review check_9dc84a2dd00b_32 e = .unmet ↔ gap check_9dc84a2dd00b_32 e :=
  gap_iff check_9dc84a2dd00b_32 e
example : tests check_9dc84a2dd00b_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第三条（节选）　电信设施建设和保护应当遵循统筹规划、合理布局、共建共享和资源合理利用的原则。
并列原则核对
-/
def check_4ec95f7c3ceb_3 : Rule := ⟨.principles, "电信设施建设和保护", "遵循", "统筹规划", ["合理布局", "共建共享和资源合理利用"]⟩
theorem rule_4ec95f7c3ceb_3 (e : Evidence) :
    review check_4ec95f7c3ceb_3 e = .unmet ↔ gap check_4ec95f7c3ceb_3 e :=
  gap_iff check_4ec95f7c3ceb_3 e
example : tests check_4ec95f7c3ceb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第二十三条（节选）　新建、改建、扩建电力设施应当符合国土空间规划要求。
规划方案核对
-/
def check_cf1ce8b61574_23 : Rule := ⟨.planning, "新建、改建、扩建电力设施", "符合", "国土空间规划要求", []⟩
theorem rule_cf1ce8b61574_23 (e : Evidence) :
    review check_cf1ce8b61574_23 e = .unmet ↔ gap check_cf1ce8b61574_23 e :=
  gap_iff check_cf1ce8b61574_23 e
example : tests check_cf1ce8b61574_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第十条（节选）　生产、销售电动自行车充电器、电池、电动机等零部件和安全头盔，应当符合相关国家标准和行业标准。
标准规范核对
-/
def check_9139632c2e46_10 : Rule := ⟨.technical, "生产、销售电动自行车充电器、电池、电动机等零部件和安全头盔，", "符合", "相关国家标准和行业标准", []⟩
theorem rule_9139632c2e46_10 (e : Evidence) :
    review check_9139632c2e46_10 e = .unmet ↔ gap check_9139632c2e46_10 e :=
  gap_iff check_9139632c2e46_10 e
example : tests check_9139632c2e46_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第十九条（节选）　肉品品质检验应当遵守畜禽屠宰肉品品质检验规程，
标准规范核对
-/
def check_d307f81e550e_19 : Rule := ⟨.technical, "肉品品质检验", "遵守", "畜禽屠宰肉品品质检验规程", []⟩
theorem rule_d307f81e550e_19 (e : Evidence) :
    review check_d307f81e550e_19 e = .unmet ↔ gap check_d307f81e550e_19 e :=
  gap_iff check_d307f81e550e_19 e
example : tests check_d307f81e550e_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第三十五条（节选）　勘查、开采矿产资源，应当遵守有关生态环境保护、安全生产、职业病防治等法律、法规的规定，
规定要求核对
-/
def check_4b2c6d067d90_35 : Rule := ⟨.provisions, "勘查、开采矿产资源，", "遵守", "有关生态环境保护、安全生产、职业病防治等法律、法规的规定", []⟩
theorem rule_4b2c6d067d90_35 (e : Evidence) :
    review check_4b2c6d067d90_35 e = .unmet ↔ gap check_4b2c6d067d90_35 e :=
  gap_iff check_4b2c6d067d90_35 e
example : tests check_4b2c6d067d90_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第六十九条（节选）　科学技术人员应当遵守科技伦理制度规范，
规定要求核对
-/
def check_455e1f8db19a_69 : Rule := ⟨.provisions, "科学技术人员", "遵守", "科技伦理制度规范", []⟩
theorem rule_455e1f8db19a_69 (e : Evidence) :
    review check_455e1f8db19a_69 e = .unmet ↔ gap check_455e1f8db19a_69 e :=
  gap_iff check_455e1f8db19a_69 e
example : tests check_455e1f8db19a_69 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第五十七条（节选）　合力强边固防应当坚持政治安边、富民兴边、科技控边、依法治边的原则，
并列原则核对
-/
def check_18b607b76238_57 : Rule := ⟨.principles, "合力强边固防", "坚持", "政治安边", ["富民兴边", "科技控边", "依法治边"]⟩
theorem rule_18b607b76238_57 (e : Evidence) :
    review check_18b607b76238_57 e = .unmet ↔ gap check_18b607b76238_57 e :=
  gap_iff check_18b607b76238_57 e
example : tests check_18b607b76238_57 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第十六条（节选）　旗县级以上人民政府各主管部门，应当执行自治区人民政府统计机关制定的统计报表管理规定。
规定要求核对
-/
def check_1ff5b670963e_16 : Rule := ⟨.provisions, "旗县级以上人民政府各主管部门，", "执行", "自治区人民政府统计机关制定的统计报表管理规定", []⟩
theorem rule_1ff5b670963e_16 (e : Evidence) :
    review check_1ff5b670963e_16 e = .unmet ↔ gap check_1ff5b670963e_16 e :=
  gap_iff check_1ff5b670963e_16 e
example : tests check_1ff5b670963e_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第四十条（节选）　在草原上开展经营性旅游活动，应当符合有关草原保护、建设、利用规划，
规划方案核对
-/
def check_0a9b6a3c3d84_40 : Rule := ⟨.planning, "在草原上开展经营性旅游活动，", "符合", "有关草原保护、建设、利用规划", []⟩
theorem rule_0a9b6a3c3d84_40 (e : Evidence) :
    review check_0a9b6a3c3d84_40 e = .unmet ↔ gap check_0a9b6a3c3d84_40 e :=
  gap_iff check_0a9b6a3c3d84_40 e
example : tests check_0a9b6a3c3d84_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第十八条（节选）　道路运输站(场)建设应当符合交通运输规划和城乡总体规划，
规划方案核对
-/
def check_71cb0ec0684f_18 : Rule := ⟨.planning, "道路运输站(场)建设", "符合", "交通运输规划和城乡总体规划", []⟩
theorem rule_71cb0ec0684f_18 (e : Evidence) :
    review check_71cb0ec0684f_18 e = .unmet ↔ gap check_71cb0ec0684f_18 e :=
  gap_iff check_71cb0ec0684f_18 e
example : tests check_71cb0ec0684f_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第三十四条（节选）　快递企业向用户提供快递服务，应当符合快递服务标准。
标准规范核对
-/
def check_af706742a885_34 : Rule := ⟨.technical, "快递企业向用户提供快递服务，", "符合", "快递服务标准", []⟩
theorem rule_af706742a885_34 (e : Evidence) :
    review check_af706742a885_34 e = .unmet ↔ gap check_af706742a885_34 e :=
  gap_iff check_af706742a885_34 e
example : tests check_af706742a885_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第四条（节选）　重要经济目标防护管理工作应当坚持统筹规划、合理布局、突出重点、平战结合、综合防护的原则，
并列原则核对
-/
def check_460ee8a1af61_4 : Rule := ⟨.principles, "重要经济目标防护管理工作", "坚持", "统筹规划", ["合理布局", "突出重点", "平战结合", "综合防护"]⟩
theorem rule_460ee8a1af61_4 (e : Evidence) :
    review check_460ee8a1af61_4 e = .unmet ↔ gap check_460ee8a1af61_4 e :=
  gap_iff check_460ee8a1af61_4 e
example : tests check_460ee8a1af61_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第十条（节选）　从事防沙治沙活动，以及在沙化土地范围内从事开发利用活动，应当遵循防沙治沙规划。
规划方案核对
-/
def check_25760ed43daa_10 : Rule := ⟨.planning, "从事防沙治沙活动，以及在沙化土地范围内从事开发利用活动，", "遵循", "防沙治沙规划", []⟩
theorem rule_25760ed43daa_10 (e : Evidence) :
    review check_25760ed43daa_10 e = .unmet ↔ gap check_25760ed43daa_10 e :=
  gap_iff check_25760ed43daa_10 e
example : tests check_25760ed43daa_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第三十八条（节选）　治理方案应当符合法律、法规的规定。
规定要求核对
-/
def check_25760ed43daa_38 : Rule := ⟨.provisions, "治理方案", "符合", "法律、法规的规定", []⟩
theorem rule_25760ed43daa_38 (e : Evidence) :
    review check_25760ed43daa_38 e = .unmet ↔ gap check_25760ed43daa_38 e :=
  gap_iff check_25760ed43daa_38 e
example : tests check_25760ed43daa_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第十条（节选）　从事防震减灾活动，应当遵守国家和自治区有关防震减灾标准。
标准规范核对
-/
def check_92768b507d8b_10 : Rule := ⟨.technical, "从事防震减灾活动，", "遵守", "国家和自治区有关防震减灾标准", []⟩
theorem rule_92768b507d8b_10 (e : Evidence) :
    review check_92768b507d8b_10 e = .unmet ↔ gap check_92768b507d8b_10 e :=
  gap_iff check_92768b507d8b_10 e
example : tests check_92768b507d8b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第三十一条（节选）　在文物保护单位的保护范围和建设控制地带内，进行旅游服务设施建设和工程建设的，应当遵守国家有关法律、法规和相关技术规范，
标准规范核对
-/
def check_2076cf565ee9_31 : Rule := ⟨.technical, "在文物保护单位的保护范围和建设控制地带内，进行旅游服务设施建设和工程建设的，", "遵守", "国家有关法律、法规和相关技术规范", []⟩
theorem rule_2076cf565ee9_31 (e : Evidence) :
    review check_2076cf565ee9_31 e = .unmet ↔ gap check_2076cf565ee9_31 e :=
  gap_iff check_2076cf565ee9_31 e
example : tests check_2076cf565ee9_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第三十四条（节选）　馆藏革命文物的修复、复制、拍摄、拓印，应当遵守国家有关法律、法规和相关技术规范，
标准规范核对
-/
def check_2076cf565ee9_34 : Rule := ⟨.technical, "馆藏革命文物的修复、复制、拍摄、拓印，", "遵守", "国家有关法律、法规和相关技术规范", []⟩
theorem rule_2076cf565ee9_34 (e : Evidence) :
    review check_2076cf565ee9_34 e = .unmet ↔ gap check_2076cf565ee9_34 e :=
  gap_iff check_2076cf565ee9_34 e
example : tests check_2076cf565ee9_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第十五条（节选）　胡杨林保护规划应当符合国民经济和社会发展规划、土地利用总体规划、城乡规划、环境保护规划，
规划方案核对
-/
def check_8a02c131fe2b_15 : Rule := ⟨.planning, "胡杨林保护规划", "符合", "国民经济和社会发展规划、土地利用总体规划、城乡规划、环境保护规划", []⟩
theorem rule_8a02c131fe2b_15 (e : Evidence) :
    review check_8a02c131fe2b_15 e = .unmet ↔ gap check_8a02c131fe2b_15 e :=
  gap_iff check_8a02c131fe2b_15 e
example : tests check_8a02c131fe2b_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第三十二条（节选）　在胡杨林内依法从事生产经营活动应当符合胡杨林保护规划。
规划方案核对
-/
def check_8a02c131fe2b_32 : Rule := ⟨.planning, "在胡杨林内依法从事生产经营活动", "符合", "胡杨林保护规划", []⟩
theorem rule_8a02c131fe2b_32 (e : Evidence) :
    review check_8a02c131fe2b_32 e = .unmet ↔ gap check_8a02c131fe2b_32 e :=
  gap_iff check_8a02c131fe2b_32 e
example : tests check_8a02c131fe2b_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
