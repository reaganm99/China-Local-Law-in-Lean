import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第三条（节选）　中心城区山体保护应当坚持保护优先、统筹规划、合理利用、科学修复、损害担责的原则。
并列原则核对
-/
def check_3672ba66ac04_3 : Rule := ⟨.principles, "中心城区山体保护", "坚持", "保护优先", ["统筹规划", "合理利用", "科学修复", "损害担责"]⟩
theorem rule_3672ba66ac04_3 (e : Evidence) :
    review check_3672ba66ac04_3 e = .unmet ↔ gap check_3672ba66ac04_3 e :=
  gap_iff check_3672ba66ac04_3 e
example : tests check_3672ba66ac04_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第十七条（节选）　城市供水用水使用的设备、管材和器具，应当符合国家标准。
标准规范核对
-/
def check_2e50890532d3_17 : Rule := ⟨.technical, "城市供水用水使用的设备、管材和器具，", "符合", "国家标准", []⟩
theorem rule_2e50890532d3_17 (e : Evidence) :
    review check_2e50890532d3_17 e = .unmet ↔ gap check_2e50890532d3_17 e :=
  gap_iff check_2e50890532d3_17 e
example : tests check_2e50890532d3_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第四条（节选）　公共交通应当坚持统筹规划、优先发展、安全便民、绿色环保、经济快捷的原则，
并列原则核对
-/
def check_85417078c8b3_4 : Rule := ⟨.principles, "公共交通", "坚持", "统筹规划", ["优先发展", "安全便民", "绿色环保", "经济快捷"]⟩
theorem rule_85417078c8b3_4 (e : Evidence) :
    review check_85417078c8b3_4 e = .unmet ↔ gap check_85417078c8b3_4 e :=
  gap_iff check_85417078c8b3_4 e
example : tests check_85417078c8b3_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第十五条（节选）　在城市公共交通设施设置广告，应当符合广告、市容和环境卫生以及车辆管理等方面的法律、法规、规章的规定。
规定要求核对
-/
def check_85417078c8b3_15 : Rule := ⟨.provisions, "在城市公共交通设施设置广告，", "符合", "广告、市容和环境卫生以及车辆管理等方面的法律、法规、规章的规定", []⟩
theorem rule_85417078c8b3_15 (e : Evidence) :
    review check_85417078c8b3_15 e = .unmet ↔ gap check_85417078c8b3_15 e :=
  gap_iff check_85417078c8b3_15 e
example : tests check_85417078c8b3_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第十条（节选）　设在城市道路路面和两侧的各类公共设施，应当符合城市规划要求和城市容貌标准。
标准规范核对
-/
def check_706c2240a204_10 : Rule := ⟨.technical, "设在城市道路路面和两侧的各类公共设施，", "符合", "城市规划要求和城市容貌标准", []⟩
theorem rule_706c2240a204_10 (e : Evidence) :
    review check_706c2240a204_10 e = .unmet ↔ gap check_706c2240a204_10 e :=
  gap_iff check_706c2240a204_10 e
example : tests check_706c2240a204_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第十六条（节选）　绿地养护应当符合城市绿化养护技术规范和标准。
标准规范核对
-/
def check_ccc165c7283c_16 : Rule := ⟨.technical, "绿地养护", "符合", "城市绿化养护技术规范和标准", []⟩
theorem rule_ccc165c7283c_16 (e : Evidence) :
    review check_ccc165c7283c_16 e = .unmet ↔ gap check_ccc165c7283c_16 e :=
  gap_iff check_ccc165c7283c_16 e
example : tests check_ccc165c7283c_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第六条（节选）　城市规划区内的土地利用和各项建设必须符合城市规划，
规划方案核对
-/
def check_2665932de1b0_6 : Rule := ⟨.planning, "城市规划区内的土地利用和各项建设", "符合", "城市规划", []⟩
theorem rule_2665932de1b0_6 (e : Evidence) :
    review check_2665932de1b0_6 e = .unmet ↔ gap check_2665932de1b0_6 e :=
  gap_iff check_2665932de1b0_6 e
