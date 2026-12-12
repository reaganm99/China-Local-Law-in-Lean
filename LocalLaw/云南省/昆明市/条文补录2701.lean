import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第四条（节选）　学校、家庭和社会应当采取多种形式促进学生体质健康。
明示途径核对
-/
def check_72f7661f52a4_4 : Rule := ⟨"学校、家庭和社会", .means, "采取", "多种形式", "促进学生体质健康"⟩
theorem rule_72f7661f52a4_4 (e : Evidence) :
    review check_72f7661f52a4_4 e = .met ↔ fulfilled check_72f7661f52a4_4 e :=
  met_iff check_72f7661f52a4_4 e
example : tests check_72f7661f52a4_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第三十八条（节选）　市、县（市、区）人民政府、乡（镇）人民政府、街道办事处应当按照一定比例安排养老服务工作人员，
遵照依据核对
-/
def check_314241a8136c_38 : Rule := ⟨"市、县（市、区）人民政府、乡（镇）人民政府、街道办事处", .source, "按照", "一定比例", "安排养老服务工作人员"⟩
theorem rule_314241a8136c_38 (e : Evidence) :
    review check_314241a8136c_38 e = .met ↔ fulfilled check_314241a8136c_38 e :=
  met_iff check_314241a8136c_38 e
example : tests check_314241a8136c_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第二十四条（节选）　再生资源回收经营者在回收、储存、运输等处理过程中，应当采取覆盖、围挡、保洁等有效措施，防止污染环境和危害人身财产安全的情况发生。
明示途径核对
-/
def check_95439ec4bd5f_24 : Rule := ⟨"再生资源回收经营者在回收、储存、运输等处理过程中，", .means, "采取", "覆盖、围挡、保洁等有效措施", "防止污染环境和危害人身财产安全的情况发生"⟩
theorem rule_95439ec4bd5f_24 (e : Evidence) :
    review check_95439ec4bd5f_24 e = .met ↔ fulfilled check_95439ec4bd5f_24 e :=
  met_iff check_95439ec4bd5f_24 e
example : tests check_95439ec4bd5f_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第二十二条（节选）　其他专项规划应当与经批准的历史文化名城保护规划相协调。
协调关系核对
-/
def check_1fb030bb8a9d_22 : Rule := ⟨"其他专项规划", .relation, "与", "经批准的历史文化名城保护规划", "相协调"⟩
theorem rule_1fb030bb8a9d_22 (e : Evidence) :
    review check_1fb030bb8a9d_22 e = .met ↔ fulfilled check_1fb030bb8a9d_22 e :=
  met_iff check_1fb030bb8a9d_22 e
example : tests check_1fb030bb8a9d_22 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第二十四条（节选）　县（市、区）人民政府应当依据保护规划，对保护范围内的建（构）筑物进行分类保护。
遵照依据核对
-/
def check_1fb030bb8a9d_24 : Rule := ⟨"县（市、区）人民政府", .source, "依据", "保护规划", "对保护范围内的建（构）筑物进行分类保护"⟩
theorem rule_1fb030bb8a9d_24 (e : Evidence) :
    review check_1fb030bb8a9d_24 e = .met ↔ fulfilled check_1fb030bb8a9d_24 e :=
  met_iff check_1fb030bb8a9d_24 e
example : tests check_1fb030bb8a9d_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第十一条（节选）　国民经济和社会发展规划以及国土空间规划等相关规划的编制、重大建设项目的布局，应当与地下水资源条件和地下水保护要求相适应，
适应关系核对
-/
def check_f8648c4fb3c6_11 : Rule := ⟨"国民经济和社会发展规划以及国土空间规划等相关规划的编制、重大建设项目的布局，", .relation, "与", "地下水资源条件和地下水保护要求", "相适应"⟩
theorem rule_f8648c4fb3c6_11 (e : Evidence) :
    review check_f8648c4fb3c6_11 e = .met ↔ fulfilled check_f8648c4fb3c6_11 e :=
  met_iff check_f8648c4fb3c6_11 e
example : tests check_f8648c4fb3c6_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第十二条（节选）　市、县（市、区）人民政府水行政主管部门应当根据本行政区域内地下水可开采量和地表水水资源量状况、地下水取水总量控制指标、地下水水位控制指标以及科学分析测算的地下水需求量和用水结构，制定地下水年度取水计划，
遵照依据核对
-/
def check_f8648c4fb3c6_12 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .source, "根据", "本行政区域内地下水可开采量和地表水水资源量状况、地下水取水总量控制指标、地下水水位控制指标以及科学分析测算的地下水需求量和用水结构", "制定地下水年度取水计划"⟩
theorem rule_f8648c4fb3c6_12 (e : Evidence) :
    review check_f8648c4fb3c6_12 e = .met ↔ fulfilled check_f8648c4fb3c6_12 e :=
  met_iff check_f8648c4fb3c6_12 e
