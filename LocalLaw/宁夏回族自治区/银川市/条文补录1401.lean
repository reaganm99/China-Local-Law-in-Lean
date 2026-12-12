import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第十四条（节选）　学生应当遵守学校纪律和各项规章制度，
规定要求核对
-/
def check_77ce52110c66_14 : Rule := ⟨.provisions, "学生", "遵守", "学校纪律和各项规章制度", []⟩
theorem rule_77ce52110c66_14 (e : Evidence) :
    review check_77ce52110c66_14 e = .unmet ↔ gap check_77ce52110c66_14 e :=
  gap_iff check_77ce52110c66_14 e
example : tests check_77ce52110c66_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第四条（节选）　监控报警系统的建设和使用应当遵循统一规划、统一标准、统筹建设、资源共享、合法使用的原则。
并列原则核对
-/
def check_e87cadd6622b_4 : Rule := ⟨.principles, "监控报警系统的建设和使用", "遵循", "统一规划", ["统一标准", "统筹建设", "资源共享", "合法使用"]⟩
theorem rule_e87cadd6622b_4 (e : Evidence) :
    review check_e87cadd6622b_4 e = .unmet ↔ gap check_e87cadd6622b_4 e :=
  gap_iff check_e87cadd6622b_4 e
example : tests check_e87cadd6622b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第十三条（节选）　建设监控报警系统，应当符合国家标准和技术规范。
标准规范核对
-/
def check_e87cadd6622b_13 : Rule := ⟨.technical, "建设监控报警系统，", "符合", "国家标准和技术规范", []⟩
theorem rule_e87cadd6622b_13 (e : Evidence) :
    review check_e87cadd6622b_13 e = .unmet ↔ gap check_e87cadd6622b_13 e :=
  gap_iff check_e87cadd6622b_13 e
example : tests check_e87cadd6622b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第七条（节选）　公共消火栓及其给水管线的布局、定点、建设标准应当符合国家的工程建设消防技术规范和标准，
标准规范核对
-/
def check_4396f13557cf_7 : Rule := ⟨.technical, "公共消火栓及其给水管线的布局、定点、建设标准", "符合", "国家的工程建设消防技术规范和标准", []⟩
theorem rule_4396f13557cf_7 (e : Evidence) :
    review check_4396f13557cf_7 e = .unmet ↔ gap check_4396f13557cf_7 e :=
  gap_iff check_4396f13557cf_7 e
example : tests check_4396f13557cf_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第十三条（节选）　公园内的工程建设应当符合经批准的公园规划方案。
规划方案核对
-/
def check_136b1c01fea5_13 : Rule := ⟨.planning, "公园内的工程建设", "符合", "经批准的公园规划方案", []⟩
theorem rule_136b1c01fea5_13 (e : Evidence) :
    review check_136b1c01fea5_13 e = .unmet ↔ gap check_136b1c01fea5_13 e :=
  gap_iff check_136b1c01fea5_13 e
example : tests check_136b1c01fea5_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第二十九条（节选）　公园内组织娱乐、集会等活动，使用音响器材应当符合环保、治安等管理规定，
规定要求核对
-/
def check_136b1c01fea5_29 : Rule := ⟨.provisions, "公园内组织娱乐、集会等活动，使用音响器材", "符合", "环保、治安等管理规定", []⟩
theorem rule_136b1c01fea5_29 (e : Evidence) :
    review check_136b1c01fea5_29 e = .unmet ↔ gap check_136b1c01fea5_29 e :=
  gap_iff check_136b1c01fea5_29 e
example : tests check_136b1c01fea5_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、严格保护、合理利用、属地管理的原则，
并列原则核对
-/
def check_c0619fd4103b_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["严格保护", "合理利用", "属地管理"]⟩
theorem rule_c0619fd4103b_3 (e : Evidence) :
    review check_c0619fd4103b_3 e = .unmet ↔ gap check_c0619fd4103b_3 e :=
  gap_iff check_c0619fd4103b_3 e
