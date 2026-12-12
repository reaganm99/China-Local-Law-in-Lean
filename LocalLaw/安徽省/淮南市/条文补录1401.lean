import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第六条（节选）　中小学校、幼儿园规划建设应当遵循城乡统筹、统一规划、合理布局、优化资源、方便就学、配套建设的原则。
并列原则核对
-/
def check_1ac784f9fbd1_6 : Rule := ⟨.principles, "中小学校、幼儿园规划建设", "遵循", "城乡统筹", ["统一规划", "合理布局", "优化资源", "方便就学", "配套建设"]⟩
theorem rule_1ac784f9fbd1_6 (e : Evidence) :
    review check_1ac784f9fbd1_6 e = .unmet ↔ gap check_1ac784f9fbd1_6 e :=
  gap_iff check_1ac784f9fbd1_6 e
example : tests check_1ac784f9fbd1_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第八条（节选）　中小学校、幼儿园的用地面积和建设规模应当符合国家和省规定的标准。
标准规范核对
-/
def check_1ac784f9fbd1_8 : Rule := ⟨.technical, "中小学校、幼儿园的用地面积和建设规模", "符合", "国家和省规定的标准", []⟩
theorem rule_1ac784f9fbd1_8 (e : Evidence) :
    review check_1ac784f9fbd1_8 e = .unmet ↔ gap check_1ac784f9fbd1_8 e :=
  gap_iff check_1ac784f9fbd1_8 e
example : tests check_1ac784f9fbd1_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第十条（节选）　中小学校、幼儿园用地周边地区的规划建设，应当符合国家有关规定，
规定要求核对
-/
def check_1ac784f9fbd1_10 : Rule := ⟨.provisions, "中小学校、幼儿园用地周边地区的规划建设，", "符合", "国家有关规定", []⟩
theorem rule_1ac784f9fbd1_10 (e : Evidence) :
    review check_1ac784f9fbd1_10 e = .unmet ↔ gap check_1ac784f9fbd1_10 e :=
  gap_iff check_1ac784f9fbd1_10 e
example : tests check_1ac784f9fbd1_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第十三条（节选）　配套建设的中小学校、幼儿园，应当符合国家规定的设计规范和建设标准，
标准规范核对
-/
def check_1ac784f9fbd1_13 : Rule := ⟨.technical, "配套建设的中小学校、幼儿园，", "符合", "国家规定的设计规范和建设标准", []⟩
theorem rule_1ac784f9fbd1_13 (e : Evidence) :
    review check_1ac784f9fbd1_13 e = .unmet ↔ gap check_1ac784f9fbd1_13 e :=
  gap_iff check_1ac784f9fbd1_13 e
example : tests check_1ac784f9fbd1_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第三条（节选）　公园建设管理应当坚持科学规划、严格保护、永续利用、服务公众的原则。
并列原则核对
-/
def check_418d09fd4e43_3 : Rule := ⟨.principles, "公园建设管理", "坚持", "科学规划", ["严格保护", "永续利用", "服务公众"]⟩
theorem rule_418d09fd4e43_3 (e : Evidence) :
    review check_418d09fd4e43_3 e = .unmet ↔ gap check_418d09fd4e43_3 e :=
  gap_iff check_418d09fd4e43_3 e
example : tests check_418d09fd4e43_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第九条（节选）　新建、改建和扩建公园，应当符合公园建设与保护专项规划，
规划方案核对
-/
def check_418d09fd4e43_9 : Rule := ⟨.planning, "新建、改建和扩建公园，", "符合", "公园建设与保护专项规划", []⟩
theorem rule_418d09fd4e43_9 (e : Evidence) :
    review check_418d09fd4e43_9 e = .unmet ↔ gap check_418d09fd4e43_9 e :=
  gap_iff check_418d09fd4e43_9 e
example : tests check_418d09fd4e43_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第十八条（节选）　公园游乐设施项目应当符合国家有关技术、安全标准。
标准规范核对
-/
def check_418d09fd4e43_18 : Rule := ⟨.technical, "公园游乐设施项目", "符合", "国家有关技术、安全标准", []⟩
theorem rule_418d09fd4e43_18 (e : Evidence) :
    review check_418d09fd4e43_18 e = .unmet ↔ gap check_418d09fd4e43_18 e :=
  gap_iff check_418d09fd4e43_18 e
example : tests check_418d09fd4e43_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第十八条（节选）　地名汉字书写应当符合国家语言文字管理机构公布的汉字规范，
规定要求核对
-/
def check_d817c29c4d9b_18 : Rule := ⟨.provisions, "地名汉字书写", "符合", "国家语言文字管理机构公布的汉字规范", []⟩
theorem rule_d817c29c4d9b_18 (e : Evidence) :
    review check_d817c29c4d9b_18 e = .unmet ↔ gap check_d817c29c4d9b_18 e :=
  gap_iff check_d817c29c4d9b_18 e