example : tests check_f8648c4fb3c6_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第三十二条（节选）　从事畜禽养殖、屠宰和花卉、果蔬生产运输经营的单位和个人应当采取措施，对畜禽尸体及粪便、废弃花卉、废弃果蔬等废弃物和污水进行科学规范处置、资源化利用，
明示途径核对
-/
def check_f8648c4fb3c6_32 : Rule := ⟨"从事畜禽养殖、屠宰和花卉、果蔬生产运输经营的单位和个人", .means, "采取", "措施", "对畜禽尸体及粪便、废弃花卉、废弃果蔬等废弃物和污水进行科学规范处置、资源化利用"⟩
theorem rule_f8648c4fb3c6_32 (e : Evidence) :
    review check_f8648c4fb3c6_32 e = .met ↔ fulfilled check_f8648c4fb3c6_32 e :=
  met_iff check_f8648c4fb3c6_32 e
example : tests check_f8648c4fb3c6_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第四十四条（节选）　已建、新建、改建、扩建的污水处理厂，应当按照城市节约用水专业规划建设相应的城市污水处理再生利用设施。
遵照依据核对
-/
def check_07a174633bef_44 : Rule := ⟨"已建、新建、改建、扩建的污水处理厂，", .source, "按照", "城市节约用水专业规划", "建设相应的城市污水处理再生利用设施"⟩
theorem rule_07a174633bef_44 (e : Evidence) :
    review check_07a174633bef_44 e = .met ↔ fulfilled check_07a174633bef_44 e :=
  met_iff check_07a174633bef_44 e
example : tests check_07a174633bef_44 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第十条（节选）　依附于城市道路的各种管沟、管线、杆线，以及公交站台、绿化、环卫、城市照明、无障碍等设施的建设计划，应当与城市道路建设年度计划相协调，
协调关系核对
-/
def check_683f3652a228_10 : Rule := ⟨"依附于城市道路的各种管沟、管线、杆线，以及公交站台、绿化、环卫、城市照明、无障碍等设施的建设计划，", .relation, "与", "城市道路建设年度计划", "相协调"⟩
theorem rule_683f3652a228_10 (e : Evidence) :
    review check_683f3652a228_10 e = .met ↔ fulfilled check_683f3652a228_10 e :=
  met_iff check_683f3652a228_10 e
example : tests check_683f3652a228_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第十二条（节选）　污水处理厂应当按照国家有关规定和监测规范，确保在线监测系统正常运行，
遵照依据核对
-/
def check_b731d81dfe0d_12 : Rule := ⟨"污水处理厂", .source, "按照", "国家有关规定和监测规范", "确保在线监测系统正常运行"⟩
theorem rule_b731d81dfe0d_12 (e : Evidence) :
    review check_b731d81dfe0d_12 e = .met ↔ fulfilled check_b731d81dfe0d_12 e :=
  met_iff check_b731d81dfe0d_12 e
example : tests check_b731d81dfe0d_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第十八条（节选）　检查井建设应当按照国家有关规定，满足结构强度、承载力和稳定性等要求，
遵照依据核对
-/
def check_b731d81dfe0d_18 : Rule := ⟨"检查井建设", .source, "按照", "国家有关规定", "满足结构强度、承载力和稳定性等要求"⟩
theorem rule_b731d81dfe0d_18 (e : Evidence) :
    review check_b731d81dfe0d_18 e = .met ↔ fulfilled check_b731d81dfe0d_18 e :=
  met_iff check_b731d81dfe0d_18 e
example : tests check_b731d81dfe0d_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第二十八条（节选）　储油储气库、加油加气站和油罐车、气罐车等，应当按照有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_2de1d706e95b_28 : Rule := ⟨"储油储气库、加油加气站和油罐车、气罐车等，", .source, "按照", "有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_2de1d706e95b_28 (e : Evidence) :
    review check_2de1d706e95b_28 e = .met ↔ fulfilled check_2de1d706e95b_28 e :=
  met_iff check_2de1d706e95b_28 e
