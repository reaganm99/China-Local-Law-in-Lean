import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第三条（节选）　三河历史文化名镇的保护应当遵循科学规划、整体保护、合理利用的原则，
并列原则核对
-/
def check_bc246a44de47_3 : Rule := ⟨.principles, "三河历史文化名镇的保护", "遵循", "科学规划", ["整体保护", "合理利用"]⟩
theorem rule_bc246a44de47_3 (e : Evidence) :
    review check_bc246a44de47_3 e = .unmet ↔ gap check_bc246a44de47_3 e :=
  gap_iff check_bc246a44de47_3 e
example : tests check_bc246a44de47_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第十四条（节选）　在三河历史文化名镇保护范围内，设置户外广告、店招、标牌应当符合保护规划的要求。
规划方案核对
-/
def check_bc246a44de47_14 : Rule := ⟨.planning, "在三河历史文化名镇保护范围内，设置户外广告、店招、标牌", "符合", "保护规划的要求", []⟩
theorem rule_bc246a44de47_14 (e : Evidence) :
    review check_bc246a44de47_14 e = .unmet ↔ gap check_bc246a44de47_14 e :=
  gap_iff check_bc246a44de47_14 e
example : tests check_bc246a44de47_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第十五条（节选）　在核心保护区内的建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器等附属物，应当符合三河历史文化名镇的容貌标准。
标准规范核对
-/
def check_bc246a44de47_15 : Rule := ⟨.technical, "在核心保护区内的建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器等附属物，", "符合", "三河历史文化名镇的容貌标准", []⟩
theorem rule_bc246a44de47_15 (e : Evidence) :
    review check_bc246a44de47_15 e = .unmet ↔ gap check_bc246a44de47_15 e :=
  gap_iff check_bc246a44de47_15 e
example : tests check_bc246a44de47_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第三条（节选）　促进民营经济发展应当坚持市场调节、政策引导、平等待遇、依法规范、完善服务、保障权益的原则。
并列原则核对
-/
def check_a9054735f30c_3 : Rule := ⟨.principles, "促进民营经济发展", "坚持", "市场调节", ["政策引导", "平等待遇", "依法规范", "完善服务", "保障权益"]⟩
theorem rule_a9054735f30c_3 (e : Evidence) :
    review check_a9054735f30c_3 e = .unmet ↔ gap check_a9054735f30c_3 e :=
  gap_iff check_a9054735f30c_3 e
example : tests check_a9054735f30c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第三条（节选）　制止餐饮浪费应当遵循政府主导、公民自觉、行业自律、社会协同的原则。
并列原则核对
-/
def check_19c55b744c7d_3 : Rule := ⟨.principles, "制止餐饮浪费", "遵循", "政府主导", ["公民自觉", "行业自律", "社会协同"]⟩
theorem rule_19c55b744c7d_3 (e : Evidence) :
    review check_19c55b744c7d_3 e = .unmet ↔ gap check_19c55b744c7d_3 e :=
  gap_iff check_19c55b744c7d_3 e
example : tests check_19c55b744c7d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第二十一条（节选）　公务活动用餐应当执行国家有关规定，
规定要求核对
-/
def check_19c55b744c7d_21 : Rule := ⟨.provisions, "公务活动用餐", "执行", "国家有关规定", []⟩
theorem rule_19c55b744c7d_21 (e : Evidence) :
    review check_19c55b744c7d_21 e = .unmet ↔ gap check_19c55b744c7d_21 e :=
  gap_iff check_19c55b744c7d_21 e
example : tests check_19c55b744c7d_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第三条（节选）　古树名木保护应当坚持依法保护、政府主导、分级管理、合理利用的原则。
并列原则核对
-/
def check_982f50e8f9d3_3 : Rule := ⟨.principles, "古树名木保护", "坚持", "依法保护", ["政府主导", "分级管理", "合理利用"]⟩
theorem rule_982f50e8f9d3_3 (e : Evidence) :
    review check_982f50e8f9d3_3 e = .unmet ↔ gap check_982f50e8f9d3_3 e :=
  gap_iff check_982f50e8f9d3_3 e
example : tests check_982f50e8f9d3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第三条（节选）　噪声污染防治应当坚持统筹规划、源头防控、分类管理、社会共治、损害担责的原则。
并列原则核对
-/
def check_c18dfeedc321_3 : Rule := ⟨.principles, "噪声污染防治", "坚持", "统筹规划", ["源头防控", "分类管理", "社会共治", "损害担责"]⟩
theorem rule_c18dfeedc321_3 (e : Evidence) :
    review check_c18dfeedc321_3 e = .unmet ↔ gap check_c18dfeedc321_3 e :=
  gap_iff check_c18dfeedc321_3 e
