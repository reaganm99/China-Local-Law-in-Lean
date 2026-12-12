import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第六条（节选）　新建小区和旧区改建、扩建详细规划，应当符合中小学、幼儿园建设布点、布局专项规划，
规划方案核对
-/
def check_2bcc2f292a39_6 : Rule := ⟨.planning, "新建小区和旧区改建、扩建详细规划，", "符合", "中小学、幼儿园建设布点、布局专项规划", []⟩
theorem rule_2bcc2f292a39_6 (e : Evidence) :
    review check_2bcc2f292a39_6 e = .unmet ↔ gap check_2bcc2f292a39_6 e :=
  gap_iff check_2bcc2f292a39_6 e
example : tests check_2bcc2f292a39_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第十八条（节选）　设立再生资源回收站（点）、分拣中心、集散市场等经营活动场所，应当符合再生资源回收行业发展规划和回收网点专项规划，
规划方案核对
-/
def check_95439ec4bd5f_18 : Rule := ⟨.planning, "设立再生资源回收站（点）、分拣中心、集散市场等经营活动场所，", "符合", "再生资源回收行业发展规划和回收网点专项规划", []⟩
theorem rule_95439ec4bd5f_18 (e : Evidence) :
    review check_95439ec4bd5f_18 e = .unmet ↔ gap check_95439ec4bd5f_18 e :=
  gap_iff check_95439ec4bd5f_18 e
example : tests check_95439ec4bd5f_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第三条（节选）　历史文化名城的保护应当坚持统筹规划、科学管理、保护优先、合理利用、强化传承、文化引领的原则，
并列原则核对
-/
def check_1fb030bb8a9d_3 : Rule := ⟨.principles, "历史文化名城的保护", "坚持", "统筹规划", ["科学管理", "保护优先", "合理利用", "强化传承", "文化引领"]⟩
theorem rule_1fb030bb8a9d_3 (e : Evidence) :
    review check_1fb030bb8a9d_3 e = .unmet ↔ gap check_1fb030bb8a9d_3 e :=
  gap_iff check_1fb030bb8a9d_3 e
example : tests check_1fb030bb8a9d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第三条（节选）　地下水保护、管理和利用应当遵循统筹规划、节水优先、高效利用、防治污染、严格管控、系统治理的原则。
并列原则核对
-/
def check_f8648c4fb3c6_3 : Rule := ⟨.principles, "地下水保护、管理和利用", "遵循", "统筹规划", ["节水优先", "高效利用", "防治污染", "严格管控", "系统治理"]⟩
theorem rule_f8648c4fb3c6_3 (e : Evidence) :
    review check_f8648c4fb3c6_3 e = .unmet ↔ gap check_f8648c4fb3c6_3 e :=
  gap_iff check_f8648c4fb3c6_3 e
example : tests check_f8648c4fb3c6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第十六条（节选）　勘查属于矿产资源的地下水，应当符合矿产资源和地下水保护利用等规划，
规划方案核对
-/
def check_f8648c4fb3c6_16 : Rule := ⟨.planning, "勘查属于矿产资源的地下水，", "符合", "矿产资源和地下水保护利用等规划", []⟩
theorem rule_f8648c4fb3c6_16 (e : Evidence) :
    review check_f8648c4fb3c6_16 e = .unmet ↔ gap check_f8648c4fb3c6_16 e :=
  gap_iff check_f8648c4fb3c6_16 e
example : tests check_f8648c4fb3c6_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展、先规划后建设、基础设施和公共服务设施优先的原则，
并列原则核对
-/
def check_56aa018d56cd_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展", "先规划后建设", "基础设施和公共服务设施优先"]⟩
theorem rule_56aa018d56cd_3 (e : Evidence) :
    review check_56aa018d56cd_3 e = .unmet ↔ gap check_56aa018d56cd_3 e :=
  gap_iff check_56aa018d56cd_3 e