example : tests check_2de1d706e95b_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第十四条（节选）　志愿者组织安排志愿者从事的志愿服务活动应当与其年龄、身体状况、所具备的知识和技能等条件相适应，
适应关系核对
-/
def check_1c29325dfb70_14 : Rule := ⟨"志愿者组织安排志愿者从事的志愿服务活动", .relation, "与", "其年龄、身体状况、所具备的知识和技能等条件", "相适应"⟩
theorem rule_1c29325dfb70_14 (e : Evidence) :
    review check_1c29325dfb70_14 e = .met ↔ fulfilled check_1c29325dfb70_14 e :=
  met_iff check_1c29325dfb70_14 e
example : tests check_1c29325dfb70_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第二十八条（节选）　市、县（市、区）、乡（镇）人民政府应当根据实际情况，为志愿服务事业提供经费支持。
遵照依据核对
-/
def check_1c29325dfb70_28 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府", .source, "根据", "实际情况", "为志愿服务事业提供经费支持"⟩
theorem rule_1c29325dfb70_28 (e : Evidence) :
    review check_1c29325dfb70_28 e = .met ↔ fulfilled check_1c29325dfb70_28 e :=
  met_iff check_1c29325dfb70_28 e
example : tests check_1c29325dfb70_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第十二条（节选）　新建建筑物、构筑物和其他设施的形式、高度、体量、色调等，应当与文物保护单位的历史风貌相协调，
协调关系核对
-/
def check_1205c19a06f3_12 : Rule := ⟨"新建建筑物、构筑物和其他设施的形式、高度、体量、色调等，", .relation, "与", "文物保护单位的历史风貌", "相协调"⟩
theorem rule_1205c19a06f3_12 (e : Evidence) :
    review check_1205c19a06f3_12 e = .met ↔ fulfilled check_1205c19a06f3_12 e :=
  met_iff check_1205c19a06f3_12 e
example : tests check_1205c19a06f3_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第二十三条（节选）　国土资源行政主管部门在受理文物保护单位用地登记时，应当按照各级人民政府划定的保护范围，实施地籍调查和四邻签章认可，
遵照依据核对
-/
def check_1205c19a06f3_23 : Rule := ⟨"国土资源行政主管部门在受理文物保护单位用地登记时，", .source, "按照", "各级人民政府划定的保护范围", "实施地籍调查和四邻签章认可"⟩
theorem rule_1205c19a06f3_23 (e : Evidence) :
    review check_1205c19a06f3_23 e = .met ↔ fulfilled check_1205c19a06f3_23 e :=
  met_iff check_1205c19a06f3_23 e
example : tests check_1205c19a06f3_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第二十五条（节选）　景区、景点旅游经营者应当根据景区规划设置地域界限、服务设施和游览导向的标志；
遵照依据核对
-/
def check_16951e37d460_25 : Rule := ⟨"景区、景点旅游经营者", .source, "根据", "景区规划", "设置地域界限、服务设施和游览导向的标志"⟩
theorem rule_16951e37d460_25 (e : Evidence) :
    review check_16951e37d460_25 e = .met ↔ fulfilled check_16951e37d460_25 e :=
  met_iff check_16951e37d460_25 e
example : tests check_16951e37d460_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第三十条（节选）　电子档案的鉴定销毁应当按照国家有关规定实施。
遵照依据核对
-/
def check_89fe06818301_30 : Rule := ⟨"电子档案的鉴定销毁", .source, "按照", "国家有关规定", "实施"⟩
theorem rule_89fe06818301_30 (e : Evidence) :
    review check_89fe06818301_30 e = .met ↔ fulfilled check_89fe06818301_30 e :=
  met_iff check_89fe06818301_30 e
example : tests check_89fe06818301_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第二十八条（节选）　物业服务人应当采取必要的措施加强公共区域的安全监控和管理，
明示途径核对
-/
def check_d9b6de488bcc_28 : Rule := ⟨"物业服务人", .means, "采取", "必要的措施", "加强公共区域的安全监控和管理"⟩
theorem rule_d9b6de488bcc_28 (e : Evidence) :
    review check_d9b6de488bcc_28 e = .met ↔ fulfilled check_d9b6de488bcc_28 e :=
  met_iff check_d9b6de488bcc_28 e
example : tests check_d9b6de488bcc_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第二十三条（节选）　生猪定点屠宰厂（场）应当采取安全有效措施，防止生猪产品污染和变质。
明示途径核对
-/
def check_a2b58e7ec9d4_23 : Rule := ⟨"生猪定点屠宰厂（场）", .means, "采取", "安全有效措施", "防止生猪产品污染和变质"⟩
theorem rule_a2b58e7ec9d4_23 (e : Evidence) :
    review check_a2b58e7ec9d4_23 e = .met ↔ fulfilled check_a2b58e7ec9d4_23 e :=
  met_iff check_a2b58e7ec9d4_23 e