example : tests check_2665932de1b0_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第二十一条（节选）　城市新区开发和旧区改建必须坚持统一规划、合理布局、因地制宜、综合开发、配套建设的原则。
并列原则核对
-/
def check_2665932de1b0_21 : Rule := ⟨.principles, "城市新区开发和旧区改建", "坚持", "统一规划", ["合理布局", "因地制宜", "综合开发", "配套建设"]⟩
theorem rule_2665932de1b0_21 (e : Evidence) :
    review check_2665932de1b0_21 e = .unmet ↔ gap check_2665932de1b0_21 e :=
  gap_iff check_2665932de1b0_21 e
example : tests check_2665932de1b0_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第十一条（节选）　市政设施的勘察、设计、施工、监理，应当符合国家有关技术规范和标准，
标准规范核对
-/
def check_e302e78354fc_11 : Rule := ⟨.technical, "市政设施的勘察、设计、施工、监理，", "符合", "国家有关技术规范和标准", []⟩
theorem rule_e302e78354fc_11 (e : Evidence) :
    review check_e302e78354fc_11 e = .unmet ↔ gap check_e302e78354fc_11 e :=
  gap_iff check_e302e78354fc_11 e
example : tests check_e302e78354fc_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第三十条（节选）　新建、改建、扩建的城市道路照明设施，应当符合有关设计安装规程，
标准规范核对
-/
def check_e302e78354fc_30 : Rule := ⟨.technical, "新建、改建、扩建的城市道路照明设施，", "符合", "有关设计安装规程", []⟩
theorem rule_e302e78354fc_30 (e : Evidence) :
    review check_e302e78354fc_30 e = .unmet ↔ gap check_e302e78354fc_30 e :=
  gap_iff check_e302e78354fc_30 e
example : tests check_e302e78354fc_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第十条（节选）　枫树的保护管理应当遵守《中华人民共和国森林法》有关规定。
规定要求核对
-/
def check_3a9ad7149e42_10 : Rule := ⟨.provisions, "枫树的保护管理", "遵守", "《中华人民共和国森林法》有关规定", []⟩
theorem rule_3a9ad7149e42_10 (e : Evidence) :
    review check_3a9ad7149e42_10 e = .unmet ↔ gap check_3a9ad7149e42_10 e :=
  gap_iff check_3a9ad7149e42_10 e
example : tests check_3a9ad7149e42_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第五条（节选）　殡葬活动及其管理工作应当遵循节俭、文明、保护环境和节约用地的原则。
并列原则核对
-/
def check_8e4aec44149c_5 : Rule := ⟨.principles, "殡葬活动及其管理工作", "遵循", "节俭", ["文明", "保护环境和节约用地"]⟩
theorem rule_8e4aec44149c_5 (e : Evidence) :
    review check_8e4aec44149c_5 e = .unmet ↔ gap check_8e4aec44149c_5 e :=
  gap_iff check_8e4aec44149c_5 e
example : tests check_8e4aec44149c_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第十七条（节选）　各类建(构)筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
规定要求核对
-/
def check_85c3ef75d930_17 : Rule := ⟨.provisions, "各类建(构)筑物、场所和设施安装雷电防护装置", "符合", "国家有关防雷标准的规定", []⟩
theorem rule_85c3ef75d930_17 (e : Evidence) :
    review check_85c3ef75d930_17 e = .unmet ↔ gap check_85c3ef75d930_17 e :=
  gap_iff check_85c3ef75d930_17 e