example : tests check_56aa018d56cd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第四条（节选）　城乡规划的制定应当符合法律、法规、规章和有关标准、规范；
规定要求核对
-/
def check_56aa018d56cd_4 : Rule := ⟨.provisions, "城乡规划的制定", "符合", "法律、法规、规章和有关标准、规范", []⟩
theorem rule_56aa018d56cd_4 (e : Evidence) :
    review check_56aa018d56cd_4 e = .unmet ↔ gap check_56aa018d56cd_4 e :=
  gap_iff check_56aa018d56cd_4 e
example : tests check_56aa018d56cd_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第四十四条（节选）　建设工程设计方案的编制应当符合规划条件和国家、省、市有关标准、规范、规定，
规定要求核对
-/
def check_56aa018d56cd_44 : Rule := ⟨.provisions, "建设工程设计方案的编制", "符合", "规划条件和国家、省、市有关标准、规范、规定", []⟩
theorem rule_56aa018d56cd_44 (e : Evidence) :
    review check_56aa018d56cd_44 e = .unmet ↔ gap check_56aa018d56cd_44 e :=
  gap_iff check_56aa018d56cd_44 e
example : tests check_56aa018d56cd_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第三条（节选）　城市节约用水应当遵循统一规划、总量控制、计划用水、综合利用、讲求效益的原则，
并列原则核对
-/
def check_07a174633bef_3 : Rule := ⟨.principles, "城市节约用水", "遵循", "统一规划", ["总量控制", "计划用水", "综合利用", "讲求效益"]⟩
theorem rule_07a174633bef_3 (e : Evidence) :
    review check_07a174633bef_3 e = .unmet ↔ gap check_07a174633bef_3 e :=
  gap_iff check_07a174633bef_3 e
example : tests check_07a174633bef_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第十三条（节选）　计划用水指标的核定、下达和调整，应当遵循公开、公正、便民和效率的原则。
并列原则核对
-/
def check_07a174633bef_13 : Rule := ⟨.principles, "计划用水指标的核定、下达和调整，", "遵循", "公开", ["公正", "便民和效率"]⟩
theorem rule_07a174633bef_13 (e : Evidence) :
    review check_07a174633bef_13 e = .unmet ↔ gap check_07a174633bef_13 e :=
  gap_iff check_07a174633bef_13 e
example : tests check_07a174633bef_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第八条（节选）　社会公众应当遵守轨道交通运营相关管理规定，
规定要求核对
-/
def check_9fe057337e06_8 : Rule := ⟨.provisions, "社会公众", "遵守", "轨道交通运营相关管理规定", []⟩
theorem rule_9fe057337e06_8 (e : Evidence) :
    review check_9fe057337e06_8 e = .unmet ↔ gap check_9fe057337e06_8 e :=
  gap_iff check_9fe057337e06_8 e
example : tests check_9fe057337e06_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第十二条（节选）　城市轨道交通建设工程的勘察、设计、施工、监理等活动，应当符合有关法律、法规以及国家和省、市规定的技术标准。
标准规范核对
-/
def check_9fe057337e06_12 : Rule := ⟨.technical, "城市轨道交通建设工程的勘察、设计、施工、监理等活动，", "符合", "有关法律、法规以及国家和省、市规定的技术标准", []⟩
theorem rule_9fe057337e06_12 (e : Evidence) :
    review check_9fe057337e06_12 e = .unmet ↔ gap check_9fe057337e06_12 e :=
  gap_iff check_9fe057337e06_12 e
example : tests check_9fe057337e06_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第十四条（节选）　城镇新建建筑物、构筑物和架设、埋设各类管线，与树木的距离应当符合国家有关技术规范。
标准规范核对
-/
def check_9068056a7dfd_14 : Rule := ⟨.technical, "城镇新建建筑物、构筑物和架设、埋设各类管线，与树木的距离", "符合", "国家有关技术规范", []⟩
theorem rule_9068056a7dfd_14 (e : Evidence) :
    review check_9068056a7dfd_14 e = .unmet ↔ gap check_9068056a7dfd_14 e :=
  gap_iff check_9068056a7dfd_14 e