example : tests check_d817c29c4d9b_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第九条（节选）　编制城乡规划应当遵守相关法律、法规、规章以及有关技术规范和标准，
标准规范核对
-/
def check_52f23aa4c87d_9 : Rule := ⟨.technical, "编制城乡规划", "遵守", "相关法律、法规、规章以及有关技术规范和标准", []⟩
theorem rule_52f23aa4c87d_9 (e : Evidence) :
    review check_52f23aa4c87d_9 e = .unmet ↔ gap check_52f23aa4c87d_9 e :=
  gap_iff check_52f23aa4c87d_9 e
example : tests check_52f23aa4c87d_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第十七条（节选）　矿产资源开采应当符合城市总体规划。
规划方案核对
-/
def check_52f23aa4c87d_17 : Rule := ⟨.planning, "矿产资源开采", "符合", "城市总体规划", []⟩
theorem rule_52f23aa4c87d_17 (e : Evidence) :
    review check_52f23aa4c87d_17 e = .unmet ↔ gap check_52f23aa4c87d_17 e :=
  gap_iff check_52f23aa4c87d_17 e
example : tests check_52f23aa4c87d_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第八条（节选）　用水单位自行投资建设的与城市公共供水管道连接的管道及其附属设施，必须符合供水工程技术标准。
标准规范核对
-/
def check_62594e7cd1ca_8 : Rule := ⟨.technical, "用水单位自行投资建设的与城市公共供水管道连接的管道及其附属设施，", "符合", "供水工程技术标准", []⟩
theorem rule_62594e7cd1ca_8 (e : Evidence) :
    review check_62594e7cd1ca_8 e = .unmet ↔ gap check_62594e7cd1ca_8 e :=
  gap_iff check_62594e7cd1ca_8 e
example : tests check_62594e7cd1ca_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第三条（节选）　保障性住房的分配和管理应当遵循公开、公平、公正的原则，
并列原则核对
-/
def check_9e2aeb89dcff_3 : Rule := ⟨.principles, "保障性住房的分配和管理", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_9e2aeb89dcff_3 (e : Evidence) :
    review check_9e2aeb89dcff_3 e = .unmet ↔ gap check_9e2aeb89dcff_3 e :=
  gap_iff check_9e2aeb89dcff_3 e
example : tests check_9e2aeb89dcff_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第十五条（节选）　保障性住房建设应当坚持标准适度、功能齐全、经济适用、便利节能的原则，
并列原则核对
-/
def check_9e2aeb89dcff_15 : Rule := ⟨.principles, "保障性住房建设", "坚持", "标准适度", ["功能齐全", "经济适用", "便利节能"]⟩
theorem rule_9e2aeb89dcff_15 (e : Evidence) :
    review check_9e2aeb89dcff_15 e = .unmet ↔ gap check_9e2aeb89dcff_15 e :=
  gap_iff check_9e2aeb89dcff_15 e
example : tests check_9e2aeb89dcff_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第三条（节选）　城市管理行政执法应当遵循合法、公正、公开的原则，
并列原则核对
-/
def check_d5683fd7101c_3 : Rule := ⟨.principles, "城市管理行政执法", "遵循", "合法", ["公正", "公开"]⟩
theorem rule_d5683fd7101c_3 (e : Evidence) :
    review check_d5683fd7101c_3 e = .unmet ↔ gap check_d5683fd7101c_3 e :=
  gap_iff check_d5683fd7101c_3 e
example : tests check_d5683fd7101c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第八条（节选）　城市绿地系统规划应当遵循本级国土空间规划，
规划方案核对
-/
def check_108a9d5d5014_8 : Rule := ⟨.planning, "城市绿地系统规划", "遵循", "本级国土空间规划", []⟩
theorem rule_108a9d5d5014_8 (e : Evidence) :
    review check_108a9d5d5014_8 e = .unmet ↔ gap check_108a9d5d5014_8 e :=
  gap_iff check_108a9d5d5014_8 e
example : tests check_108a9d5d5014_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第十三条（节选）　城市供热设施建设使用的设备、材料、计量器具等应当符合国家产品质量标准。
标准规范核对
-/
def check_3915041743a0_13 : Rule := ⟨.technical, "城市供热设施建设使用的设备、材料、计量器具等", "符合", "国家产品质量标准", []⟩
theorem rule_3915041743a0_13 (e : Evidence) :
    review check_3915041743a0_13 e = .unmet ↔ gap check_3915041743a0_13 e :=
  gap_iff check_3915041743a0_13 e
example : tests check_3915041743a0_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第三条（节选）　寿州古城的保护应当遵循统筹规划、有效保护、科学管理、合理利用的原则。
并列原则核对
-/
def check_946d9b13395d_3 : Rule := ⟨.principles, "寿州古城的保护", "遵循", "统筹规划", ["有效保护", "科学管理", "合理利用"]⟩
theorem rule_946d9b13395d_3 (e : Evidence) :
    review check_946d9b13395d_3 e = .unmet ↔ gap check_946d9b13395d_3 e :=
  gap_iff check_946d9b13395d_3 e
