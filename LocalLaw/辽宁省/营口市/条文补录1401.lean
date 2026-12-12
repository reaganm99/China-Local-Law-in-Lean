import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第四条（节选）　地热水资源的开发、利用、保护和管理，应当遵循节水优先、统一规划、科学利用、有效保护、总量控制、合理配置、有偿使用、规范管理的原则。
并列原则核对
-/
def check_0b88e91d8f22_4 : Rule := ⟨.principles, "地热水资源的开发、利用、保护和管理，", "遵循", "节水优先", ["统一规划", "科学利用", "有效保护", "总量控制", "合理配置", "有偿使用", "规范管理"]⟩
theorem rule_0b88e91d8f22_4 (e : Evidence) :
    review check_0b88e91d8f22_4 e = .unmet ↔ gap check_0b88e91d8f22_4 e :=
  gap_iff check_0b88e91d8f22_4 e
example : tests check_0b88e91d8f22_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第十六条（节选）　城市供水工程使用的供水管道、材料、设备和器具的质量，应当符合国家规定的质量技术标准和卫生要求。
规定要求核对
-/
def check_32a51c9df1f8_16 : Rule := ⟨.provisions, "城市供水工程使用的供水管道、材料、设备和器具的质量，", "符合", "国家规定的质量技术标准和卫生要求", []⟩
theorem rule_32a51c9df1f8_16 (e : Evidence) :
    review check_32a51c9df1f8_16 e = .unmet ↔ gap check_32a51c9df1f8_16 e :=
  gap_iff check_32a51c9df1f8_16 e
example : tests check_32a51c9df1f8_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第四十二条（节选）　制定城镇供水价格应当遵循覆盖成本、合理收益、节约用水、公平负担的原则。
并列原则核对
-/
def check_32a51c9df1f8_42 : Rule := ⟨.principles, "制定城镇供水价格", "遵循", "覆盖成本", ["合理收益", "节约用水", "公平负担"]⟩
theorem rule_32a51c9df1f8_42 (e : Evidence) :
    review check_32a51c9df1f8_42 e = .unmet ↔ gap check_32a51c9df1f8_42 e :=
  gap_iff check_32a51c9df1f8_42 e
example : tests check_32a51c9df1f8_42 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第五条（节选）　供热活动应当遵循科学规划、属地管理、安全运行、保证质量、节能环保、公众利益优先的原则。
并列原则核对
-/
def check_1c75d3640d9e_5 : Rule := ⟨.principles, "供热活动", "遵循", "科学规划", ["属地管理", "安全运行", "保证质量", "节能环保", "公众利益优先"]⟩
theorem rule_1c75d3640d9e_5 (e : Evidence) :
    review check_1c75d3640d9e_5 e = .unmet ↔ gap check_1c75d3640d9e_5 e :=
  gap_iff check_1c75d3640d9e_5 e
example : tests check_1c75d3640d9e_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第十三条（节选）　新建、扩建、改建供热工程，应当符合供热专项规划，
规划方案核对
-/
def check_1c75d3640d9e_13 : Rule := ⟨.planning, "新建、扩建、改建供热工程，", "符合", "供热专项规划", []⟩
theorem rule_1c75d3640d9e_13 (e : Evidence) :
    review check_1c75d3640d9e_13 e = .unmet ↔ gap check_1c75d3640d9e_13 e :=
  gap_iff check_1c75d3640d9e_13 e
example : tests check_1c75d3640d9e_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第十一条（节选）　城市中的建筑物、构筑物、道路、园林绿化、公共设施、广告、照明、水域、居住区、施工场地等的容貌，应当符合国家规定的城市容貌标准和本市城市市容和环境卫生标准。
标准规范核对
-/
def check_b26aa68bdaf5_11 : Rule := ⟨.technical, "城市中的建筑物、构筑物、道路、园林绿化、公共设施、广告、照明、水域、居住区、施工场地等的容貌，", "符合", "国家规定的城市容貌标准和本市城市市容和环境卫生标准", []⟩
theorem rule_b26aa68bdaf5_11 (e : Evidence) :
    review check_b26aa68bdaf5_11 e = .unmet ↔ gap check_b26aa68bdaf5_11 e :=
  gap_iff check_b26aa68bdaf5_11 e
