import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第十七条（节选）　学校教育教学设施设备应当符合国家和省相关质量标准和选材要求。
规定要求核对
-/
def check_823bd5d3c5d8_17 : Rule := ⟨.provisions, "学校教育教学设施设备", "符合", "国家和省相关质量标准和选材要求", []⟩
theorem rule_823bd5d3c5d8_17 (e : Evidence) :
    review check_823bd5d3c5d8_17 e = .unmet ↔ gap check_823bd5d3c5d8_17 e :=
  gap_iff check_823bd5d3c5d8_17 e
example : tests check_823bd5d3c5d8_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第二十条（节选）　产品及其包装上的标识应当符合法律、法规的规定。
规定要求核对
-/
def check_c211ec5f449d_20 : Rule := ⟨.provisions, "产品及其包装上的标识", "符合", "法律、法规的规定", []⟩
theorem rule_c211ec5f449d_20 (e : Evidence) :
    review check_c211ec5f449d_20 e = .unmet ↔ gap check_c211ec5f449d_20 e :=
  gap_iff check_c211ec5f449d_20 e
example : tests check_c211ec5f449d_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第十七条（节选）　在履行代表职责期间，应当遵守企业的各项劳动纪律和规章制度，
规定要求核对
-/
def check_6678eb062d16_17 : Rule := ⟨.provisions, "在履行代表职责期间，", "遵守", "企业的各项劳动纪律和规章制度", []⟩
theorem rule_6678eb062d16_17 (e : Evidence) :
    review check_6678eb062d16_17 e = .unmet ↔ gap check_6678eb062d16_17 e :=
  gap_iff check_6678eb062d16_17 e
example : tests check_6678eb062d16_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第三条（节选）　低空经济发展应当遵循统筹发展、因地制宜、安全有序、创新驱动、绿色低碳的原则。
并列原则核对
-/
def check_87fabaf35add_3 : Rule := ⟨.principles, "低空经济发展", "遵循", "统筹发展", ["因地制宜", "安全有序", "创新驱动", "绿色低碳"]⟩
theorem rule_87fabaf35add_3 (e : Evidence) :
    review check_87fabaf35add_3 e = .unmet ↔ gap check_87fabaf35add_3 e :=
  gap_iff check_87fabaf35add_3 e
example : tests check_87fabaf35add_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第九条（节选）　从事体育类校外培训的经营者，应当遵守国家和省有关规定。
规定要求核对
-/
def check_5ca36d02107e_9 : Rule := ⟨.provisions, "从事体育类校外培训的经营者，", "遵守", "国家和省有关规定", []⟩
theorem rule_5ca36d02107e_9 (e : Evidence) :
    review check_5ca36d02107e_9 e = .unmet ↔ gap check_5ca36d02107e_9 e :=
  gap_iff check_5ca36d02107e_9 e
example : tests check_5ca36d02107e_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第三条（节选）　供水应当遵循统一规划、保障供水、确保安全、厉行节约、综合利用的原则。
并列原则核对
-/
def check_6c0c2b241c1d_3 : Rule := ⟨.principles, "供水", "遵循", "统一规划", ["保障供水", "确保安全", "厉行节约", "综合利用"]⟩
theorem rule_6c0c2b241c1d_3 (e : Evidence) :
    review check_6c0c2b241c1d_3 e = .unmet ↔ gap check_6c0c2b241c1d_3 e :=
  gap_iff check_6c0c2b241c1d_3 e
example : tests check_6c0c2b241c1d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第十一条（节选）　新建、改建、扩建供水和节约用水工程项目，应当符合供水专项规划和城市节约用水专项规划。
规划方案核对
-/
def check_6c0c2b241c1d_11 : Rule := ⟨.planning, "新建、改建、扩建供水和节约用水工程项目，", "符合", "供水专项规划和城市节约用水专项规划", []⟩
theorem rule_6c0c2b241c1d_11 (e : Evidence) :
    review check_6c0c2b241c1d_11 e = .unmet ↔ gap check_6c0c2b241c1d_11 e :=
  gap_iff check_6c0c2b241c1d_11 e
example : tests check_6c0c2b241c1d_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第二十五条（节选）　公共供水管道与建筑物之间的安全距离应当符合国家、省、市有关技术规范的要求。
规定要求核对
-/
def check_6c0c2b241c1d_25 : Rule := ⟨.provisions, "公共供水管道与建筑物之间的安全距离", "符合", "国家、省、市有关技术规范的要求", []⟩
theorem rule_6c0c2b241c1d_25 (e : Evidence) :
    review check_6c0c2b241c1d_25 e = .unmet ↔ gap check_6c0c2b241c1d_25 e :=
  gap_iff check_6c0c2b241c1d_25 e
