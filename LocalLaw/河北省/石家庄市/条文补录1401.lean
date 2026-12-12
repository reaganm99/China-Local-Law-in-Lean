import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第三条（节选）　供热用热应当遵循政府主导、统一规划、配套建设、安全环保、规范服务、诚实信用的原则。
并列原则核对
-/
def check_9320edbd03ef_3 : Rule := ⟨.principles, "供热用热", "遵循", "政府主导", ["统一规划", "配套建设", "安全环保", "规范服务", "诚实信用"]⟩
theorem rule_9320edbd03ef_3 (e : Evidence) :
    review check_9320edbd03ef_3 e = .unmet ↔ gap check_9320edbd03ef_3 e :=
  gap_iff check_9320edbd03ef_3 e
example : tests check_9320edbd03ef_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第十一条（节选）　选用的设备、材料、计量器具等应当符合设计要求和产品质量标准，
标准规范核对
-/
def check_9320edbd03ef_11 : Rule := ⟨.technical, "选用的设备、材料、计量器具等", "符合", "设计要求和产品质量标准", []⟩
theorem rule_9320edbd03ef_11 (e : Evidence) :
    review check_9320edbd03ef_11 e = .unmet ↔ gap check_9320edbd03ef_11 e :=
  gap_iff check_9320edbd03ef_11 e
example : tests check_9320edbd03ef_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第十二条（节选）　新建、改建建筑的供热设施应当符合国家、省、市建筑节能标准。
标准规范核对
-/
def check_9320edbd03ef_12 : Rule := ⟨.technical, "新建、改建建筑的供热设施", "符合", "国家、省、市建筑节能标准", []⟩
theorem rule_9320edbd03ef_12 (e : Evidence) :
    review check_9320edbd03ef_12 e = .unmet ↔ gap check_9320edbd03ef_12 e :=
  gap_iff check_9320edbd03ef_12 e
example : tests check_9320edbd03ef_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第十六条（节选）　建设集约化停车设施应当符合相关法律、法规要求和技术标准。
标准规范核对
-/
def check_b966712276a8_16 : Rule := ⟨.technical, "建设集约化停车设施", "符合", "相关法律、法规要求和技术标准", []⟩
theorem rule_b966712276a8_16 (e : Evidence) :
    review check_b966712276a8_16 e = .unmet ↔ gap check_b966712276a8_16 e :=
  gap_iff check_b966712276a8_16 e
example : tests check_b966712276a8_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第十八条（节选）　公众应当遵守全民健身活动场所的规章制度，
规定要求核对
-/
def check_538ab0144956_18 : Rule := ⟨.provisions, "公众", "遵守", "全民健身活动场所的规章制度", []⟩
theorem rule_538ab0144956_18 (e : Evidence) :
    review check_538ab0144956_18 e = .unmet ↔ gap check_538ab0144956_18 e :=
  gap_iff check_538ab0144956_18 e
example : tests check_538ab0144956_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第十四条（节选）　公园建设项目中的房屋建筑、市政公用、水利水电等专项工程的勘察、设计、施工、监理等，应当符合国家和省、市有关技术标准和规范，
规定要求核对
-/
def check_89b2e074d9b3_14 : Rule := ⟨.provisions, "公园建设项目中的房屋建筑、市政公用、水利水电等专项工程的勘察、设计、施工、监理等，", "符合", "国家和省、市有关技术标准和规范", []⟩
theorem rule_89b2e074d9b3_14 (e : Evidence) :
    review check_89b2e074d9b3_14 e = .unmet ↔ gap check_89b2e074d9b3_14 e :=
  gap_iff check_89b2e074d9b3_14 e