example : tests check_a2b58e7ec9d4_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第四条（节选）　石林彝族自治县自然资源、林业草原、生态环境等有关部门以及石林风景名胜区保护范围内的乡（镇）人民政府、街道办事处应当按照各自职责，协同做好石林风景名胜区的保护、管理工作。
遵照依据核对
-/
def check_55771e4f3040_4 : Rule := ⟨"石林彝族自治县自然资源、林业草原、生态环境等有关部门以及石林风景名胜区保护范围内的乡（镇）人民政府、街道办事处", .source, "按照", "各自职责", "协同做好石林风景名胜区的保护、管理工作"⟩
theorem rule_55771e4f3040_4 (e : Evidence) :
    review check_55771e4f3040_4 e = .met ↔ fulfilled check_55771e4f3040_4 e :=
  met_iff check_55771e4f3040_4 e
example : tests check_55771e4f3040_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第四条（节选）　本市社会医疗保险坚持广覆盖、保基本、多层次、可持续的方针，社会医疗保险水平应当与经济社会发展水平相适应。
适应关系核对
-/
def check_b32455d340b4_4 : Rule := ⟨"本市社会医疗保险坚持广覆盖、保基本、多层次、可持续的方针，社会医疗保险水平", .relation, "与", "经济社会发展水平", "相适应"⟩
theorem rule_b32455d340b4_4 (e : Evidence) :
    review check_b32455d340b4_4 e = .met ↔ fulfilled check_b32455d340b4_4 e :=
  met_iff check_b32455d340b4_4 e
example : tests check_b32455d340b4_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第十八条（节选）　社会医疗保险统筹基金的起付标准、最高支付限额以及支付比例的设定和调整，应当按照有关规定报批。
遵照依据核对
-/
def check_b32455d340b4_18 : Rule := ⟨"社会医疗保险统筹基金的起付标准、最高支付限额以及支付比例的设定和调整，", .source, "按照", "有关规定", "报批"⟩
theorem rule_b32455d340b4_18 (e : Evidence) :
    review check_b32455d340b4_18 e = .met ↔ fulfilled check_b32455d340b4_18 e :=
  met_iff check_b32455d340b4_18 e
example : tests check_b32455d340b4_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第三十六条（节选）　养老服务设施不足的，应当结合城市功能优化和有机更新等统筹规划，支持盘活利用存量资源改造养老服务设施，
结合情形核对
-/
def check_5e3c948f57b0_36 : Rule := ⟨"养老服务设施不足的，", .circumstance, "结合", "城市功能优化和有机更新等统筹规划", "支持盘活利用存量资源改造养老服务设施"⟩
theorem rule_5e3c948f57b0_36 (e : Evidence) :
    review check_5e3c948f57b0_36 e = .met ↔ fulfilled check_5e3c948f57b0_36 e :=
  met_iff check_5e3c948f57b0_36 e
example : tests check_5e3c948f57b0_36 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第二十一条（节选）　新建、改建、扩建道路，应当按照规划建设公共交通专用车道和设置公交站台。
遵照依据核对
-/
def check_fbea430a187b_21 : Rule := ⟨"新建、改建、扩建道路，", .source, "按照", "规划", "建设公共交通专用车道和设置公交站台"⟩
theorem rule_fbea430a187b_21 (e : Evidence) :
    review check_fbea430a187b_21 e = .met ↔ fulfilled check_fbea430a187b_21 e :=
  met_iff check_fbea430a187b_21 e
example : tests check_fbea430a187b_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当采取措施，对非物质文化遗产代表性项目所需的濒危原材料予以保护；
明示途径核对
-/
def check_7574ffbe1e09_19 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .means, "采取", "措施", "对非物质文化遗产代表性项目所需的濒危原材料予以保护"⟩
theorem rule_7574ffbe1e09_19 (e : Evidence) :
    review check_7574ffbe1e09_19 e = .met ↔ fulfilled check_7574ffbe1e09_19 e :=
  met_iff check_7574ffbe1e09_19 e
example : tests check_7574ffbe1e09_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第十二条（节选）　管委会应当按照市人民政府批准的经开区总体规划和控制性详细规划组织开发建设。
遵照依据核对
-/
def check_757eb7f43d28_12 : Rule := ⟨"管委会", .source, "按照", "市人民政府批准的经开区总体规划和控制性详细规划", "组织开发建设"⟩
theorem rule_757eb7f43d28_12 (e : Evidence) :
    review check_757eb7f43d28_12 e = .met ↔ fulfilled check_757eb7f43d28_12 e :=
  met_iff check_757eb7f43d28_12 e
example : tests check_757eb7f43d28_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