example : tests check_6c0c2b241c1d_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第三条（节选）　公共交通事业发展应当坚持政府主导、统筹规划、城乡一体、智能环保、安全便捷的原则。
并列原则核对
-/
def check_2d1b19d5a5cd_3 : Rule := ⟨.principles, "公共交通事业发展", "坚持", "政府主导", ["统筹规划", "城乡一体", "智能环保", "安全便捷"]⟩
theorem rule_2d1b19d5a5cd_3 (e : Evidence) :
    review check_2d1b19d5a5cd_3 e = .unmet ↔ gap check_2d1b19d5a5cd_3 e :=
  gap_iff check_2d1b19d5a5cd_3 e
example : tests check_2d1b19d5a5cd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第九条（节选）　编制公共交通规划应当遵循科学合理、适度超前的原则，
并列原则核对
-/
def check_2d1b19d5a5cd_9 : Rule := ⟨.principles, "编制公共交通规划", "遵循", "科学合理", ["适度超前"]⟩
theorem rule_2d1b19d5a5cd_9 (e : Evidence) :
    review check_2d1b19d5a5cd_9 e = .unmet ↔ gap check_2d1b19d5a5cd_9 e :=
  gap_iff check_2d1b19d5a5cd_9 e
example : tests check_2d1b19d5a5cd_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第二十条（节选）　公共汽车线路设置应当符合公共交通规划，
规划方案核对
-/
def check_2d1b19d5a5cd_20 : Rule := ⟨.planning, "公共汽车线路设置", "符合", "公共交通规划", []⟩
theorem rule_2d1b19d5a5cd_20 (e : Evidence) :
    review check_2d1b19d5a5cd_20 e = .unmet ↔ gap check_2d1b19d5a5cd_20 e :=
  gap_iff check_2d1b19d5a5cd_20 e
example : tests check_2d1b19d5a5cd_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第四十一条（节选）　在公路、公路用地、公路建筑控制区范围内设置的各类管道、线缆、检查井等设施，应当符合公路管理有关规定和公路工程技术规范，
标准规范核对
-/
def check_583625fa1c80_41 : Rule := ⟨.technical, "在公路、公路用地、公路建筑控制区范围内设置的各类管道、线缆、检查井等设施，", "符合", "公路管理有关规定和公路工程技术规范", []⟩
theorem rule_583625fa1c80_41 (e : Evidence) :
    review check_583625fa1c80_41 e = .unmet ↔ gap check_583625fa1c80_41 e :=
  gap_iff check_583625fa1c80_41 e
example : tests check_583625fa1c80_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第五条（节选）　出租汽车行业应当坚持统一管理、协调发展、总量控制、公平竞争的原则，
并列原则核对
-/
def check_75b813b18933_5 : Rule := ⟨.principles, "出租汽车行业", "坚持", "统一管理", ["协调发展", "总量控制", "公平竞争"]⟩
theorem rule_75b813b18933_5 (e : Evidence) :
    review check_75b813b18933_5 e = .unmet ↔ gap check_75b813b18933_5 e :=
  gap_iff check_75b813b18933_5 e
example : tests check_75b813b18933_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第十三条（节选）　发展规划、区域规划的内容应当符合《江苏省发展规划条例》有关规定；
规定要求核对
-/
def check_f20523b276f8_13 : Rule := ⟨.provisions, "发展规划、区域规划的内容", "符合", "《江苏省发展规划条例》有关规定", []⟩
theorem rule_f20523b276f8_13 (e : Evidence) :
    review check_f20523b276f8_13 e = .unmet ↔ gap check_f20523b276f8_13 e :=
  gap_iff check_f20523b276f8_13 e
example : tests check_f20523b276f8_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第三十二条（节选）　地名汉字书写应当符合国家语言文字管理机构公布的汉字规范，
规定要求核对
-/
def check_38bfce2b8504_32 : Rule := ⟨.provisions, "地名汉字书写", "符合", "国家语言文字管理机构公布的汉字规范", []⟩
theorem rule_38bfce2b8504_32 (e : Evidence) :
    review check_38bfce2b8504_32 e = .unmet ↔ gap check_38bfce2b8504_32 e :=
  gap_iff check_38bfce2b8504_32 e