example : tests check_89b2e074d9b3_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第十六条（节选）　新建、改建、扩建的公园，绿化用地比例应当符合国家和省有关规定。
规定要求核对
-/
def check_89b2e074d9b3_16 : Rule := ⟨.provisions, "新建、改建、扩建的公园，绿化用地比例", "符合", "国家和省有关规定", []⟩
theorem rule_89b2e074d9b3_16 (e : Evidence) :
    review check_89b2e074d9b3_16 e = .unmet ↔ gap check_89b2e074d9b3_16 e :=
  gap_iff check_89b2e074d9b3_16 e
example : tests check_89b2e074d9b3_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第二十九条（节选）　配套服务项目经营者应当遵守公园管理制度，
规定要求核对
-/
def check_89b2e074d9b3_29 : Rule := ⟨.provisions, "配套服务项目经营者", "遵守", "公园管理制度", []⟩
theorem rule_89b2e074d9b3_29 (e : Evidence) :
    review check_89b2e074d9b3_29 e = .unmet ↔ gap check_89b2e074d9b3_29 e :=
  gap_iff check_89b2e074d9b3_29 e
example : tests check_89b2e074d9b3_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第二条（节选）　医疗卫生设施的规划、建设和管理应当遵循统筹安排、合理布局、配置优化、平急结合、方便群众的原则。
并列原则核对
-/
def check_8dcbb980fafe_2 : Rule := ⟨.principles, "医疗卫生设施的规划、建设和管理", "遵循", "统筹安排", ["合理布局", "配置优化", "平急结合", "方便群众"]⟩
theorem rule_8dcbb980fafe_2 (e : Evidence) :
    review check_8dcbb980fafe_2 e = .unmet ↔ gap check_8dcbb980fafe_2 e :=
  gap_iff check_8dcbb980fafe_2 e
example : tests check_8dcbb980fafe_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第十六条（节选）　建设医疗卫生设施应当符合抗震、消防和环保等标准，
标准规范核对
-/
def check_8dcbb980fafe_16 : Rule := ⟨.technical, "建设医疗卫生设施", "符合", "抗震、消防和环保等标准", []⟩
theorem rule_8dcbb980fafe_16 (e : Evidence) :
    review check_8dcbb980fafe_16 e = .unmet ↔ gap check_8dcbb980fafe_16 e :=
  gap_iff check_8dcbb980fafe_16 e
example : tests check_8dcbb980fafe_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第十六条（节选）　编制规划必须遵守国家、省、市有关标准和规定，
规定要求核对
-/
def check_c9f8eb2faa87_16 : Rule := ⟨.provisions, "编制规划", "遵守", "国家、省、市有关标准和规定", []⟩
theorem rule_c9f8eb2faa87_16 (e : Evidence) :
    review check_c9f8eb2faa87_16 e = .unmet ↔ gap check_c9f8eb2faa87_16 e :=
  gap_iff check_c9f8eb2faa87_16 e
example : tests check_c9f8eb2faa87_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第二十条（节选）　城市总体规划、镇总体规划、乡规划、村庄规划的修改，应当符合《中华人民共和国城乡规划法》和《河北省城乡规划条例》的有关规定，
规定要求核对
-/
def check_c9f8eb2faa87_20 : Rule := ⟨.provisions, "城市总体规划、镇总体规划、乡规划、村庄规划的修改，", "符合", "《中华人民共和国城乡规划法》和《河北省城乡规划条例》的有关规定", []⟩
theorem rule_c9f8eb2faa87_20 (e : Evidence) :
    review check_c9f8eb2faa87_20 e = .unmet ↔ gap check_c9f8eb2faa87_20 e :=
  gap_iff check_c9f8eb2faa87_20 e
example : tests check_c9f8eb2faa87_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第十二条（节选）　城市供水工程使用的供水设备、管材、配件和用水器具，应当符合国家规定的相关标准。
标准规范核对
-/
def check_6b8c23510926_12 : Rule := ⟨.technical, "城市供水工程使用的供水设备、管材、配件和用水器具，", "符合", "国家规定的相关标准", []⟩
theorem rule_6b8c23510926_12 (e : Evidence) :
    review check_6b8c23510926_12 e = .unmet ↔ gap check_6b8c23510926_12 e :=
  gap_iff check_6b8c23510926_12 e