example : tests check_c0619fd4103b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第二十七条（节选）　在历史文化街区的建设控制地带内新建建筑物、构筑物，以及在历史建筑的建设控制地带内新建、改建、扩建建筑物、构筑物的，应当符合保护规划确定的建设控制要求，
规定要求核对
-/
def check_c0619fd4103b_27 : Rule := ⟨.provisions, "在历史文化街区的建设控制地带内新建建筑物、构筑物，以及在历史建筑的建设控制地带内新建、改建、扩建建筑物、构筑物的，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_c0619fd4103b_27 (e : Evidence) :
    review check_c0619fd4103b_27 e = .unmet ↔ gap check_c0619fd4103b_27 e :=
  gap_iff check_c0619fd4103b_27 e
example : tests check_c0619fd4103b_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第三十一条（节选）　在城市区域使用无人驾驶航空器等进行商业宣传活动的，应当符合国家有关空域和飞行活动管理规定，
规定要求核对
-/
def check_7ce56fcc2d7c_31 : Rule := ⟨.provisions, "在城市区域使用无人驾驶航空器等进行商业宣传活动的，", "符合", "国家有关空域和飞行活动管理规定", []⟩
theorem rule_7ce56fcc2d7c_31 (e : Evidence) :
    review check_7ce56fcc2d7c_31 e = .unmet ↔ gap check_7ce56fcc2d7c_31 e :=
  gap_iff check_7ce56fcc2d7c_31 e
example : tests check_7ce56fcc2d7c_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第三十八条（节选）　在街道、广场、公园等公共场所组织娱乐、健身等活动，应当遵守公共场所管理者有关活动区域、时段、音量等规定，
规定要求核对
-/
def check_7ce56fcc2d7c_38 : Rule := ⟨.provisions, "在街道、广场、公园等公共场所组织娱乐、健身等活动，", "遵守", "公共场所管理者有关活动区域、时段、音量等规定", []⟩
theorem rule_7ce56fcc2d7c_38 (e : Evidence) :
    review check_7ce56fcc2d7c_38 e = .unmet ↔ gap check_7ce56fcc2d7c_38 e :=
  gap_iff check_7ce56fcc2d7c_38 e
example : tests check_7ce56fcc2d7c_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第三条（节选）　镇、村庄和村民住宅的规划建设管理，应当符合生产发展、生活宽裕、乡风文明、村容整洁、管理民主的社会主义新农村建设的要求，
规定要求核对
-/
def check_1b8f1ea5abd0_3 : Rule := ⟨.provisions, "镇、村庄和村民住宅的规划建设管理，", "符合", "生产发展、生活宽裕、乡风文明、村容整洁、管理民主的社会主义新农村建设的要求", []⟩
theorem rule_1b8f1ea5abd0_3 (e : Evidence) :
    review check_1b8f1ea5abd0_3 e = .unmet ↔ gap check_1b8f1ea5abd0_3 e :=
  gap_iff check_1b8f1ea5abd0_3 e
example : tests check_1b8f1ea5abd0_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第四条（节选）　各项建设活动应当遵循经依法批准的城乡规划。
规划方案核对
-/
def check_1b8f1ea5abd0_4 : Rule := ⟨.planning, "各项建设活动", "遵循", "经依法批准的城乡规划", []⟩
theorem rule_1b8f1ea5abd0_4 (e : Evidence) :
    review check_1b8f1ea5abd0_4 e = .unmet ↔ gap check_1b8f1ea5abd0_4 e :=
  gap_iff check_1b8f1ea5abd0_4 e
example : tests check_1b8f1ea5abd0_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第九条（节选）　单位和个人应当遵守城乡规划，
规划方案核对
-/
def check_1b8f1ea5abd0_9 : Rule := ⟨.planning, "单位和个人", "遵守", "城乡规划", []⟩
theorem rule_1b8f1ea5abd0_9 (e : Evidence) :
    review check_1b8f1ea5abd0_9 e = .unmet ↔ gap check_1b8f1ea5abd0_9 e :=
  gap_iff check_1b8f1ea5abd0_9 e