example : tests check_38bfce2b8504_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第四十四条（节选）　地名标志制作样式、规格应当符合国家标准。
标准规范核对
-/
def check_38bfce2b8504_44 : Rule := ⟨.technical, "地名标志制作样式、规格", "符合", "国家标准", []⟩
theorem rule_38bfce2b8504_44 (e : Evidence) :
    review check_38bfce2b8504_44 e = .unmet ↔ gap check_38bfce2b8504_44 e :=
  gap_iff check_38bfce2b8504_44 e
example : tests check_38bfce2b8504_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第三条（节选）　宜兴紫砂保护工作应当坚持统筹推进、保护优先、合理利用、传承创新的原则。
并列原则核对
-/
def check_922c826c40d6_3 : Rule := ⟨.principles, "宜兴紫砂保护工作", "坚持", "统筹推进", ["保护优先", "合理利用", "传承创新"]⟩
theorem rule_922c826c40d6_3 (e : Evidence) :
    review check_922c826c40d6_3 e = .unmet ↔ gap check_922c826c40d6_3 e :=
  gap_iff check_922c826c40d6_3 e
example : tests check_922c826c40d6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第四十一条（节选）　养老服务设施用水、用电、用气应当执行居民生活类价格标准。
标准规范核对
-/
def check_61d4f2868fa2_41 : Rule := ⟨.technical, "养老服务设施用水、用电、用气", "执行", "居民生活类价格标准", []⟩
theorem rule_61d4f2868fa2_41 (e : Evidence) :
    review check_61d4f2868fa2_41 e = .unmet ↔ gap check_61d4f2868fa2_41 e :=
  gap_iff check_61d4f2868fa2_41 e
example : tests check_61d4f2868fa2_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第十三条（节选）　各类建（构）筑物、公共设施、施工工地和居住区等容貌应当符合相关法律、法规和规章规定，
规定要求核对
-/
def check_c19bf90261c5_13 : Rule := ⟨.provisions, "各类建（构）筑物、公共设施、施工工地和居住区等容貌", "符合", "相关法律、法规和规章规定", []⟩
theorem rule_c19bf90261c5_13 (e : Evidence) :
    review check_c19bf90261c5_13 e = .unmet ↔ gap check_c19bf90261c5_13 e :=
  gap_iff check_c19bf90261c5_13 e
example : tests check_c19bf90261c5_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第十五条（节选）　经营者应当遵守摊点、疏导点的市容环卫管理要求。
规定要求核对
-/
def check_c19bf90261c5_15 : Rule := ⟨.provisions, "经营者", "遵守", "摊点、疏导点的市容环卫管理要求", []⟩
theorem rule_c19bf90261c5_15 (e : Evidence) :
    review check_c19bf90261c5_15 e = .unmet ↔ gap check_c19bf90261c5_15 e :=
  gap_iff check_c19bf90261c5_15 e
example : tests check_c19bf90261c5_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第二十四条（节选）　设置户外广告设施，应当符合相关专项规划，
规划方案核对
-/
def check_c19bf90261c5_24 : Rule := ⟨.planning, "设置户外广告设施，", "符合", "相关专项规划", []⟩
theorem rule_c19bf90261c5_24 (e : Evidence) :
    review check_c19bf90261c5_24 e = .unmet ↔ gap check_c19bf90261c5_24 e :=
  gap_iff check_c19bf90261c5_24 e
example : tests check_c19bf90261c5_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第十一条（节选）　建设建筑垃圾处理设施和场所，应当遵守环境污染防治、消防、安全生产、市容环境卫生管理等法律、法规的规定。
规定要求核对
-/
def check_48608b8dc31b_11 : Rule := ⟨.provisions, "建设建筑垃圾处理设施和场所，", "遵守", "环境污染防治、消防、安全生产、市容环境卫生管理等法律、法规的规定", []⟩
theorem rule_48608b8dc31b_11 (e : Evidence) :
    review check_48608b8dc31b_11 e = .unmet ↔ gap check_48608b8dc31b_11 e :=
  gap_iff check_48608b8dc31b_11 e
example : tests check_48608b8dc31b_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第二十九条（节选）　建筑垃圾资源化利用企业生产的资源化利用产品应当符合相应产品质量标准，
标准规范核对
-/
def check_48608b8dc31b_29 : Rule := ⟨.technical, "建筑垃圾资源化利用企业生产的资源化利用产品", "符合", "相应产品质量标准", []⟩
theorem rule_48608b8dc31b_29 (e : Evidence) :
    review check_48608b8dc31b_29 e = .unmet ↔ gap check_48608b8dc31b_29 e :=
  gap_iff check_48608b8dc31b_29 e