example : tests check_6b8c23510926_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第三十二条（节选）　使用的再生水应当符合国家相关标准。
标准规范核对
-/
def check_6b8c23510926_32 : Rule := ⟨.technical, "使用的再生水", "符合", "国家相关标准", []⟩
theorem rule_6b8c23510926_32 (e : Evidence) :
    review check_6b8c23510926_32 e = .unmet ↔ gap check_6b8c23510926_32 e :=
  gap_iff check_6b8c23510926_32 e
example : tests check_6b8c23510926_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第四十一条（节选）　城市供水水质应当符合国家相应标准。
标准规范核对
-/
def check_6b8c23510926_41 : Rule := ⟨.technical, "城市供水水质", "符合", "国家相应标准", []⟩
theorem rule_6b8c23510926_41 (e : Evidence) :
    review check_6b8c23510926_41 e = .unmet ↔ gap check_6b8c23510926_41 e :=
  gap_iff check_6b8c23510926_41 e
example : tests check_6b8c23510926_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第十四条（节选）　城市建筑物、构筑物和其他设施，应当符合国家、省和本市规定的城市容貌标准。
标准规范核对
-/
def check_8483990dde02_14 : Rule := ⟨.technical, "城市建筑物、构筑物和其他设施，", "符合", "国家、省和本市规定的城市容貌标准", []⟩
theorem rule_8483990dde02_14 (e : Evidence) :
    review check_8483990dde02_14 e = .unmet ↔ gap check_8483990dde02_14 e :=
  gap_iff check_8483990dde02_14 e
example : tests check_8483990dde02_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第四十七条（节选）　本市城市道路清扫保洁推行机械化作业模式，作业时间、标准、模式应当符合国家以及省、市相关规定。
规定要求核对
-/
def check_8483990dde02_47 : Rule := ⟨.provisions, "本市城市道路清扫保洁推行机械化作业模式，作业时间、标准、模式", "符合", "国家以及省、市相关规定", []⟩
theorem rule_8483990dde02_47 (e : Evidence) :
    review check_8483990dde02_47 e = .unmet ↔ gap check_8483990dde02_47 e :=
  gap_iff check_8483990dde02_47 e
example : tests check_8483990dde02_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第三十二条（节选）　种植树木和设置标志牌、书报亭、岗亭、站亭等设施，与城市照明设施的间距应当符合安全距离标准，
标准规范核对
-/
def check_58a254635a00_32 : Rule := ⟨.technical, "种植树木和设置标志牌、书报亭、岗亭、站亭等设施，与城市照明设施的间距", "符合", "安全距离标准", []⟩
theorem rule_58a254635a00_32 (e : Evidence) :
    review check_58a254635a00_32 e = .unmet ↔ gap check_58a254635a00_32 e :=
  gap_iff check_58a254635a00_32 e
example : tests check_58a254635a00_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第九条（节选）　编制城市排水专业规划和建设城市公共排水设施，应当遵守国家和本市规定的技术标准，
标准规范核对
-/
def check_8af34adee6d2_9 : Rule := ⟨.technical, "编制城市排水专业规划和建设城市公共排水设施，", "遵守", "国家和本市规定的技术标准", []⟩
theorem rule_8af34adee6d2_9 (e : Evidence) :
    review check_8af34adee6d2_9 e = .unmet ↔ gap check_8af34adee6d2_9 e :=
  gap_iff check_8af34adee6d2_9 e
example : tests check_8af34adee6d2_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第三十六条（节选）　垂直安全防护距离，应当符合《城市工程管线综合规划规范》及国家有关强制性标准。
标准规范核对
-/
def check_8af34adee6d2_36 : Rule := ⟨.technical, "垂直安全防护距离，", "符合", "《城市工程管线综合规划规范》及国家有关强制性标准", []⟩
theorem rule_8af34adee6d2_36 (e : Evidence) :
    review check_8af34adee6d2_36 e = .unmet ↔ gap check_8af34adee6d2_36 e :=
  gap_iff check_8af34adee6d2_36 e