example : tests check_c18dfeedc321_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第十四条（节选）　排放建筑施工噪声，应当符合建筑施工场界噪声排放标准和有关法律、法规、规章的要求。
规定要求核对
-/
def check_c18dfeedc321_14 : Rule := ⟨.provisions, "排放建筑施工噪声，", "符合", "建筑施工场界噪声排放标准和有关法律、法规、规章的要求", []⟩
theorem rule_c18dfeedc321_14 (e : Evidence) :
    review check_c18dfeedc321_14 e = .unmet ↔ gap check_c18dfeedc321_14 e :=
  gap_iff check_c18dfeedc321_14 e
example : tests check_c18dfeedc321_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第四十一条（节选）　排放工业噪声，应当符合工业企业厂界噪声排放标准和有关法律、法规、规章的要求。
规定要求核对
-/
def check_c18dfeedc321_41 : Rule := ⟨.provisions, "排放工业噪声，", "符合", "工业企业厂界噪声排放标准和有关法律、法规、规章的要求", []⟩
theorem rule_c18dfeedc321_41 (e : Evidence) :
    review check_c18dfeedc321_41 e = .unmet ↔ gap check_c18dfeedc321_41 e :=
  gap_iff check_c18dfeedc321_41 e
example : tests check_c18dfeedc321_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第三条（节选）　地下管线建设和管理应当遵循规划引领、统筹建设、综合管理、信息共享、安全运行的原则。
并列原则核对
-/
def check_7e4dea7042cf_3 : Rule := ⟨.principles, "地下管线建设和管理", "遵循", "规划引领", ["统筹建设", "综合管理", "信息共享", "安全运行"]⟩
theorem rule_7e4dea7042cf_3 (e : Evidence) :
    review check_7e4dea7042cf_3 e = .unmet ↔ gap check_7e4dea7042cf_3 e :=
  gap_iff check_7e4dea7042cf_3 e
example : tests check_7e4dea7042cf_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第九条（节选）　网格划分应当遵循属地管理、规模适度、边界清晰、全域覆盖、便于服务、有利治理的原则，
并列原则核对
-/
def check_82f0cc302c97_9 : Rule := ⟨.principles, "网格划分", "遵循", "属地管理", ["规模适度", "边界清晰", "全域覆盖", "便于服务", "有利治理"]⟩
theorem rule_82f0cc302c97_9 (e : Evidence) :
    review check_82f0cc302c97_9 e = .unmet ↔ gap check_82f0cc302c97_9 e :=
  gap_iff check_82f0cc302c97_9 e
example : tests check_82f0cc302c97_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡一体、区域统筹、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_17f0adbb0342_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡一体", ["区域统筹", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_17f0adbb0342_3 (e : Evidence) :
    review check_17f0adbb0342_3 e = .unmet ↔ gap check_17f0adbb0342_3 e :=
  gap_iff check_17f0adbb0342_3 e
example : tests check_17f0adbb0342_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第十七条（节选）　编制城乡规划应当遵守国家有关标准、规范和省、市有关规定，
规定要求核对
-/
def check_17f0adbb0342_17 : Rule := ⟨.provisions, "编制城乡规划", "遵守", "国家有关标准、规范和省、市有关规定", []⟩
theorem rule_17f0adbb0342_17 (e : Evidence) :
    review check_17f0adbb0342_17 e = .unmet ↔ gap check_17f0adbb0342_17 e :=
  gap_iff check_17f0adbb0342_17 e
example : tests check_17f0adbb0342_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第十六条（节选）　用水单位自行投资建设的与城市公共供水管道连接的供水设施，应当符合供水工程技术标准。
标准规范核对
-/
def check_26073ceee461_16 : Rule := ⟨.technical, "用水单位自行投资建设的与城市公共供水管道连接的供水设施，", "符合", "供水工程技术标准", []⟩
theorem rule_26073ceee461_16 (e : Evidence) :
    review check_26073ceee461_16 e = .unmet ↔ gap check_26073ceee461_16 e :=
  gap_iff check_26073ceee461_16 e
example : tests check_26073ceee461_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第三条（节选）　城市轨道交通应当遵循科学规划、统筹建设、安全运营、规范服务、区域协同的原则。
并列原则核对
-/
def check_e1d4b77b5a38_3 : Rule := ⟨.principles, "城市轨道交通", "遵循", "科学规划", ["统筹建设", "安全运营", "规范服务", "区域协同"]⟩
theorem rule_e1d4b77b5a38_3 (e : Evidence) :
    review check_e1d4b77b5a38_3 e = .unmet ↔ gap check_e1d4b77b5a38_3 e :=
  gap_iff check_e1d4b77b5a38_3 e