example : tests check_1b8f1ea5abd0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第十一条（节选）　城市供水工程所使用的材料、设备质量应当符合国家规定标准，
标准规范核对
-/
def check_148f56f02fb0_11 : Rule := ⟨.technical, "城市供水工程所使用的材料、设备质量", "符合", "国家规定标准", []⟩
theorem rule_148f56f02fb0_11 (e : Evidence) :
    review check_148f56f02fb0_11 e = .unmet ↔ gap check_148f56f02fb0_11 e :=
  gap_iff check_148f56f02fb0_11 e
example : tests check_148f56f02fb0_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第四十六条（节选）　再生水水质应当符合国家规定的标准。
标准规范核对
-/
def check_148f56f02fb0_46 : Rule := ⟨.technical, "再生水水质", "符合", "国家规定的标准", []⟩
theorem rule_148f56f02fb0_46 (e : Evidence) :
    review check_148f56f02fb0_46 e = .unmet ↔ gap check_148f56f02fb0_46 e :=
  gap_iff check_148f56f02fb0_46 e
example : tests check_148f56f02fb0_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第四条（节选）　城市供热应当坚持统一规划、合理布局的原则，
并列原则核对
-/
def check_7643bc850a98_4 : Rule := ⟨.principles, "城市供热", "坚持", "统一规划", ["合理布局"]⟩
theorem rule_7643bc850a98_4 (e : Evidence) :
    review check_7643bc850a98_4 e = .unmet ↔ gap check_7643bc850a98_4 e :=
  gap_iff check_7643bc850a98_4 e
example : tests check_7643bc850a98_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第七条（节选）　选用的设备、材料、计量器具等应当符合设计要求和国家规定的产品质量标准；
标准规范核对
-/
def check_7643bc850a98_7 : Rule := ⟨.technical, "选用的设备、材料、计量器具等", "符合", "设计要求和国家规定的产品质量标准", []⟩
theorem rule_7643bc850a98_7 (e : Evidence) :
    review check_7643bc850a98_7 e = .unmet ↔ gap check_7643bc850a98_7 e :=
  gap_iff check_7643bc850a98_7 e
example : tests check_7643bc850a98_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第七条（节选）　城市建筑物、构筑物和其他设施，应当符合国家规定的城市容貌标准。
标准规范核对
-/
def check_0375b653bad7_7 : Rule := ⟨.technical, "城市建筑物、构筑物和其他设施，", "符合", "国家规定的城市容貌标准", []⟩
theorem rule_0375b653bad7_7 (e : Evidence) :
    review check_0375b653bad7_7 e = .unmet ↔ gap check_0375b653bad7_7 e :=
  gap_iff check_0375b653bad7_7 e
example : tests check_0375b653bad7_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第十二条（节选）　确定房地产开发项目，应当符合国土空间总体规划、年度建设用地计划和城市规划、房地产开发年度计划的要求；
规定要求核对
-/
def check_1b968d79ad37_12 : Rule := ⟨.provisions, "确定房地产开发项目，", "符合", "国土空间总体规划、年度建设用地计划和城市规划、房地产开发年度计划的要求", []⟩
theorem rule_1b968d79ad37_12 (e : Evidence) :
    review check_1b968d79ad37_12 e = .unmet ↔ gap check_1b968d79ad37_12 e :=
  gap_iff check_1b968d79ad37_12 e
example : tests check_1b968d79ad37_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第五条（节选）　建筑垃圾处置应当遵循减量化、资源化、无害化和谁产生、谁承担处置责任的原则，
并列原则核对
-/
def check_254ddd4837d0_5 : Rule := ⟨.principles, "建筑垃圾处置", "遵循", "减量化", ["资源化", "无害化和谁产生", "谁承担处置责任"]⟩
theorem rule_254ddd4837d0_5 (e : Evidence) :
    review check_254ddd4837d0_5 e = .unmet ↔ gap check_254ddd4837d0_5 e :=
  gap_iff check_254ddd4837d0_5 e