example : tests check_8af34adee6d2_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第三十条（节选）　既有多层住宅加装电梯应当遵循民主协商、因地制宜、安全适用、风貌协调的原则。
并列原则核对
-/
def check_f15c3b689913_30 : Rule := ⟨.principles, "既有多层住宅加装电梯", "遵循", "民主协商", ["因地制宜", "安全适用", "风貌协调"]⟩
theorem rule_f15c3b689913_30 (e : Evidence) :
    review check_f15c3b689913_30 e = .unmet ↔ gap check_f15c3b689913_30 e :=
  gap_iff check_f15c3b689913_30 e
example : tests check_f15c3b689913_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第三十六条（节选）　生产、销售机动车和非道路移动机械用的燃料应当符合国家和省、市规定的标准。
标准规范核对
-/
def check_685506ab50f3_36 : Rule := ⟨.technical, "生产、销售机动车和非道路移动机械用的燃料", "符合", "国家和省、市规定的标准", []⟩
theorem rule_685506ab50f3_36 (e : Evidence) :
    review check_685506ab50f3_36 e = .unmet ↔ gap check_685506ab50f3_36 e :=
  gap_iff check_685506ab50f3_36 e
example : tests check_685506ab50f3_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文节选
第八条（节选）　市花种植应当遵循有关技术规范，
标准规范核对
-/
def check_c1e68a807069_8 : Rule := ⟨.technical, "市花种植", "遵循", "有关技术规范", []⟩
theorem rule_c1e68a807069_8 (e : Evidence) :
    review check_c1e68a807069_8 e = .unmet ↔ gap check_c1e68a807069_8 e :=
  gap_iff check_c1e68a807069_8 e
example : tests check_c1e68a807069_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第三条（节选）　教育设施的规划建设管理应当遵循政府主导、科学规划、统筹建设、依法管理的原则。
并列原则核对
-/
def check_cf6832bcf45d_3 : Rule := ⟨.principles, "教育设施的规划建设管理", "遵循", "政府主导", ["科学规划", "统筹建设", "依法管理"]⟩
theorem rule_cf6832bcf45d_3 (e : Evidence) :
    review check_cf6832bcf45d_3 e = .unmet ↔ gap check_cf6832bcf45d_3 e :=
  gap_iff check_cf6832bcf45d_3 e
example : tests check_cf6832bcf45d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第二十八条（节选）　教育设施建设应当符合国家和本省有关部门规定的设计、建设标准和规范，
规定要求核对
-/
def check_cf6832bcf45d_28 : Rule := ⟨.provisions, "教育设施建设", "符合", "国家和本省有关部门规定的设计、建设标准和规范", []⟩
theorem rule_cf6832bcf45d_28 (e : Evidence) :
    review check_cf6832bcf45d_28 e = .unmet ↔ gap check_cf6832bcf45d_28 e :=
  gap_iff check_cf6832bcf45d_28 e
example : tests check_cf6832bcf45d_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第三条（节选）　促进数字经济发展应当遵循创新驱动、融合发展、数字赋能、应用先导、普惠共享、协同共治、安全有序、包容审慎的原则。
并列原则核对
-/
def check_fc1a52ed38b8_3 : Rule := ⟨.principles, "促进数字经济发展", "遵循", "创新驱动", ["融合发展", "数字赋能", "应用先导", "普惠共享", "协同共治", "安全有序", "包容审慎"]⟩
theorem rule_fc1a52ed38b8_3 (e : Evidence) :
    review check_fc1a52ed38b8_3 e = .unmet ↔ gap check_fc1a52ed38b8_3 e :=
  gap_iff check_fc1a52ed38b8_3 e