example : tests check_48608b8dc31b_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第十二条（节选）　新建、改建、扩建旅游项目和旅游设施，应当符合旅游发展规划和专项规划，
规划方案核对
-/
def check_f83dc4fde213_12 : Rule := ⟨.planning, "新建、改建、扩建旅游项目和旅游设施，", "符合", "旅游发展规划和专项规划", []⟩
theorem rule_f83dc4fde213_12 (e : Evidence) :
    review check_f83dc4fde213_12 e = .unmet ↔ gap check_f83dc4fde213_12 e :=
  gap_iff check_f83dc4fde213_12 e
example : tests check_f83dc4fde213_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第十四条（节选）　排放水污染物，应当符合国家和地方规定的水污染物排放标准、重点水污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求。
规定要求核对
-/
def check_163d6b0a7b41_14 : Rule := ⟨.provisions, "排放水污染物，", "符合", "国家和地方规定的水污染物排放标准、重点水污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求", []⟩
theorem rule_163d6b0a7b41_14 (e : Evidence) :
    review check_163d6b0a7b41_14 e = .unmet ↔ gap check_163d6b0a7b41_14 e :=
  gap_iff check_163d6b0a7b41_14 e
example : tests check_163d6b0a7b41_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第十四条（节选）　河道治理应当符合河道专项规划，
规划方案核对
-/
def check_5aba2b9d4b26_14 : Rule := ⟨.planning, "河道治理", "符合", "河道专项规划", []⟩
theorem rule_5aba2b9d4b26_14 (e : Evidence) :
    review check_5aba2b9d4b26_14 e = .unmet ↔ gap check_5aba2b9d4b26_14 e :=
  gap_iff check_5aba2b9d4b26_14 e
example : tests check_5aba2b9d4b26_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第三十五条（节选）　确需在河道管理范围内新建、改建、扩建跨河、穿河、穿堤、临河的建筑物、构筑物等工程设施，应当符合防洪标准、河道保护规划、航运要求和相关技术要求，
标准规范核对
-/
def check_5aba2b9d4b26_35 : Rule := ⟨.technical, "确需在河道管理范围内新建、改建、扩建跨河、穿河、穿堤、临河的建筑物、构筑物等工程设施，", "符合", "防洪标准、河道保护规划、航运要求和相关技术要求", []⟩
theorem rule_5aba2b9d4b26_35 (e : Evidence) :
    review check_5aba2b9d4b26_35 e = .unmet ↔ gap check_5aba2b9d4b26_35 e :=
  gap_iff check_5aba2b9d4b26_35 e
example : tests check_5aba2b9d4b26_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第三十七条（节选）　新建、改建、扩建桥梁、码头等设施，应当符合河道专项规划、防洪标准和相关技术要求，
标准规范核对
-/
def check_5aba2b9d4b26_37 : Rule := ⟨.technical, "新建、改建、扩建桥梁、码头等设施，", "符合", "河道专项规划、防洪标准和相关技术要求", []⟩
theorem rule_5aba2b9d4b26_37 (e : Evidence) :
    review check_5aba2b9d4b26_37 e = .unmet ↔ gap check_5aba2b9d4b26_37 e :=
  gap_iff check_5aba2b9d4b26_37 e
example : tests check_5aba2b9d4b26_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第四十二条（节选）　鼓励、支持开展涉水旅游、涉水运动、涉水休闲等开发利用活动，相关活动应当符合河道保护规划，
规划方案核对
-/
def check_5aba2b9d4b26_42 : Rule := ⟨.planning, "鼓励、支持开展涉水旅游、涉水运动、涉水休闲等开发利用活动，相关活动", "符合", "河道保护规划", []⟩
theorem rule_5aba2b9d4b26_42 (e : Evidence) :
    review check_5aba2b9d4b26_42 e = .unmet ↔ gap check_5aba2b9d4b26_42 e :=
  gap_iff check_5aba2b9d4b26_42 e