example : tests check_254ddd4837d0_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第七条（节选）　户外广告设置规划应当符合城乡总体规划、土地利用规划以及城市容貌标准的要求，
规定要求核对
-/
def check_eb1a1ed4a351_7 : Rule := ⟨.provisions, "户外广告设置规划", "符合", "城乡总体规划、土地利用规划以及城市容貌标准的要求", []⟩
theorem rule_eb1a1ed4a351_7 (e : Evidence) :
    review check_eb1a1ed4a351_7 e = .unmet ↔ gap check_eb1a1ed4a351_7 e :=
  gap_iff check_eb1a1ed4a351_7 e
example : tests check_eb1a1ed4a351_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第十四条（节选）　市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门批准设置户外广告设施，应当符合户外广告设置规划和户外广告设置技术规范要求。
规定要求核对
-/
def check_eb1a1ed4a351_14 : Rule := ⟨.provisions, "市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门批准设置户外广告设施，", "符合", "户外广告设置规划和户外广告设置技术规范要求", []⟩
theorem rule_eb1a1ed4a351_14 (e : Evidence) :
    review check_eb1a1ed4a351_14 e = .unmet ↔ gap check_eb1a1ed4a351_14 e :=
  gap_iff check_eb1a1ed4a351_14 e
example : tests check_eb1a1ed4a351_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第四条（节选）　发展旅游业应当符合银川市旅游总体规划，
规划方案核对
-/
def check_1f28022bcdd8_4 : Rule := ⟨.planning, "发展旅游业", "符合", "银川市旅游总体规划", []⟩
theorem rule_1f28022bcdd8_4 (e : Evidence) :
    review check_1f28022bcdd8_4 e = .unmet ↔ gap check_1f28022bcdd8_4 e :=
  gap_iff check_1f28022bcdd8_4 e
example : tests check_1f28022bcdd8_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第七条（节选）　新建、改建、扩建旅游项目和旅游设施，应当符合旅游发展规划和环境保护、自然资源保护、文化遗产保护、文物保护等法律法规规定，
规定要求核对
-/
def check_1f28022bcdd8_7 : Rule := ⟨.provisions, "新建、改建、扩建旅游项目和旅游设施，", "符合", "旅游发展规划和环境保护、自然资源保护、文化遗产保护、文物保护等法律法规规定", []⟩
theorem rule_1f28022bcdd8_7 (e : Evidence) :
    review check_1f28022bcdd8_7 e = .unmet ↔ gap check_1f28022bcdd8_7 e :=
  gap_iff check_1f28022bcdd8_7 e
example : tests check_1f28022bcdd8_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第九条（节选）　编制智慧城市发展总体规划应当遵循城乡统筹、均衡发展、集约建设、资源共享的原则，
并列原则核对
-/
def check_92b08fe211a7_9 : Rule := ⟨.principles, "编制智慧城市发展总体规划", "遵循", "城乡统筹", ["均衡发展", "集约建设", "资源共享"]⟩
theorem rule_92b08fe211a7_9 (e : Evidence) :
    review check_92b08fe211a7_9 e = .unmet ↔ gap check_92b08fe211a7_9 e :=
  gap_iff check_92b08fe211a7_9 e
example : tests check_92b08fe211a7_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第十一条（节选）　建设水工程，应当符合流域综合规划。
规划方案核对
-/
def check_7a952116babf_11 : Rule := ⟨.planning, "建设水工程，", "符合", "流域综合规划", []⟩
theorem rule_7a952116babf_11 (e : Evidence) :
    review check_7a952116babf_11 e = .unmet ↔ gap check_7a952116babf_11 e :=
  gap_iff check_7a952116babf_11 e