example : tests check_85c3ef75d930_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第三条（节选）　水利工程管理应当坚持统一规划、分级管理、综合利用、安全运行、多元投资的原则。
并列原则核对
-/
def check_7c9f19a6f197_3 : Rule := ⟨.principles, "水利工程管理", "坚持", "统一规划", ["分级管理", "综合利用", "安全运行", "多元投资"]⟩
theorem rule_7c9f19a6f197_3 (e : Evidence) :
    review check_7c9f19a6f197_3 e = .unmet ↔ gap check_7c9f19a6f197_3 e :=
  gap_iff check_7c9f19a6f197_3 e
example : tests check_7c9f19a6f197_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第七条（节选）　新建、改建、扩建水利工程，应当符合国土空间规划、流域综合规划和生态保护规划，
规划方案核对
-/
def check_7c9f19a6f197_7 : Rule := ⟨.planning, "新建、改建、扩建水利工程，", "符合", "国土空间规划、流域综合规划和生态保护规划", []⟩
theorem rule_7c9f19a6f197_7 (e : Evidence) :
    review check_7c9f19a6f197_7 e = .unmet ↔ gap check_7c9f19a6f197_7 e :=
  gap_iff check_7c9f19a6f197_7 e
example : tests check_7c9f19a6f197_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第十四条（节选）　新建、扩建、改建有水污染物排放的项目，应当遵守国家有关建设项目环境保护管理的规定。
规定要求核对
-/
def check_cc71a3922a2c_14 : Rule := ⟨.provisions, "新建、扩建、改建有水污染物排放的项目，", "遵守", "国家有关建设项目环境保护管理的规定", []⟩
theorem rule_cc71a3922a2c_14 (e : Evidence) :
    review check_cc71a3922a2c_14 e = .unmet ↔ gap check_cc71a3922a2c_14 e :=
  gap_iff check_cc71a3922a2c_14 e
example : tests check_cc71a3922a2c_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第二十二条（节选）　推动绿色建筑发展和建造方式创新，城镇新建建筑应当遵守国家有关规定，
规定要求核对
-/
def check_bc8565d3c73d_22 : Rule := ⟨.provisions, "推动绿色建筑发展和建造方式创新，城镇新建建筑", "遵守", "国家有关规定", []⟩
theorem rule_bc8565d3c73d_22 (e : Evidence) :
    review check_bc8565d3c73d_22 e = .unmet ↔ gap check_bc8565d3c73d_22 e :=
  gap_iff check_bc8565d3c73d_22 e
example : tests check_bc8565d3c73d_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第五条（节选）　绿色矿山建设应当执行国家、省相关行业标准。
标准规范核对
-/
def check_04824f619835_5 : Rule := ⟨.technical, "绿色矿山建设", "执行", "国家、省相关行业标准", []⟩
theorem rule_04824f619835_5 (e : Evidence) :
    review check_04824f619835_5 e = .unmet ↔ gap check_04824f619835_5 e :=
  gap_iff check_04824f619835_5 e
example : tests check_04824f619835_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第二十四条（节选）　矿山生态环境修复治理活动，应当遵守相关国家标准和行业标准。
标准规范核对
-/
def check_04824f619835_24 : Rule := ⟨.technical, "矿山生态环境修复治理活动，", "遵守", "相关国家标准和行业标准", []⟩
theorem rule_04824f619835_24 (e : Evidence) :
    review check_04824f619835_24 e = .unmet ↔ gap check_04824f619835_24 e :=
  gap_iff check_04824f619835_24 e
example : tests check_04824f619835_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第十条（节选）　修订环城森林公园总体规划，应当符合城乡规划法律法规的有关规定。
规定要求核对
-/
def check_98ce71ba8d75_10 : Rule := ⟨.provisions, "修订环城森林公园总体规划，", "符合", "城乡规划法律法规的有关规定", []⟩
theorem rule_98ce71ba8d75_10 (e : Evidence) :
    review check_98ce71ba8d75_10 e = .unmet ↔ gap check_98ce71ba8d75_10 e :=
  gap_iff check_98ce71ba8d75_10 e
example : tests check_98ce71ba8d75_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