example : tests check_5aba2b9d4b26_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第四十三条（节选）　自然资源规划、农业农村、市政园林等部门在河道管理范围内划定用于种植、养殖的区域，应当符合河道专项规划和水（环境）功能区划的要求，
规定要求核对
-/
def check_5aba2b9d4b26_43 : Rule := ⟨.provisions, "自然资源规划、农业农村、市政园林等部门在河道管理范围内划定用于种植、养殖的区域，", "符合", "河道专项规划和水（环境）功能区划的要求", []⟩
theorem rule_5aba2b9d4b26_43 (e : Evidence) :
    review check_5aba2b9d4b26_43 e = .unmet ↔ gap check_5aba2b9d4b26_43 e :=
  gap_iff check_5aba2b9d4b26_43 e
example : tests check_5aba2b9d4b26_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第四十四条（节选）　在河道管理范围内采砂取土，应当符合河道专项规划，
规划方案核对
-/
def check_5aba2b9d4b26_44 : Rule := ⟨.planning, "在河道管理范围内采砂取土，", "符合", "河道专项规划", []⟩
theorem rule_5aba2b9d4b26_44 (e : Evidence) :
    review check_5aba2b9d4b26_44 e = .unmet ↔ gap check_5aba2b9d4b26_44 e :=
  gap_iff check_5aba2b9d4b26_44 e
example : tests check_5aba2b9d4b26_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第十条（节选）　不动产测绘应当执行国家有关测量规范和技术标准，
标准规范核对
-/
def check_e4502911af3b_10 : Rule := ⟨.technical, "不动产测绘", "执行", "国家有关测量规范和技术标准", []⟩
theorem rule_e4502911af3b_10 (e : Evidence) :
    review check_e4502911af3b_10 e = .unmet ↔ gap check_e4502911af3b_10 e :=
  gap_iff check_e4502911af3b_10 e
example : tests check_e4502911af3b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第二十九条（节选）　已经投入使用的住宅区加装电动汽车充电设施，应当符合国家和省的消防安全要求。
规定要求核对
-/
def check_93335003cc38_29 : Rule := ⟨.provisions, "已经投入使用的住宅区加装电动汽车充电设施，", "符合", "国家和省的消防安全要求", []⟩
theorem rule_93335003cc38_29 (e : Evidence) :
    review check_93335003cc38_29 e = .unmet ↔ gap check_93335003cc38_29 e :=
  gap_iff check_93335003cc38_29 e
example : tests check_93335003cc38_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第三十条（节选）　电器产品的安装、使用及其线路的设计、敷设、维护保养、检测，应当符合消防技术标准和有关管理规定。
规定要求核对
-/
def check_93335003cc38_30 : Rule := ⟨.provisions, "电器产品的安装、使用及其线路的设计、敷设、维护保养、检测，", "符合", "消防技术标准和有关管理规定", []⟩
theorem rule_93335003cc38_30 (e : Evidence) :
    review check_93335003cc38_30 e = .unmet ↔ gap check_93335003cc38_30 e :=
  gap_iff check_93335003cc38_30 e
example : tests check_93335003cc38_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第四十四条（节选）　国家综合性消防救援队伍人员、政府和单位专职消防队队员的职业健康保障，应当符合国家和省有关标准。
标准规范核对
-/
def check_93335003cc38_44 : Rule := ⟨.technical, "国家综合性消防救援队伍人员、政府和单位专职消防队队员的职业健康保障，", "符合", "国家和省有关标准", []⟩
theorem rule_93335003cc38_44 (e : Evidence) :
    review check_93335003cc38_44 e = .unmet ↔ gap check_93335003cc38_44 e :=
  gap_iff check_93335003cc38_44 e
example : tests check_93335003cc38_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第二十六条（节选）　湿地修复应当符合国家和地方有关湿地保护的标准和技术规范。
标准规范核对
-/
def check_11af47361a40_26 : Rule := ⟨.technical, "湿地修复", "符合", "国家和地方有关湿地保护的标准和技术规范", []⟩
theorem rule_11af47361a40_26 (e : Evidence) :
    review check_11af47361a40_26 e = .unmet ↔ gap check_11af47361a40_26 e :=
  gap_iff check_11af47361a40_26 e
example : tests check_11af47361a40_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第三条（节选）　燃气工作应当遵循统筹规划、保障安全、确保供应、规范服务、节能环保、智能高效的原则。
并列原则核对
-/
def check_4034f05c8b82_3 : Rule := ⟨.principles, "燃气工作", "遵循", "统筹规划", ["保障安全", "确保供应", "规范服务", "节能环保", "智能高效"]⟩
theorem rule_4034f05c8b82_3 (e : Evidence) :
    review check_4034f05c8b82_3 e = .unmet ↔ gap check_4034f05c8b82_3 e :=
  gap_iff check_4034f05c8b82_3 e