example : tests check_7a952116babf_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第三条（节选）　燃气事业的发展应当坚持统筹规划、配套建设、保障安全、确保供应、规范服务、节能高效、依法监管的原则。
并列原则核对
-/
def check_874ad26f884a_3 : Rule := ⟨.principles, "燃气事业的发展", "坚持", "统筹规划", ["配套建设", "保障安全", "确保供应", "规范服务", "节能高效", "依法监管"]⟩
theorem rule_874ad26f884a_3 (e : Evidence) :
    review check_874ad26f884a_3 e = .unmet ↔ gap check_874ad26f884a_3 e :=
  gap_iff check_874ad26f884a_3 e
example : tests check_874ad26f884a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第十二条（节选）　新建、扩建、改建燃气工程项目和燃气经营网点的布局，应当符合燃气发展规划和燃气安全规定。
规定要求核对
-/
def check_874ad26f884a_12 : Rule := ⟨.provisions, "新建、扩建、改建燃气工程项目和燃气经营网点的布局，", "符合", "燃气发展规划和燃气安全规定", []⟩
theorem rule_874ad26f884a_12 (e : Evidence) :
    review check_874ad26f884a_12 e = .unmet ↔ gap check_874ad26f884a_12 e :=
  gap_iff check_874ad26f884a_12 e
example : tests check_874ad26f884a_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第十三条（节选）　燃气设施建设工程使用的设备和材料，应当符合国家和自治区有关标准。
标准规范核对
-/
def check_874ad26f884a_13 : Rule := ⟨.technical, "燃气设施建设工程使用的设备和材料，", "符合", "国家和自治区有关标准", []⟩
theorem rule_874ad26f884a_13 (e : Evidence) :
    review check_874ad26f884a_13 e = .unmet ↔ gap check_874ad26f884a_13 e :=
  gap_iff check_874ad26f884a_13 e
example : tests check_874ad26f884a_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第十三条（节选）　建设生活垃圾分类收集、公共转运、处置设施，应当符合生活垃圾管理专项规划、国家生态环境保护和环境卫生标准。
标准规范核对
-/
def check_2ca310dfe2c6_13 : Rule := ⟨.technical, "建设生活垃圾分类收集、公共转运、处置设施，", "符合", "生活垃圾管理专项规划、国家生态环境保护和环境卫生标准", []⟩
theorem rule_2ca310dfe2c6_13 (e : Evidence) :
    review check_2ca310dfe2c6_13 e = .unmet ↔ gap check_2ca310dfe2c6_13 e :=
  gap_iff check_2ca310dfe2c6_13 e
example : tests check_2ca310dfe2c6_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市防空地下室建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
原文节选
第十三条（节选）　安装、使用的防空地下室专用设备和防水材料应当符合国家规定的标准。
标准规范核对
-/
def check_2057fc132fb9_13 : Rule := ⟨.technical, "安装、使用的防空地下室专用设备和防水材料", "符合", "国家规定的标准", []⟩
theorem rule_2057fc132fb9_13 (e : Evidence) :
    review check_2057fc132fb9_13 e = .unmet ↔ gap check_2057fc132fb9_13 e :=
  gap_iff check_2057fc132fb9_13 e
example : tests check_2057fc132fb9_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第十条（节选）　开发区管委会、相关行政管理部门及其工作人员应当遵循廉洁、高效和公开、公平、公正的原则，
并列原则核对
-/
def check_d8d1d272783e_10 : Rule := ⟨.principles, "开发区管委会、相关行政管理部门及其工作人员", "遵循", "廉洁", ["高效和公开", "公平", "公正"]⟩
theorem rule_d8d1d272783e_10 (e : Evidence) :
    review check_d8d1d272783e_10 e = .unmet ↔ gap check_d8d1d272783e_10 e :=
  gap_iff check_d8d1d272783e_10 e
example : tests check_d8d1d272783e_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