example : tests check_9068056a7dfd_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第十条（节选）　学生应当遵守法律、法规、规章和学校管理制度，
规定要求核对
-/
def check_fe97ab6ebb28_10 : Rule := ⟨.provisions, "学生", "遵守", "法律、法规、规章和学校管理制度", []⟩
theorem rule_fe97ab6ebb28_10 (e : Evidence) :
    review check_fe97ab6ebb28_10 e = .unmet ↔ gap check_fe97ab6ebb28_10 e :=
  gap_iff check_fe97ab6ebb28_10 e
example : tests check_fe97ab6ebb28_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第十四条（节选）　在二、三级保护区内现已设置排污口的建设项目，污染物排放应当符合国家《污水综合排放标准》规定。
规定要求核对
-/
def check_846d07661d62_14 : Rule := ⟨.provisions, "在二、三级保护区内现已设置排污口的建设项目，污染物排放", "符合", "国家《污水综合排放标准》规定", []⟩
theorem rule_846d07661d62_14 (e : Evidence) :
    review check_846d07661d62_14 e = .unmet ↔ gap check_846d07661d62_14 e :=
  gap_iff check_846d07661d62_14 e
example : tests check_846d07661d62_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第四条（节选）　档案工作应当遵循统一领导、分级管理的原则，
并列原则核对
-/
def check_89fe06818301_4 : Rule := ⟨.principles, "档案工作", "遵循", "统一领导", ["分级管理"]⟩
theorem rule_89fe06818301_4 (e : Evidence) :
    review check_89fe06818301_4 e = .unmet ↔ gap check_89fe06818301_4 e :=
  gap_iff check_89fe06818301_4 e
example : tests check_89fe06818301_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第三十四条（节选）　档案的公布应当符合国家有关规定，
规定要求核对
-/
def check_89fe06818301_34 : Rule := ⟨.provisions, "档案的公布", "符合", "国家有关规定", []⟩
theorem rule_89fe06818301_34 (e : Evidence) :
    review check_89fe06818301_34 e = .unmet ↔ gap check_89fe06818301_34 e :=
  gap_iff check_89fe06818301_34 e
example : tests check_89fe06818301_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第二十条（节选）　建立农村公益性公墓（骨灰堂），应当符合县（市、区）殡葬设施布局规划，
规划方案核对
-/
def check_966939bbf22f_20 : Rule := ⟨.planning, "建立农村公益性公墓（骨灰堂），", "符合", "县（市、区）殡葬设施布局规划", []⟩
theorem rule_966939bbf22f_20 (e : Evidence) :
    review check_966939bbf22f_20 e = .unmet ↔ gap check_966939bbf22f_20 e :=
  gap_iff check_966939bbf22f_20 e
example : tests check_966939bbf22f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第三条（节选）　促进民营经济发展应当坚持市场调节、公平竞争、扶持引导、依法规范、保障权益的原则。
并列原则核对
-/
def check_f4e1f81339bd_3 : Rule := ⟨.principles, "促进民营经济发展", "坚持", "市场调节", ["公平竞争", "扶持引导", "依法规范", "保障权益"]⟩
theorem rule_f4e1f81339bd_3 (e : Evidence) :
    review check_f4e1f81339bd_3 e = .unmet ↔ gap check_f4e1f81339bd_3 e :=
  gap_iff check_f4e1f81339bd_3 e
example : tests check_f4e1f81339bd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第四条（节选）　清水海的保护应当遵循科学规划、严格保护、统一管理、分级负责、综合防治的原则。
并列原则核对
-/
def check_09c65fb6cccb_4 : Rule := ⟨.principles, "清水海的保护", "遵循", "科学规划", ["严格保护", "统一管理", "分级负责", "综合防治"]⟩
theorem rule_09c65fb6cccb_4 (e : Evidence) :
    review check_09c65fb6cccb_4 e = .unmet ↔ gap check_09c65fb6cccb_4 e :=
  gap_iff check_09c65fb6cccb_4 e