example : tests check_4034f05c8b82_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第十四条（节选）　燃气工程的勘察、设计、施工、监理和设备、材料的选用，应当执行国家和省有关标准和规范。
规定要求核对
-/
def check_4034f05c8b82_14 : Rule := ⟨.provisions, "燃气工程的勘察、设计、施工、监理和设备、材料的选用，", "执行", "国家和省有关标准和规范", []⟩
theorem rule_4034f05c8b82_14 (e : Evidence) :
    review check_4034f05c8b82_14 e = .unmet ↔ gap check_4034f05c8b82_14 e :=
  gap_iff check_4034f05c8b82_14 e
example : tests check_4034f05c8b82_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第二十八条（节选）　医疗机构应当遵循科学、合理的原则，
并列原则核对
-/
def check_9dd445fd9ce9_28 : Rule := ⟨.principles, "医疗机构", "遵循", "科学", ["合理"]⟩
theorem rule_9dd445fd9ce9_28 (e : Evidence) :
    review check_9dd445fd9ce9_28 e = .unmet ↔ gap check_9dd445fd9ce9_28 e :=
  gap_iff check_9dd445fd9ce9_28 e
example : tests check_9dd445fd9ce9_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第五条（节选）　电梯生产、使用、维护保养单位和检验、检测机构从事相应活动应当符合法律、法规以及安全技术规范、标准的要求，
规定要求核对
-/
def check_899c1a097606_5 : Rule := ⟨.provisions, "电梯生产、使用、维护保养单位和检验、检测机构从事相应活动", "符合", "法律、法规以及安全技术规范、标准的要求", []⟩
theorem rule_899c1a097606_5 (e : Evidence) :
    review check_899c1a097606_5 e = .unmet ↔ gap check_899c1a097606_5 e :=
  gap_iff check_899c1a097606_5 e
example : tests check_899c1a097606_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第二十条（节选）　支持有条件的既有住宅增设电梯，增设的电梯应当满足电梯安全管理要求。
规定要求核对
-/
def check_899c1a097606_20 : Rule := ⟨.provisions, "支持有条件的既有住宅增设电梯，增设的电梯", "满足", "电梯安全管理要求", []⟩
theorem rule_899c1a097606_20 (e : Evidence) :
    review check_899c1a097606_20 e = .unmet ↔ gap check_899c1a097606_20 e :=
  gap_iff check_899c1a097606_20 e
example : tests check_899c1a097606_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第二十一条（节选）　精神障碍的诊断与治疗应当遵循维护患者合法权益、尊重患者人格尊严的原则，
并列原则核对
-/
def check_e19c0cc1029a_21 : Rule := ⟨.principles, "精神障碍的诊断与治疗", "遵循", "维护患者合法权益", ["尊重患者人格尊严"]⟩
theorem rule_e19c0cc1029a_21 (e : Evidence) :
    review check_e19c0cc1029a_21 e = .unmet ↔ gap check_e19c0cc1029a_21 e :=
  gap_iff check_e19c0cc1029a_21 e
example : tests check_e19c0cc1029a_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第三条（节选）　蠡湖景区各项工作应当坚持科学规划、统一管理、严格保护、合理开发、永续利用的原则，
并列原则核对
-/
def check_1c39d13e45bf_3 : Rule := ⟨.principles, "蠡湖景区各项工作", "坚持", "科学规划", ["统一管理", "严格保护", "合理开发", "永续利用"]⟩
theorem rule_1c39d13e45bf_3 (e : Evidence) :
    review check_1c39d13e45bf_3 e = .unmet ↔ gap check_1c39d13e45bf_3 e :=
  gap_iff check_1c39d13e45bf_3 e
example : tests check_1c39d13e45bf_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第四十一条（节选）　智能网联汽车道路测试与示范应用主体投保机动车交通事故责任强制保险和商业保险，应当符合国家有关规定。
规定要求核对
-/
def check_1449a441bb63_41 : Rule := ⟨.provisions, "智能网联汽车道路测试与示范应用主体投保机动车交通事故责任强制保险和商业保险，", "符合", "国家有关规定", []⟩
theorem rule_1449a441bb63_41 (e : Evidence) :
    review check_1449a441bb63_41 e = .unmet ↔ gap check_1449a441bb63_41 e :=
  gap_iff check_1449a441bb63_41 e
example : tests check_1449a441bb63_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