example : tests check_e1d4b77b5a38_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第三条（节选）　集中供热应当遵循科学规划、统筹建设、节能环保、规范服务、保障安全的原则。
并列原则核对
-/
def check_ee7cbd50941c_3 : Rule := ⟨.principles, "集中供热", "遵循", "科学规划", ["统筹建设", "节能环保", "规范服务", "保障安全"]⟩
theorem rule_ee7cbd50941c_3 (e : Evidence) :
    review check_ee7cbd50941c_3 e = .unmet ↔ gap check_ee7cbd50941c_3 e :=
  gap_iff check_ee7cbd50941c_3 e
example : tests check_ee7cbd50941c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第十条（节选）　新建、改建、扩建城市集中供热项目，应当符合集中供热专项规划，
规划方案核对
-/
def check_ee7cbd50941c_10 : Rule := ⟨.planning, "新建、改建、扩建城市集中供热项目，", "符合", "集中供热专项规划", []⟩
theorem rule_ee7cbd50941c_10 (e : Evidence) :
    review check_ee7cbd50941c_10 e = .unmet ↔ gap check_ee7cbd50941c_10 e :=
  gap_iff check_ee7cbd50941c_10 e
example : tests check_ee7cbd50941c_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第三十三条（节选）　供热设施建设和维修所采用的设备、材料、计量器具等，应当符合国家规定的质量标准。
标准规范核对
-/
def check_ee7cbd50941c_33 : Rule := ⟨.technical, "供热设施建设和维修所采用的设备、材料、计量器具等，", "符合", "国家规定的质量标准", []⟩
theorem rule_ee7cbd50941c_33 (e : Evidence) :
    review check_ee7cbd50941c_33 e = .unmet ↔ gap check_ee7cbd50941c_33 e :=
  gap_iff check_ee7cbd50941c_33 e
example : tests check_ee7cbd50941c_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第二十七条（节选）　向基本农田保护区提供的肥料和作为肥料的城市垃圾、污泥，应当符合国家有关标准。
标准规范核对
-/
def check_3f953737490f_27 : Rule := ⟨.technical, "向基本农田保护区提供的肥料和作为肥料的城市垃圾、污泥，", "符合", "国家有关标准", []⟩
theorem rule_3f953737490f_27 (e : Evidence) :
    review check_3f953737490f_27 e = .unmet ↔ gap check_3f953737490f_27 e :=
  gap_iff check_3f953737490f_27 e
example : tests check_3f953737490f_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第八条（节选）　学校用地周边地区的规划、建设，应当符合国家有关规定，
规定要求核对
-/
def check_86919fe9a9e0_8 : Rule := ⟨.provisions, "学校用地周边地区的规划、建设，", "符合", "国家有关规定", []⟩
theorem rule_86919fe9a9e0_8 (e : Evidence) :
    review check_86919fe9a9e0_8 e = .unmet ↔ gap check_86919fe9a9e0_8 e :=
  gap_iff check_86919fe9a9e0_8 e
example : tests check_86919fe9a9e0_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第九条（节选）　市规划部门编制、审核新区建设和旧城改造详细规划，应当符合学校布局规划；
规划方案核对
-/
def check_86919fe9a9e0_9 : Rule := ⟨.planning, "市规划部门编制、审核新区建设和旧城改造详细规划，", "符合", "学校布局规划", []⟩
theorem rule_86919fe9a9e0_9 (e : Evidence) :
    review check_86919fe9a9e0_9 e = .unmet ↔ gap check_86919fe9a9e0_9 e :=
  gap_iff check_86919fe9a9e0_9 e
example : tests check_86919fe9a9e0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第四十五条（节选）　城市环境卫生设施，应当符合国家规定的城市环境卫生标准。
标准规范核对
-/
def check_de04d8fbddfd_45 : Rule := ⟨.technical, "城市环境卫生设施，", "符合", "国家规定的城市环境卫生标准", []⟩
theorem rule_de04d8fbddfd_45 (e : Evidence) :
    review check_de04d8fbddfd_45 e = .unmet ↔ gap check_de04d8fbddfd_45 e :=
  gap_iff check_de04d8fbddfd_45 e
