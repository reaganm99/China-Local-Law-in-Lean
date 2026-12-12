import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第九条（节选）　编制城市绿地系统规划应当符合国家、自治区有关标准和规范，
规定要求核对
-/
def check_2f3a3e84ee96_9 : Rule := ⟨.provisions, "编制城市绿地系统规划", "符合", "国家、自治区有关标准和规范", []⟩
theorem rule_2f3a3e84ee96_9 (e : Evidence) :
    review check_2f3a3e84ee96_9 e = .unmet ↔ gap check_2f3a3e84ee96_9 e :=
  gap_iff check_2f3a3e84ee96_9 e
example : tests check_2f3a3e84ee96_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第二十五条（节选）　开发利用城市绿地地下空间的，地下空间顶部覆土厚度应当符合国家、自治区有关技术规范，
标准规范核对
-/
def check_2f3a3e84ee96_25 : Rule := ⟨.technical, "开发利用城市绿地地下空间的，地下空间顶部覆土厚度", "符合", "国家、自治区有关技术规范", []⟩
theorem rule_2f3a3e84ee96_25 (e : Evidence) :
    review check_2f3a3e84ee96_25 e = .unmet ↔ gap check_2f3a3e84ee96_25 e :=
  gap_iff check_2f3a3e84ee96_25 e
example : tests check_2f3a3e84ee96_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第四条（节选）　停车场的规划、建设、使用和管理应当遵循科学规划、配套建设、规范使用和有效管理的原则。
并列原则核对
-/
def check_7425016024ba_4 : Rule := ⟨.principles, "停车场的规划、建设、使用和管理", "遵循", "科学规划", ["配套建设", "规范使用和有效管理"]⟩
theorem rule_7425016024ba_4 (e : Evidence) :
    review check_7425016024ba_4 e = .unmet ↔ gap check_7425016024ba_4 e :=
  gap_iff check_7425016024ba_4 e
example : tests check_7425016024ba_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第十一条（节选）　在六堡茶文化核心保护区内从事建设活动，应当符合国土空间规划和保护规划的要求，
规划方案核对
-/
def check_679791455ea8_11 : Rule := ⟨.planning, "在六堡茶文化核心保护区内从事建设活动，", "符合", "国土空间规划和保护规划的要求", []⟩
theorem rule_679791455ea8_11 (e : Evidence) :
    review check_679791455ea8_11 e = .unmet ↔ gap check_679791455ea8_11 e :=
  gap_iff check_679791455ea8_11 e
example : tests check_679791455ea8_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第十三条（节选）　新建、改建和扩建的农贸市场，应当符合农贸市场专项规划和农贸市场建设标准。
标准规范核对
-/
def check_9ea75464c5aa_13 : Rule := ⟨.technical, "新建、改建和扩建的农贸市场，", "符合", "农贸市场专项规划和农贸市场建设标准", []⟩
theorem rule_9ea75464c5aa_13 (e : Evidence) :
    review check_9ea75464c5aa_13 e = .unmet ↔ gap check_9ea75464c5aa_13 e :=
  gap_iff check_9ea75464c5aa_13 e
example : tests check_9ea75464c5aa_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第二十二条（节选）　自产区农民应当遵守农贸市场管理制度，
规定要求核对
-/
def check_9ea75464c5aa_22 : Rule := ⟨.provisions, "自产区农民", "遵守", "农贸市场管理制度", []⟩
theorem rule_9ea75464c5aa_22 (e : Evidence) :
    review check_9ea75464c5aa_22 e = .unmet ↔ gap check_9ea75464c5aa_22 e :=
  gap_iff check_9ea75464c5aa_22 e
example : tests check_9ea75464c5aa_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第二十二条（节选）　城市道路和其他公共场所设置的各种杆、箱、亭、体育健身器械、城市雕塑等设施应当符合城市容貌标准，
标准规范核对
-/
def check_51a243f639ad_22 : Rule := ⟨.technical, "城市道路和其他公共场所设置的各种杆、箱、亭、体育健身器械、城市雕塑等设施", "符合", "城市容貌标准", []⟩
theorem rule_51a243f639ad_22 (e : Evidence) :
    review check_51a243f639ad_22 e = .unmet ↔ gap check_51a243f639ad_22 e :=
  gap_iff check_51a243f639ad_22 e
example : tests check_51a243f639ad_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第二十七条（节选）　户外广告设施应当符合城市容貌标准，
标准规范核对
-/
def check_51a243f639ad_27 : Rule := ⟨.technical, "户外广告设施", "符合", "城市容貌标准", []⟩
theorem rule_51a243f639ad_27 (e : Evidence) :
    review check_51a243f639ad_27 e = .unmet ↔ gap check_51a243f639ad_27 e :=
  gap_iff check_51a243f639ad_27 e
example : tests check_51a243f639ad_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第三十二条（节选）　清扫、收集、运输、处置生活垃圾，应当遵守有关环境保护和环境卫生管理的规定，
规定要求核对
-/
def check_51a243f639ad_32 : Rule := ⟨.provisions, "清扫、收集、运输、处置生活垃圾，", "遵守", "有关环境保护和环境卫生管理的规定", []⟩
theorem rule_51a243f639ad_32 (e : Evidence) :
    review check_51a243f639ad_32 e = .unmet ↔ gap check_51a243f639ad_32 e :=
  gap_iff check_51a243f639ad_32 e
example : tests check_51a243f639ad_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第七条（节选）　从事宝石加工的单位和个人应当遵守生态环境保护有关法律、法规和规章的规定，
规定要求核对
-/
def check_eced47e0f1b6_7 : Rule := ⟨.provisions, "从事宝石加工的单位和个人", "遵守", "生态环境保护有关法律、法规和规章的规定", []⟩
theorem rule_eced47e0f1b6_7 (e : Evidence) :
    review check_eced47e0f1b6_7 e = .unmet ↔ gap check_eced47e0f1b6_7 e :=
  gap_iff check_eced47e0f1b6_7 e
example : tests check_eced47e0f1b6_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第十一条（节选）　宝石加工园区建设应当符合相关规划，
规划方案核对
-/
def check_eced47e0f1b6_11 : Rule := ⟨.planning, "宝石加工园区建设", "符合", "相关规划", []⟩
theorem rule_eced47e0f1b6_11 (e : Evidence) :
    review check_eced47e0f1b6_11 e = .unmet ↔ gap check_eced47e0f1b6_11 e :=
  gap_iff check_eced47e0f1b6_11 e
example : tests check_eced47e0f1b6_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第四条（节选）　藤县狮舞传承发展应当坚持守正创新、开放包容、交流互鉴、合作发展的原则。
并列原则核对
-/
def check_e83b47643908_4 : Rule := ⟨.principles, "藤县狮舞传承发展", "坚持", "守正创新", ["开放包容", "交流互鉴", "合作发展"]⟩
theorem rule_e83b47643908_4 (e : Evidence) :
    review check_e83b47643908_4 e = .unmet ↔ gap check_e83b47643908_4 e :=
  gap_iff check_e83b47643908_4 e
example : tests check_e83b47643908_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