example : tests check_b26aa68bdaf5_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第七条（节选）　企业事业单位和其他生产经营者应当遵守法律法规的规定，
规定要求核对
-/
def check_326ad5b7b7fa_7 : Rule := ⟨.provisions, "企业事业单位和其他生产经营者", "遵守", "法律法规的规定", []⟩
theorem rule_326ad5b7b7fa_7 (e : Evidence) :
    review check_326ad5b7b7fa_7 e = .unmet ↔ gap check_326ad5b7b7fa_7 e :=
  gap_iff check_326ad5b7b7fa_7 e
example : tests check_326ad5b7b7fa_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第十九条（节选）　接受委托的第三方，应当遵守生态环境保护法律法规和相关技术标准以及排污企业委托要求，
规定要求核对
-/
def check_326ad5b7b7fa_19 : Rule := ⟨.provisions, "接受委托的第三方，", "遵守", "生态环境保护法律法规和相关技术标准以及排污企业委托要求", []⟩
theorem rule_326ad5b7b7fa_19 (e : Evidence) :
    review check_326ad5b7b7fa_19 e = .unmet ↔ gap check_326ad5b7b7fa_19 e :=
  gap_iff check_326ad5b7b7fa_19 e
example : tests check_326ad5b7b7fa_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第三十条（节选）　新建、改建、扩建镁制品加工项目应当符合城乡建设规划、土地利用规划、环境保护规划和产业发展规划，
规划方案核对
-/
def check_326ad5b7b7fa_30 : Rule := ⟨.planning, "新建、改建、扩建镁制品加工项目", "符合", "城乡建设规划、土地利用规划、环境保护规划和产业发展规划", []⟩
theorem rule_326ad5b7b7fa_30 (e : Evidence) :
    review check_326ad5b7b7fa_30 e = .unmet ↔ gap check_326ad5b7b7fa_30 e :=
  gap_iff check_326ad5b7b7fa_30 e
example : tests check_326ad5b7b7fa_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第九条（节选）　业主应当遵守有关法律、法规以及物业管理规约的规定，
规定要求核对
-/
def check_c3e7ee6c0924_9 : Rule := ⟨.provisions, "业主", "遵守", "有关法律、法规以及物业管理规约的规定", []⟩
theorem rule_c3e7ee6c0924_9 (e : Evidence) :
    review check_c3e7ee6c0924_9 e = .unmet ↔ gap check_c3e7ee6c0924_9 e :=
  gap_iff check_c3e7ee6c0924_9 e
example : tests check_c3e7ee6c0924_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第十八条（节选）　在辽河老街历史文化街区保护范围内从事建设活动，应当符合保护规划的要求，
规划方案核对
-/
def check_02d0249ae2b0_18 : Rule := ⟨.planning, "在辽河老街历史文化街区保护范围内从事建设活动，", "符合", "保护规划的要求", []⟩
theorem rule_02d0249ae2b0_18 (e : Evidence) :
    review check_02d0249ae2b0_18 e = .unmet ↔ gap check_02d0249ae2b0_18 e :=
  gap_iff check_02d0249ae2b0_18 e
example : tests check_02d0249ae2b0_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第十四条（节选）　人工回灌补给地下水，应当符合相关的水质标准，
标准规范核对
-/
def check_eb769f1df913_14 : Rule := ⟨.technical, "人工回灌补给地下水，", "符合", "相关的水质标准", []⟩
theorem rule_eb769f1df913_14 (e : Evidence) :
    review check_eb769f1df913_14 e = .unmet ↔ gap check_eb769f1df913_14 e :=
  gap_iff check_eb769f1df913_14 e
example : tests check_eb769f1df913_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