example : tests check_de04d8fbddfd_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第十三条（节选）　城市照明设施的设计、建设应当遵循节能、环保、美观的原则，
并列原则核对
-/
def check_bf2c6b460b4e_13 : Rule := ⟨.principles, "城市照明设施的设计、建设", "遵循", "节能", ["环保", "美观"]⟩
theorem rule_bf2c6b460b4e_13 (e : Evidence) :
    review check_bf2c6b460b4e_13 e = .unmet ↔ gap check_bf2c6b460b4e_13 e :=
  gap_iff check_bf2c6b460b4e_13 e
example : tests check_bf2c6b460b4e_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第三条（节选）　建筑垃圾管理应当遵循减量化、资源化、无害化和谁产生、谁承担处置责任的原则。
并列原则核对
-/
def check_5a8f058c4f93_3 : Rule := ⟨.principles, "建筑垃圾管理", "遵循", "减量化", ["资源化", "无害化和谁产生", "谁承担处置责任"]⟩
theorem rule_5a8f058c4f93_3 (e : Evidence) :
    review check_5a8f058c4f93_3 e = .unmet ↔ gap check_5a8f058c4f93_3 e :=
  gap_iff check_5a8f058c4f93_3 e
example : tests check_5a8f058c4f93_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第二十四条（节选）　基金的使用和管理应当符合国家有关规定，
规定要求核对
-/
def check_badc40058ed6_24 : Rule := ⟨.provisions, "基金的使用和管理", "符合", "国家有关规定", []⟩
theorem rule_badc40058ed6_24 (e : Evidence) :
    review check_badc40058ed6_24 e = .unmet ↔ gap check_badc40058ed6_24 e :=
  gap_iff check_badc40058ed6_24 e
example : tests check_badc40058ed6_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第三条（节选）　智能网联汽车应用促进工作应当坚持依法有序、安全可控、鼓励创新、开放协同、包容审慎的原则。
并列原则核对
-/
def check_58d4255729b2_3 : Rule := ⟨.principles, "智能网联汽车应用促进工作", "坚持", "依法有序", ["安全可控", "鼓励创新", "开放协同", "包容审慎"]⟩
theorem rule_58d4255729b2_3 (e : Evidence) :
    review check_58d4255729b2_3 e = .unmet ↔ gap check_58d4255729b2_3 e :=
  gap_iff check_58d4255729b2_3 e
example : tests check_58d4255729b2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第二十九条（节选）　功能型无人车上道路行驶应当遵守道路交通安全法律、法规的规定。
规定要求核对
-/
def check_58d4255729b2_29 : Rule := ⟨.provisions, "功能型无人车上道路行驶", "遵守", "道路交通安全法律、法规的规定", []⟩
theorem rule_58d4255729b2_29 (e : Evidence) :
    review check_58d4255729b2_29 e = .unmet ↔ gap check_58d4255729b2_29 e :=
  gap_iff check_58d4255729b2_29 e
example : tests check_58d4255729b2_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第三条（节选）　机动车公共停车场规划、建设和管理应当遵循政府主导、科学规划、多方投资、社会共治、方便群众的原则，
并列原则核对
-/
def check_f48c7f0b6012_3 : Rule := ⟨.principles, "机动车公共停车场规划、建设和管理", "遵循", "政府主导", ["科学规划", "多方投资", "社会共治", "方便群众"]⟩
theorem rule_f48c7f0b6012_3 (e : Evidence) :
    review check_f48c7f0b6012_3 e = .unmet ↔ gap check_f48c7f0b6012_3 e :=
  gap_iff check_f48c7f0b6012_3 e
example : tests check_f48c7f0b6012_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第二十四条（节选）　实行市场调节价管理的停车场，运营主体应当遵循市场规律和合理盈利原则制定停车收费标准。
标准规范核对
-/
def check_f48c7f0b6012_24 : Rule := ⟨.technical, "实行市场调节价管理的停车场，运营主体", "遵循", "市场规律和合理盈利原则制定停车收费标准", []⟩
theorem rule_f48c7f0b6012_24 (e : Evidence) :
    review check_f48c7f0b6012_24 e = .unmet ↔ gap check_f48c7f0b6012_24 e :=
  gap_iff check_f48c7f0b6012_24 e
example : tests check_f48c7f0b6012_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第十三条（节选）　在本市销售的机动车和非道路移动机械燃料应当符合国家标准，
标准规范核对
-/
def check_9fa3009e1518_13 : Rule := ⟨.technical, "在本市销售的机动车和非道路移动机械燃料", "符合", "国家标准", []⟩
theorem rule_9fa3009e1518_13 (e : Evidence) :
    review check_9fa3009e1518_13 e = .unmet ↔ gap check_9fa3009e1518_13 e :=
  gap_iff check_9fa3009e1518_13 e