example : tests check_fc1a52ed38b8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第二十条（节选）　地下水开发、利用应当遵循总量控制、分层取水、采补平衡的原则。
并列原则核对
-/
def check_c434f227a4e4_20 : Rule := ⟨.principles, "地下水开发、利用", "遵循", "总量控制", ["分层取水", "采补平衡"]⟩
theorem rule_c434f227a4e4_20 (e : Evidence) :
    review check_c434f227a4e4_20 e = .unmet ↔ gap check_c434f227a4e4_20 e :=
  gap_iff check_c434f227a4e4_20 e
example : tests check_c434f227a4e4_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第十三条（节选）　河道的治理，应当符合国家和本省、市、县规定的防洪、排涝、供水标准以及其他有关技术要求，
标准规范核对
-/
def check_9f9076951686_13 : Rule := ⟨.technical, "河道的治理，", "符合", "国家和本省、市、县规定的防洪、排涝、供水标准以及其他有关技术要求", []⟩
theorem rule_9f9076951686_13 (e : Evidence) :
    review check_9f9076951686_13 e = .unmet ↔ gap check_9f9076951686_13 e :=
  gap_iff check_9f9076951686_13 e
example : tests check_9f9076951686_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第十二条（节选）　滹沱河水质应当符合河北省人民政府制定的水功能区划水质标准。
标准规范核对
-/
def check_63307f983d56_12 : Rule := ⟨.technical, "滹沱河水质", "符合", "河北省人民政府制定的水功能区划水质标准", []⟩
theorem rule_63307f983d56_12 (e : Evidence) :
    review check_63307f983d56_12 e = .unmet ↔ gap check_63307f983d56_12 e :=
  gap_iff check_63307f983d56_12 e
example : tests check_63307f983d56_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第三十二条（节选）　预防控制病媒生物的药品、器械应当符合国家标准。
标准规范核对
-/
def check_b79d3df4ead1_32 : Rule := ⟨.technical, "预防控制病媒生物的药品、器械", "符合", "国家标准", []⟩
theorem rule_b79d3df4ead1_32 (e : Evidence) :
    review check_b79d3df4ead1_32 e = .unmet ↔ gap check_b79d3df4ead1_32 e :=
  gap_iff check_b79d3df4ead1_32 e
example : tests check_b79d3df4ead1_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第二十一条（节选）　产品和包装物的设计、制造，应当遵守国家有关清洁生产的规定。
规定要求核对
-/
def check_675c1008128c_21 : Rule := ⟨.provisions, "产品和包装物的设计、制造，", "遵守", "国家有关清洁生产的规定", []⟩
theorem rule_675c1008128c_21 (e : Evidence) :
    review check_675c1008128c_21 e = .unmet ↔ gap check_675c1008128c_21 e :=
  gap_iff check_675c1008128c_21 e
example : tests check_675c1008128c_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第七条（节选）　绿色建筑专项规划应当符合国土空间规划，
规划方案核对
-/
def check_28825b784aff_7 : Rule := ⟨.planning, "绿色建筑专项规划", "符合", "国土空间规划", []⟩
theorem rule_28825b784aff_7 (e : Evidence) :
    review check_28825b784aff_7 e = .unmet ↔ gap check_28825b784aff_7 e :=
  gap_iff check_28825b784aff_7 e
example : tests check_28825b784aff_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第十九条（节选）　轨道交通建设工程应当符合有关法律、法规关于建设工程管理的规定。
规定要求核对
-/
def check_a4c2352d23d0_19 : Rule := ⟨.provisions, "轨道交通建设工程", "符合", "有关法律、法规关于建设工程管理的规定", []⟩
theorem rule_a4c2352d23d0_19 (e : Evidence) :
    review check_a4c2352d23d0_19 e = .unmet ↔ gap check_a4c2352d23d0_19 e :=
  gap_iff check_a4c2352d23d0_19 e
example : tests check_a4c2352d23d0_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