example : tests check_946d9b13395d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第三十五条（节选）　设置城市公共停车场应当符合综合交通规划、公共停车设施发展规划的要求，
规划方案核对
-/
def check_060a05c4725d_35 : Rule := ⟨.planning, "设置城市公共停车场", "符合", "综合交通规划、公共停车设施发展规划的要求", []⟩
theorem rule_060a05c4725d_35 (e : Evidence) :
    review check_060a05c4725d_35 e = .unmet ↔ gap check_060a05c4725d_35 e :=
  gap_iff check_060a05c4725d_35 e
example : tests check_060a05c4725d_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第四十三条（节选）　城市照明设施的设计、建设应当遵循节能、经济、环保、美观的原则，
并列原则核对
-/
def check_060a05c4725d_43 : Rule := ⟨.principles, "城市照明设施的设计、建设", "遵循", "节能", ["经济", "环保", "美观"]⟩
theorem rule_060a05c4725d_43 (e : Evidence) :
    review check_060a05c4725d_43 e = .unmet ↔ gap check_060a05c4725d_43 e :=
  gap_iff check_060a05c4725d_43 e
example : tests check_060a05c4725d_43 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第三条（节选）　扬尘污染防治应当坚持源头防治、综合治理、损害担责的原则，
并列原则核对
-/
def check_a2f3a4273e43_3 : Rule := ⟨.principles, "扬尘污染防治", "坚持", "源头防治", ["综合治理", "损害担责"]⟩
theorem rule_a2f3a4273e43_3 (e : Evidence) :
    review check_a2f3a4273e43_3 e = .unmet ↔ gap check_a2f3a4273e43_3 e :=
  gap_iff check_a2f3a4273e43_3 e
example : tests check_a2f3a4273e43_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第十七条（节选）　电动车集中停放场所和充电设施应当符合有关安全技术规范要求。
规定要求核对
-/
def check_27fbc8545fb0_17 : Rule := ⟨.provisions, "电动车集中停放场所和充电设施", "符合", "有关安全技术规范要求", []⟩
theorem rule_27fbc8545fb0_17 (e : Evidence) :
    review check_27fbc8545fb0_17 e = .unmet ↔ gap check_27fbc8545fb0_17 e :=
  gap_iff check_27fbc8545fb0_17 e
example : tests check_27fbc8545fb0_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第三条（节选）　淮南牛肉汤产业发展应当坚持科学规划、政府引导、市场主导、标准引领、绿色健康、品牌驱动、文化赋能、创新融合的原则，
并列原则核对
-/
def check_ee3e9f77467a_3 : Rule := ⟨.principles, "淮南牛肉汤产业发展", "坚持", "科学规划", ["政府引导", "市场主导", "标准引领", "绿色健康", "品牌驱动", "文化赋能", "创新融合"]⟩
theorem rule_ee3e9f77467a_3 (e : Evidence) :
    review check_ee3e9f77467a_3 e = .unmet ↔ gap check_ee3e9f77467a_3 e :=
  gap_iff check_ee3e9f77467a_3 e
example : tests check_ee3e9f77467a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第十五条（节选）　学校应当执行国家课程标准，
标准规范核对
-/
def check_0af7a851c4f7_15 : Rule := ⟨.technical, "学校", "执行", "国家课程标准", []⟩
theorem rule_0af7a851c4f7_15 (e : Evidence) :
    review check_0af7a851c4f7_15 e = .unmet ↔ gap check_0af7a851c4f7_15 e :=
  gap_iff check_0af7a851c4f7_15 e
example : tests check_0af7a851c4f7_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第四条（节选）　风景区的管理应当坚持科学规划、严格保护、统一管理、合理利用、协调发展的原则。
并列原则核对
-/
def check_3b54be59c4c1_4 : Rule := ⟨.principles, "风景区的管理", "坚持", "科学规划", ["严格保护", "统一管理", "合理利用", "协调发展"]⟩
theorem rule_3b54be59c4c1_4 (e : Evidence) :
    review check_3b54be59c4c1_4 e = .unmet ↔ gap check_3b54be59c4c1_4 e :=
  gap_iff check_3b54be59c4c1_4 e
example : tests check_3b54be59c4c1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第八条（节选）　机动车排放大气污染物应当符合国家机动车污染物排放标准。
标准规范核对
-/
def check_1310f342a142_8 : Rule := ⟨.technical, "机动车排放大气污染物", "符合", "国家机动车污染物排放标准", []⟩
theorem rule_1310f342a142_8 (e : Evidence) :
    review check_1310f342a142_8 e = .unmet ↔ gap check_1310f342a142_8 e :=
  gap_iff check_1310f342a142_8 e
example : tests check_1310f342a142_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