example : tests check_9fa3009e1518_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第十条（节选）　建设水工程应当符合流域综合规划，
规划方案核对
-/
def check_c6737056e579_10 : Rule := ⟨.planning, "建设水工程", "符合", "流域综合规划", []⟩
theorem rule_c6737056e579_10 (e : Evidence) :
    review check_c6737056e579_10 e = .unmet ↔ gap check_c6737056e579_10 e :=
  gap_iff check_c6737056e579_10 e
example : tests check_c6737056e579_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第四十一条（节选）　专职消防队的建立应当符合国家有关规定，
规定要求核对
-/
def check_d236f17a97c9_41 : Rule := ⟨.provisions, "专职消防队的建立", "符合", "国家有关规定", []⟩
theorem rule_d236f17a97c9_41 (e : Evidence) :
    review check_d236f17a97c9_41 e = .unmet ↔ gap check_d236f17a97c9_41 e :=
  gap_iff check_d236f17a97c9_41 e
example : tests check_d236f17a97c9_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第四十六条（节选）　消防救援人员的职业健康保障，应当符合国家有关标准。
标准规范核对
-/
def check_d236f17a97c9_46 : Rule := ⟨.technical, "消防救援人员的职业健康保障，", "符合", "国家有关标准", []⟩
theorem rule_d236f17a97c9_46 (e : Evidence) :
    review check_d236f17a97c9_46 e = .unmet ↔ gap check_d236f17a97c9_46 e :=
  gap_iff check_d236f17a97c9_46 e
example : tests check_d236f17a97c9_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第三条（节选）　发展燃气事业，应当遵循统筹规划、配套建设、节能环保、智能高效的原则。
并列原则核对
-/
def check_4025f028eb97_3 : Rule := ⟨.principles, "发展燃气事业，", "遵循", "统筹规划", ["配套建设", "节能环保", "智能高效"]⟩
theorem rule_4025f028eb97_3 (e : Evidence) :
    review check_4025f028eb97_3 e = .unmet ↔ gap check_4025f028eb97_3 e :=
  gap_iff check_4025f028eb97_3 e
example : tests check_4025f028eb97_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第二十九条（节选）　燃气用户应当遵守安全用气的规定，
规定要求核对
-/
def check_4025f028eb97_29 : Rule := ⟨.provisions, "燃气用户", "遵守", "安全用气的规定", []⟩
theorem rule_4025f028eb97_29 (e : Evidence) :
    review check_4025f028eb97_29 e = .unmet ↔ gap check_4025f028eb97_29 e :=
  gap_iff check_4025f028eb97_29 e
example : tests check_4025f028eb97_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第二十条（节选）　环城公园内历史人文景观的开发、利用和维修，应当遵守文物保护法律法规的规定。
规定要求核对
-/
def check_f0ff3d26269a_20 : Rule := ⟨.provisions, "环城公园内历史人文景观的开发、利用和维修，", "遵守", "文物保护法律法规的规定", []⟩
theorem rule_f0ff3d26269a_20 (e : Evidence) :
    review check_f0ff3d26269a_20 e = .unmet ↔ gap check_f0ff3d26269a_20 e :=
  gap_iff check_f0ff3d26269a_20 e
example : tests check_f0ff3d26269a_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第七条（节选）　机动车排放污染物应当符合国家和地方机动车污染物排放标准，
标准规范核对
-/
def check_c8b59d605363_7 : Rule := ⟨.technical, "机动车排放污染物", "符合", "国家和地方机动车污染物排放标准", []⟩
theorem rule_c8b59d605363_7 (e : Evidence) :
    review check_c8b59d605363_7 e = .unmet ↔ gap check_c8b59d605363_7 e :=
  gap_iff check_c8b59d605363_7 e
example : tests check_c8b59d605363_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第三条（节选）　市、县（区）人大常委会对预算的审查监督，应当坚持真实、合法、效益和具有预测性的原则。
并列原则核对
-/
def check_b0a200cd1d0b_3 : Rule := ⟨.principles, "市、县（区）人大常委会对预算的审查监督，", "坚持", "真实", ["合法", "效益和具有预测性"]⟩
theorem rule_b0a200cd1d0b_3 (e : Evidence) :
    review check_b0a200cd1d0b_3 e = .unmet ↔ gap check_b0a200cd1d0b_3 e :=
  gap_iff check_b0a200cd1d0b_3 e
example : tests check_b0a200cd1d0b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