example : tests check_09c65fb6cccb_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第九条（节选）　燃气设施的建设，应当符合本市燃气专项规划，
规划方案核对
-/
def check_e1db376a4822_9 : Rule := ⟨.planning, "燃气设施的建设，", "符合", "本市燃气专项规划", []⟩
theorem rule_e1db376a4822_9 (e : Evidence) :
    review check_e1db376a4822_9 e = .unmet ↔ gap check_e1db376a4822_9 e :=
  gap_iff check_e1db376a4822_9 e
example : tests check_e1db376a4822_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第三条（节选）　物业管理相关活动应当遵循党建引领、政府主导、业主自治、部门协同、属地管理、协商共建的原则，
并列原则核对
-/
def check_d9b6de488bcc_3 : Rule := ⟨.principles, "物业管理相关活动", "遵循", "党建引领", ["政府主导", "业主自治", "部门协同", "属地管理", "协商共建"]⟩
theorem rule_d9b6de488bcc_3 (e : Evidence) :
    review check_d9b6de488bcc_3 e = .unmet ↔ gap check_d9b6de488bcc_3 e :=
  gap_iff check_d9b6de488bcc_3 e
example : tests check_d9b6de488bcc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第二十二条（节选）　物业管理区域的划分应当符合法律法规的规定，
规定要求核对
-/
def check_d9b6de488bcc_22 : Rule := ⟨.provisions, "物业管理区域的划分", "符合", "法律法规的规定", []⟩
theorem rule_d9b6de488bcc_22 (e : Evidence) :
    review check_d9b6de488bcc_22 e = .unmet ↔ gap check_d9b6de488bcc_22 e :=
  gap_iff check_d9b6de488bcc_22 e
example : tests check_d9b6de488bcc_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第八条（节选）　产生生活垃圾的单位和个人应当遵守国家、省和本市生活垃圾管理规定，
规定要求核对
-/
def check_8e05d4791ce3_8 : Rule := ⟨.provisions, "产生生活垃圾的单位和个人", "遵守", "国家、省和本市生活垃圾管理规定", []⟩
theorem rule_8e05d4791ce3_8 (e : Evidence) :
    review check_8e05d4791ce3_8 e = .unmet ↔ gap check_8e05d4791ce3_8 e :=
  gap_iff check_8e05d4791ce3_8 e
example : tests check_8e05d4791ce3_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第十六条（节选）　石寨山大遗址建设控制地带内进行建设工程，应当符合保护规划的建设要求，
规定要求核对
-/
def check_f78206499c73_16 : Rule := ⟨.provisions, "石寨山大遗址建设控制地带内进行建设工程，", "符合", "保护规划的建设要求", []⟩
theorem rule_f78206499c73_16 (e : Evidence) :
    review check_f78206499c73_16 e = .unmet ↔ gap check_f78206499c73_16 e :=
  gap_iff check_f78206499c73_16 e
example : tests check_f78206499c73_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第十六条（节选）　进入产品目录电动自行车的整车质量、最高时速、电机功率、电压、制动性能应当符合国家标准。
标准规范核对
-/
def check_fbea430a187b_16 : Rule := ⟨.technical, "进入产品目录电动自行车的整车质量、最高时速、电机功率、电压、制动性能", "符合", "国家标准", []⟩
theorem rule_fbea430a187b_16 (e : Evidence) :
    review check_fbea430a187b_16 e = .unmet ↔ gap check_fbea430a187b_16 e :=
  gap_iff check_fbea430a187b_16 e
example : tests check_fbea430a187b_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第十九条（节选）　经开区的组织和个人应当执行国家、省、市有关劳动用工、劳动保护、安全生产、工业卫生、社会保障等方面的规定，
规定要求核对
-/
def check_757eb7f43d28_19 : Rule := ⟨.provisions, "经开区的组织和个人", "执行", "国家、省、市有关劳动用工、劳动保护、安全生产、工业卫生、社会保障等方面的规定", []⟩
theorem rule_757eb7f43d28_19 (e : Evidence) :
    review check_757eb7f43d28_19 e = .unmet ↔ gap check_757eb7f43d28_19 e :=
  gap_iff check_757eb7f43d28_19 e
example : tests check_757eb7f43d28_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
