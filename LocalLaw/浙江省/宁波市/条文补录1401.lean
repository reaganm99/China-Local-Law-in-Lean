import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第十二条（节选）　制定和实施度假区的规划，应当遵循统筹城乡、合理布局、节约土地、集约发展、突出特色的原则，
并列原则核对
-/
def check_12f93dcd5b03_12 : Rule := ⟨.principles, "制定和实施度假区的规划，", "遵循", "统筹城乡", ["合理布局", "节约土地", "集约发展", "突出特色"]⟩
theorem rule_12f93dcd5b03_12 (e : Evidence) :
    review check_12f93dcd5b03_12 e = .unmet ↔ gap check_12f93dcd5b03_12 e :=
  gap_iff check_12f93dcd5b03_12 e
example : tests check_12f93dcd5b03_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第十八条（节选）　度假区的开发建设必须遵守有关法律、法规关于文物保护的规定，
规定要求核对
-/
def check_12f93dcd5b03_18 : Rule := ⟨.provisions, "度假区的开发建设", "遵守", "有关法律、法规关于文物保护的规定", []⟩
theorem rule_12f93dcd5b03_18 (e : Evidence) :
    review check_12f93dcd5b03_18 e = .unmet ↔ gap check_12f93dcd5b03_18 e :=
  gap_iff check_12f93dcd5b03_18 e
example : tests check_12f93dcd5b03_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第十五条（节选）　保税区内新建、改建、扩建各类建筑物、构筑物以及其他工程设施，应当符合保税区控制性详细规划，
规划方案核对
-/
def check_c92b2b524862_15 : Rule := ⟨.planning, "保税区内新建、改建、扩建各类建筑物、构筑物以及其他工程设施，", "符合", "保税区控制性详细规划", []⟩
theorem rule_c92b2b524862_15 (e : Evidence) :
    review check_c92b2b524862_15 e = .unmet ↔ gap check_c92b2b524862_15 e :=
  gap_iff check_c92b2b524862_15 e
example : tests check_c92b2b524862_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第二十三条（节选）　高新区的基础设施和公共设施建设应当符合高新区规划，
规划方案核对
-/
def check_97021d2cfcef_23 : Rule := ⟨.planning, "高新区的基础设施和公共设施建设", "符合", "高新区规划", []⟩
theorem rule_97021d2cfcef_23 (e : Evidence) :
    review check_97021d2cfcef_23 e = .unmet ↔ gap check_97021d2cfcef_23 e :=
  gap_iff check_97021d2cfcef_23 e
example : tests check_97021d2cfcef_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第二十四条（节选）　高新区内新建、扩建、改建各类建筑物、构筑物以及管线，应当符合高新区规划，
规划方案核对
-/
def check_97021d2cfcef_24 : Rule := ⟨.planning, "高新区内新建、扩建、改建各类建筑物、构筑物以及管线，", "符合", "高新区规划", []⟩
theorem rule_97021d2cfcef_24 (e : Evidence) :
    review check_97021d2cfcef_24 e = .unmet ↔ gap check_97021d2cfcef_24 e :=
  gap_iff check_97021d2cfcef_24 e
example : tests check_97021d2cfcef_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第三条（节选）　物业管理应当遵循党建引领、业主自治、政府监管、专业服务、质价相符、公平公开、权责一致的原则。
并列原则核对
-/
def check_b4d71d310d83_3 : Rule := ⟨.principles, "物业管理", "遵循", "党建引领", ["业主自治", "政府监管", "专业服务", "质价相符", "公平公开", "权责一致"]⟩
theorem rule_b4d71d310d83_3 (e : Evidence) :
    review check_b4d71d310d83_3 e = .unmet ↔ gap check_b4d71d310d83_3 e :=
  gap_iff check_b4d71d310d83_3 e
example : tests check_b4d71d310d83_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第十九条（节选）　船舶向余姚江排污应当符合船舶污染物排放标准。
标准规范核对
-/
def check_9ffaadf3ac04_19 : Rule := ⟨.technical, "船舶向余姚江排污", "符合", "船舶污染物排放标准", []⟩
theorem rule_9ffaadf3ac04_19 (e : Evidence) :
    review check_9ffaadf3ac04_19 e = .unmet ↔ gap check_9ffaadf3ac04_19 e :=
  gap_iff check_9ffaadf3ac04_19 e
example : tests check_9ffaadf3ac04_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第四条（节选）　供水和节约用水工作应当遵循统一规划、城乡统筹、安全高效、综合利用的原则。
并列原则核对
-/
def check_6a34b440c0dd_4 : Rule := ⟨.principles, "供水和节约用水工作", "遵循", "统一规划", ["城乡统筹", "安全高效", "综合利用"]⟩
theorem rule_6a34b440c0dd_4 (e : Evidence) :
    review check_6a34b440c0dd_4 e = .unmet ↔ gap check_6a34b440c0dd_4 e :=
  gap_iff check_6a34b440c0dd_4 e
example : tests check_6a34b440c0dd_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第六条（节选）　其他有关部门和单位编制的专项信息化发展（建设）规划，应当符合信息化发展规划的要求，
规划方案核对
-/
def check_ee8ab006d478_6 : Rule := ⟨.planning, "其他有关部门和单位编制的专项信息化发展（建设）规划，", "符合", "信息化发展规划的要求", []⟩
theorem rule_ee8ab006d478_6 (e : Evidence) :
    review check_ee8ab006d478_6 e = .unmet ↔ gap check_ee8ab006d478_6 e :=
  gap_iff check_ee8ab006d478_6 e
example : tests check_ee8ab006d478_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第十九条（节选）　企业从事电子信息产品设计制造、软件开发等活动，应当执行国家、行业及地方规定的强制性标准。
标准规范核对
-/
def check_ee8ab006d478_19 : Rule := ⟨.technical, "企业从事电子信息产品设计制造、软件开发等活动，", "执行", "国家、行业及地方规定的强制性标准", []⟩
theorem rule_ee8ab006d478_19 (e : Evidence) :
    review check_ee8ab006d478_19 e = .unmet ↔ gap check_ee8ab006d478_19 e :=
  gap_iff check_ee8ab006d478_19 e
example : tests check_ee8ab006d478_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第三条（节选）　停车场的规划、建设和管理应当遵循政府主导、统筹规划、配套建设、有效管理、方便群众和谁投资、谁受益的原则。
并列原则核对
-/
def check_26dac7a75827_3 : Rule := ⟨.principles, "停车场的规划、建设和管理", "遵循", "政府主导", ["统筹规划", "配套建设", "有效管理", "方便群众和谁投资", "谁受益"]⟩
theorem rule_26dac7a75827_3 (e : Evidence) :
    review check_26dac7a75827_3 e = .unmet ↔ gap check_26dac7a75827_3 e :=
  gap_iff check_26dac7a75827_3 e
example : tests check_26dac7a75827_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第五条（节选）　公共汽车客运经营应当遵循统一管理、公平竞争、安全营运、优质服务、便利公众的原则。
并列原则核对
-/
def check_0c395085d9ab_5 : Rule := ⟨.principles, "公共汽车客运经营", "遵循", "统一管理", ["公平竞争", "安全营运", "优质服务", "便利公众"]⟩
theorem rule_0c395085d9ab_5 (e : Evidence) :
    review check_0c395085d9ab_5 e = .unmet ↔ gap check_0c395085d9ab_5 e :=
  gap_iff check_0c395085d9ab_5 e
example : tests check_0c395085d9ab_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第三十六条（节选）　在公共汽车线路站牌、候车亭设置广告，应当符合国家和省有关广告管理和公共汽车场站设施管理的规定。
规定要求核对
-/
def check_0c395085d9ab_36 : Rule := ⟨.provisions, "在公共汽车线路站牌、候车亭设置广告，", "符合", "国家和省有关广告管理和公共汽车场站设施管理的规定", []⟩
theorem rule_0c395085d9ab_36 (e : Evidence) :
    review check_0c395085d9ab_36 e = .unmet ↔ gap check_0c395085d9ab_36 e :=
  gap_iff check_0c395085d9ab_36 e
example : tests check_0c395085d9ab_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第十三条（节选）　再生资源分拣中心、再生资源循环利用综合产业园区等建设项目应当符合国家基本建设程序、规范标准以及生态环境保护、安全生产、消防和市容环境卫生管理等规定。
规定要求核对
-/
def check_d560f8826a40_13 : Rule := ⟨.provisions, "再生资源分拣中心、再生资源循环利用综合产业园区等建设项目", "符合", "国家基本建设程序、规范标准以及生态环境保护、安全生产、消防和市容环境卫生管理等规定", []⟩
theorem rule_d560f8826a40_13 (e : Evidence) :
    review check_d560f8826a40_13 e = .unmet ↔ gap check_d560f8826a40_13 e :=
  gap_iff check_d560f8826a40_13 e
example : tests check_d560f8826a40_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第四条（节选）　出租汽车管理应当遵循调控有力、管理规范、公正公平、方便公众的原则。
并列原则核对
-/
def check_3235b669d0ec_4 : Rule := ⟨.principles, "出租汽车管理", "遵循", "调控有力", ["管理规范", "公正公平", "方便公众"]⟩
theorem rule_3235b669d0ec_4 (e : Evidence) :
    review check_3235b669d0ec_4 e = .unmet ↔ gap check_3235b669d0ec_4 e :=
  gap_iff check_3235b669d0ec_4 e
example : tests check_3235b669d0ec_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第十八条（节选）　历史文化街区、名镇、名村建设控制地带内的土地利用和建设活动，应当符合保护规划的要求，
规划方案核对
-/
def check_584f3ba643b1_18 : Rule := ⟨.planning, "历史文化街区、名镇、名村建设控制地带内的土地利用和建设活动，", "符合", "保护规划的要求", []⟩
theorem rule_584f3ba643b1_18 (e : Evidence) :
    review check_584f3ba643b1_18 e = .unmet ↔ gap check_584f3ba643b1_18 e :=
  gap_iff check_584f3ba643b1_18 e
example : tests check_584f3ba643b1_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第四十二条（节选）　历史文化名镇、名村因保护需要另行择地新建村（居）民居住区的，其新村建设规划以及建设方案应当符合保护规划的要求，
规划方案核对
-/
def check_584f3ba643b1_42 : Rule := ⟨.planning, "历史文化名镇、名村因保护需要另行择地新建村（居）民居住区的，其新村建设规划以及建设方案", "符合", "保护规划的要求", []⟩
theorem rule_584f3ba643b1_42 (e : Evidence) :
    review check_584f3ba643b1_42 e = .unmet ↔ gap check_584f3ba643b1_42 e :=
  gap_iff check_584f3ba643b1_42 e
example : tests check_584f3ba643b1_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第十条（节选）　编制国土空间规划，应当符合法律、法规和国家相关规定，
规定要求核对
-/
def check_b3a1bd18e58b_10 : Rule := ⟨.provisions, "编制国土空间规划，", "符合", "法律、法规和国家相关规定", []⟩
theorem rule_b3a1bd18e58b_10 (e : Evidence) :
    review check_b3a1bd18e58b_10 e = .unmet ↔ gap check_b3a1bd18e58b_10 e :=
  gap_iff check_b3a1bd18e58b_10 e
example : tests check_b3a1bd18e58b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第十五条（节选）　相关专项规划应当遵循国土空间总体规划，
规划方案核对
-/
def check_b3a1bd18e58b_15 : Rule := ⟨.planning, "相关专项规划", "遵循", "国土空间总体规划", []⟩
theorem rule_b3a1bd18e58b_15 (e : Evidence) :
    review check_b3a1bd18e58b_15 e = .unmet ↔ gap check_b3a1bd18e58b_15 e :=
  gap_iff check_b3a1bd18e58b_15 e
example : tests check_b3a1bd18e58b_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第四条（节选）　地理信息资源管理应当遵循统筹规划、集约建设、统一标准、共享开放、实用高效、保障安全的原则，
并列原则核对
-/
def check_e85c6ecd56fb_4 : Rule := ⟨.principles, "地理信息资源管理", "遵循", "统筹规划", ["集约建设", "统一标准", "共享开放", "实用高效", "保障安全"]⟩
theorem rule_e85c6ecd56fb_4 (e : Evidence) :
    review check_e85c6ecd56fb_4 e = .unmet ↔ gap check_e85c6ecd56fb_4 e :=
  gap_iff check_e85c6ecd56fb_4 e
example : tests check_e85c6ecd56fb_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第九条（节选）　其他单位和个人采集地理信息数据应当符合法律、法规的规定。
规定要求核对
-/
def check_e85c6ecd56fb_9 : Rule := ⟨.provisions, "其他单位和个人采集地理信息数据", "符合", "法律、法规的规定", []⟩
theorem rule_e85c6ecd56fb_9 (e : Evidence) :
    review check_e85c6ecd56fb_9 e = .unmet ↔ gap check_e85c6ecd56fb_9 e :=
  gap_iff check_e85c6ecd56fb_9 e
example : tests check_e85c6ecd56fb_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第十二条（节选）　有关部门和单位采集、获取、归集、汇集地理信息数据，应当遵守合法、必要、适度的原则。
并列原则核对
-/
def check_e85c6ecd56fb_12 : Rule := ⟨.principles, "有关部门和单位采集、获取、归集、汇集地理信息数据，", "遵守", "合法", ["必要", "适度"]⟩
theorem rule_e85c6ecd56fb_12 (e : Evidence) :
    review check_e85c6ecd56fb_12 e = .unmet ↔ gap check_e85c6ecd56fb_12 e :=
  gap_iff check_e85c6ecd56fb_12 e
example : tests check_e85c6ecd56fb_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第四十一条（节选）　原址重建的建设方案应当满足现行的结构设计安全标准，
标准规范核对
-/
def check_2106932b6914_41 : Rule := ⟨.technical, "原址重建的建设方案", "满足", "现行的结构设计安全标准", []⟩
theorem rule_2106932b6914_41 (e : Evidence) :
    review check_2106932b6914_41 e = .unmet ↔ gap check_2106932b6914_41 e :=
  gap_iff check_2106932b6914_41 e
example : tests check_2106932b6914_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第十九条（节选）　城市绿地建设工程的设计，应当遵循国家有关城市绿化设计规范和技术标准，
标准规范核对
-/
def check_ff74d3ef57ae_19 : Rule := ⟨.technical, "城市绿地建设工程的设计，", "遵循", "国家有关城市绿化设计规范和技术标准", []⟩
theorem rule_ff74d3ef57ae_19 (e : Evidence) :
    review check_ff74d3ef57ae_19 e = .unmet ↔ gap check_ff74d3ef57ae_19 e :=
  gap_iff check_ff74d3ef57ae_19 e
example : tests check_ff74d3ef57ae_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第十四条（节选）　学校的举办者提供的校舍、场地、其他教育教学设施和生活设施必须符合国家安全标准。
标准规范核对
-/
def check_d0bbd11e06a9_14 : Rule := ⟨.technical, "学校的举办者提供的校舍、场地、其他教育教学设施和生活设施", "符合", "国家安全标准", []⟩
theorem rule_d0bbd11e06a9_14 (e : Evidence) :
    review check_d0bbd11e06a9_14 e = .unmet ↔ gap check_d0bbd11e06a9_14 e :=
  gap_iff check_d0bbd11e06a9_14 e
example : tests check_d0bbd11e06a9_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第十七条（节选）　学校和其他服务机构向学生和教职员工提供的食品、药品、生活用品等，应当符合国家和行业有关标准。
标准规范核对
-/
def check_d0bbd11e06a9_17 : Rule := ⟨.technical, "学校和其他服务机构向学生和教职员工提供的食品、药品、生活用品等，", "符合", "国家和行业有关标准", []⟩
theorem rule_d0bbd11e06a9_17 (e : Evidence) :
    review check_d0bbd11e06a9_17 e = .unmet ↔ gap check_d0bbd11e06a9_17 e :=
  gap_iff check_d0bbd11e06a9_17 e
example : tests check_d0bbd11e06a9_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第三条（节选）　宗教活动场所应当遵守宪法、法律、法规和规章，
规定要求核对
-/
def check_674c77bc9eb8_3 : Rule := ⟨.provisions, "宗教活动场所", "遵守", "宪法、法律、法规和规章", []⟩
theorem rule_674c77bc9eb8_3 (e : Evidence) :
    review check_674c77bc9eb8_3 e = .unmet ↔ gap check_674c77bc9eb8_3 e :=
  gap_iff check_674c77bc9eb8_3 e
example : tests check_674c77bc9eb8_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第九条（节选）　宗教活动场所应当遵守宗教团体制定的规章制度。
规定要求核对
-/
def check_674c77bc9eb8_9 : Rule := ⟨.provisions, "宗教活动场所", "遵守", "宗教团体制定的规章制度", []⟩
theorem rule_674c77bc9eb8_9 (e : Evidence) :
    review check_674c77bc9eb8_9 e = .unmet ↔ gap check_674c77bc9eb8_9 e :=
  gap_iff check_674c77bc9eb8_9 e
example : tests check_674c77bc9eb8_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第二十四条（节选）　主要道路两侧和广场上的候车亭、岗亭、信息亭、报刊亭、公用电话亭、邮政信箱、箱式变电间、有线电视端子箱等公用设施，应当符合城市容貌标准，
标准规范核对
-/
def check_df9634484fae_24 : Rule := ⟨.technical, "主要道路两侧和广场上的候车亭、岗亭、信息亭、报刊亭、公用电话亭、邮政信箱、箱式变电间、有线电视端子箱等公用设施，", "符合", "城市容貌标准", []⟩
theorem rule_df9634484fae_24 (e : Evidence) :
    review check_df9634484fae_24 e = .unmet ↔ gap check_df9634484fae_24 e :=
  gap_iff check_df9634484fae_24 e
example : tests check_df9634484fae_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第二十六条（节选）　排油烟口、排污水口的设置应当符合规划设计要求和城市容貌标准。
标准规范核对
-/
def check_df9634484fae_26 : Rule := ⟨.technical, "排油烟口、排污水口的设置", "符合", "规划设计要求和城市容貌标准", []⟩
theorem rule_df9634484fae_26 (e : Evidence) :
    review check_df9634484fae_26 e = .unmet ↔ gap check_df9634484fae_26 e :=
  gap_iff check_df9634484fae_26 e
example : tests check_df9634484fae_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第四十三条（节选）　生活垃圾处置应当遵循减量化、资源化、无害化的原则，
并列原则核对
-/
def check_df9634484fae_43 : Rule := ⟨.principles, "生活垃圾处置", "遵循", "减量化", ["资源化", "无害化"]⟩
theorem rule_df9634484fae_43 (e : Evidence) :
    review check_df9634484fae_43 e = .unmet ↔ gap check_df9634484fae_43 e :=
  gap_iff check_df9634484fae_43 e
example : tests check_df9634484fae_43 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第五十条（节选）　建筑垃圾处置应当遵循减量化、资源化、无害化、建筑垃圾产生者承担处置责任的原则。
并列原则核对
-/
def check_df9634484fae_50 : Rule := ⟨.principles, "建筑垃圾处置", "遵循", "减量化", ["资源化", "无害化", "建筑垃圾产生者承担处置责任"]⟩
theorem rule_df9634484fae_50 (e : Evidence) :
    review check_df9634484fae_50 e = .unmet ↔ gap check_df9634484fae_50 e :=
  gap_iff check_df9634484fae_50 e
example : tests check_df9634484fae_50 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第八条（节选）　编制市政设施专项规划，应当遵循城乡统筹、合理布局的原则，
并列原则核对
-/
def check_d9814042bbfa_8 : Rule := ⟨.principles, "编制市政设施专项规划，", "遵循", "城乡统筹", ["合理布局"]⟩
theorem rule_d9814042bbfa_8 (e : Evidence) :
    review check_d9814042bbfa_8 e = .unmet ↔ gap check_d9814042bbfa_8 e :=
  gap_iff check_d9814042bbfa_8 e
example : tests check_d9814042bbfa_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第四十三条（节选）　建设城市照明设施，应当符合国家节能和环保的有关技术标准和规范，
规定要求核对
-/
def check_d9814042bbfa_43 : Rule := ⟨.provisions, "建设城市照明设施，", "符合", "国家节能和环保的有关技术标准和规范", []⟩
theorem rule_d9814042bbfa_43 (e : Evidence) :
    review check_d9814042bbfa_43 e = .unmet ↔ gap check_d9814042bbfa_43 e :=
  gap_iff check_d9814042bbfa_43 e
example : tests check_d9814042bbfa_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第十八条（节选）　广播电视台（站）和广播电视网络运营单位应当遵守广告审查和播放管理制度，
规定要求核对
-/
def check_645e77e2a964_18 : Rule := ⟨.provisions, "广播电视台（站）和广播电视网络运营单位", "遵守", "广告审查和播放管理制度", []⟩
theorem rule_645e77e2a964_18 (e : Evidence) :
    review check_645e77e2a964_18 e = .unmet ↔ gap check_645e77e2a964_18 e :=
  gap_iff check_645e77e2a964_18 e
example : tests check_645e77e2a964_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第四十一条（节选）　资源化利用企业生产和销售的建筑垃圾再生产品应当符合产品质量标准，
标准规范核对
-/
def check_4308aac2db1e_41 : Rule := ⟨.technical, "资源化利用企业生产和销售的建筑垃圾再生产品", "符合", "产品质量标准", []⟩
theorem rule_4308aac2db1e_41 (e : Evidence) :
    review check_4308aac2db1e_41 e = .unmet ↔ gap check_4308aac2db1e_41 e :=
  gap_iff check_4308aac2db1e_41 e
example : tests check_4308aac2db1e_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第三条（节选）　征地房屋补偿应当遵循依法公开、公平合理的原则，
并列原则核对
-/
def check_1c9aab94460e_3 : Rule := ⟨.principles, "征地房屋补偿", "遵循", "依法公开", ["公平合理"]⟩
theorem rule_1c9aab94460e_3 (e : Evidence) :
    review check_1c9aab94460e_3 e = .unmet ↔ gap check_1c9aab94460e_3 e :=
  gap_iff check_1c9aab94460e_3 e
example : tests check_1c9aab94460e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第三十九条（节选）　迁建安置选址应当符合国土空间规划。
规划方案核对
-/
def check_1c9aab94460e_39 : Rule := ⟨.planning, "迁建安置选址", "符合", "国土空间规划", []⟩
theorem rule_1c9aab94460e_39 (e : Evidence) :
    review check_1c9aab94460e_39 e = .unmet ↔ gap check_1c9aab94460e_39 e :=
  gap_iff check_1c9aab94460e_39 e
example : tests check_1c9aab94460e_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第四条（节选）　慈城古县城的保护管理应当遵循科学规划、有效保护、依法管理、合理利用的原则。
并列原则核对
-/
def check_8d7238f19493_4 : Rule := ⟨.principles, "慈城古县城的保护管理", "遵循", "科学规划", ["有效保护", "依法管理", "合理利用"]⟩
theorem rule_8d7238f19493_4 (e : Evidence) :
    review check_8d7238f19493_4 e = .unmet ↔ gap check_8d7238f19493_4 e :=
  gap_iff check_8d7238f19493_4 e
example : tests check_8d7238f19493_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第十三条（节选）　慈城古县城内历史建筑和传统建筑的维护和修缮应当符合保护规划的要求，
规划方案核对
-/
def check_8d7238f19493_13 : Rule := ⟨.planning, "慈城古县城内历史建筑和传统建筑的维护和修缮", "符合", "保护规划的要求", []⟩
theorem rule_8d7238f19493_13 (e : Evidence) :
    review check_8d7238f19493_13 e = .unmet ↔ gap check_8d7238f19493_13 e :=
  gap_iff check_8d7238f19493_13 e
example : tests check_8d7238f19493_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第五条（节选）　从事房地产中介服务活动，应当遵守法律、法规的规定；
规定要求核对
-/
def check_985123821291_5 : Rule := ⟨.provisions, "从事房地产中介服务活动，", "遵守", "法律、法规的规定", []⟩
theorem rule_985123821291_5 (e : Evidence) :
    review check_985123821291_5 e = .unmet ↔ gap check_985123821291_5 e :=
  gap_iff check_985123821291_5 e
example : tests check_985123821291_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第四条（节选）　数据应用促进工作应当坚持统筹规划、创新引领、共享共用、繁荣业态、融合发展、保障安全的原则。
并列原则核对
-/
def check_17a0f069791d_4 : Rule := ⟨.principles, "数据应用促进工作", "坚持", "统筹规划", ["创新引领", "共享共用", "繁荣业态", "融合发展", "保障安全"]⟩
theorem rule_17a0f069791d_4 (e : Evidence) :
    review check_17a0f069791d_4 e = .unmet ↔ gap check_17a0f069791d_4 e :=
  gap_iff check_17a0f069791d_4 e
example : tests check_17a0f069791d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第五条（节选）　社会资金的使用和管理应当遵循国家和省有关规定，
规定要求核对
-/
def check_d78dbc6c625a_5 : Rule := ⟨.provisions, "社会资金的使用和管理", "遵循", "国家和省有关规定", []⟩
theorem rule_d78dbc6c625a_5 (e : Evidence) :
    review check_d78dbc6c625a_5 e = .unmet ↔ gap check_d78dbc6c625a_5 e :=
  gap_iff check_d78dbc6c625a_5 e
example : tests check_d78dbc6c625a_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文节选
第三条（节选）　在房屋建筑、市政设施、交通工程、水利设施、线路管道工程以及建筑物拆除等建筑施工过程中排放噪声，应当符合建筑施工场界噪声排放等标准以及有关法律、法规、规章的要求。
规定要求核对
-/
def check_ded307e0fa1f_3 : Rule := ⟨.provisions, "在房屋建筑、市政设施、交通工程、水利设施、线路管道工程以及建筑物拆除等建筑施工过程中排放噪声，", "符合", "建筑施工场界噪声排放等标准以及有关法律、法规、规章的要求", []⟩
theorem rule_ded307e0fa1f_3 (e : Evidence) :
    review check_ded307e0fa1f_3 e = .unmet ↔ gap check_ded307e0fa1f_3 e :=
  gap_iff check_ded307e0fa1f_3 e
example : tests check_ded307e0fa1f_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第三条（节选）　旅游景区及相关旅游资源的管理应当坚持科学规划、合理开发、严格保护、永续利用的原则，
并列原则核对
-/
def check_3973bc4a6843_3 : Rule := ⟨.principles, "旅游景区及相关旅游资源的管理", "坚持", "科学规划", ["合理开发", "严格保护", "永续利用"]⟩
theorem rule_3973bc4a6843_3 (e : Evidence) :
    review check_3973bc4a6843_3 e = .unmet ↔ gap check_3973bc4a6843_3 e :=
  gap_iff check_3973bc4a6843_3 e
example : tests check_3973bc4a6843_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第七条（节选）　旅游发展规划应当符合城乡规划，
规划方案核对
-/
def check_3973bc4a6843_7 : Rule := ⟨.planning, "旅游发展规划", "符合", "城乡规划", []⟩
theorem rule_3973bc4a6843_7 (e : Evidence) :
    review check_3973bc4a6843_7 e = .unmet ↔ gap check_3973bc4a6843_7 e :=
  gap_iff check_3973bc4a6843_7 e
example : tests check_3973bc4a6843_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第九条（节选）　旅游景区建设，应当符合旅游发展规划和相关保护规划的要求，
规划方案核对
-/
def check_3973bc4a6843_9 : Rule := ⟨.planning, "旅游景区建设，", "符合", "旅游发展规划和相关保护规划的要求", []⟩
theorem rule_3973bc4a6843_9 (e : Evidence) :
    review check_3973bc4a6843_9 e = .unmet ↔ gap check_3973bc4a6843_9 e :=
  gap_iff check_3973bc4a6843_9 e
example : tests check_3973bc4a6843_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第三十五条（节选）　向社会公布档案，应当遵守国家保密规定，
规定要求核对
-/
def check_3cae32e0732e_35 : Rule := ⟨.provisions, "向社会公布档案，", "遵守", "国家保密规定", []⟩
theorem rule_3cae32e0732e_35 (e : Evidence) :
    review check_3cae32e0732e_35 e = .unmet ↔ gap check_3cae32e0732e_35 e :=
  gap_iff check_3cae32e0732e_35 e
example : tests check_3cae32e0732e_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第十四条（节选）　举行丧事活动应当遵守城市市容、环境卫生和交通管理的规定，
规定要求核对
-/
def check_75aea8d96bfc_14 : Rule := ⟨.provisions, "举行丧事活动", "遵守", "城市市容、环境卫生和交通管理的规定", []⟩
theorem rule_75aea8d96bfc_14 (e : Evidence) :
    review check_75aea8d96bfc_14 e = .unmet ↔ gap check_75aea8d96bfc_14 e :=
  gap_iff check_75aea8d96bfc_14 e
example : tests check_75aea8d96bfc_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第六条（节选）　民办学校的设立应当符合当地的教育需求和教育事业发展总体规划，
规划方案核对
-/
def check_3ee3c60b51c1_6 : Rule := ⟨.planning, "民办学校的设立", "符合", "当地的教育需求和教育事业发展总体规划", []⟩
theorem rule_3ee3c60b51c1_6 (e : Evidence) :
    review check_3ee3c60b51c1_6 e = .unmet ↔ gap check_3ee3c60b51c1_6 e :=
  gap_iff check_3ee3c60b51c1_6 e
example : tests check_3ee3c60b51c1_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第三条（节选）　气候资源开发利用和保护应当遵循统筹规划、科学开发、合理利用、保护优先的原则。
并列原则核对
-/
def check_ef22c24a3374_3 : Rule := ⟨.principles, "气候资源开发利用和保护", "遵循", "统筹规划", ["科学开发", "合理利用", "保护优先"]⟩
theorem rule_ef22c24a3374_3 (e : Evidence) :
    review check_ef22c24a3374_3 e = .unmet ↔ gap check_ef22c24a3374_3 e :=
  gap_iff check_ef22c24a3374_3 e
example : tests check_ef22c24a3374_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第三条（节选）　燃气管理工作应当遵循统筹规划、保障安全、确保供应、规范经营和使用、节能高效的原则。
并列原则核对
-/
def check_96e9ff15fea7_3 : Rule := ⟨.principles, "燃气管理工作", "遵循", "统筹规划", ["保障安全", "确保供应", "规范经营和使用", "节能高效"]⟩
theorem rule_96e9ff15fea7_3 (e : Evidence) :
    review check_96e9ff15fea7_3 e = .unmet ↔ gap check_96e9ff15fea7_3 e :=
  gap_iff check_96e9ff15fea7_3 e
example : tests check_96e9ff15fea7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第十条（节选）　燃气工程的勘察、设计、施工、监理、设备和材料的采购，应当遵循有关法律、法规、执行国家标准以及技术规范，
标准规范核对
-/
def check_96e9ff15fea7_10 : Rule := ⟨.technical, "燃气工程的勘察、设计、施工、监理、设备和材料的采购，", "遵循", "有关法律、法规、执行国家标准以及技术规范", []⟩
theorem rule_96e9ff15fea7_10 (e : Evidence) :
    review check_96e9ff15fea7_10 e = .unmet ↔ gap check_96e9ff15fea7_10 e :=
  gap_iff check_96e9ff15fea7_10 e
example : tests check_96e9ff15fea7_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第七条（节选）　生产经营单位的生产经营场所、设施设备布局应当符合安全防护距离的要求，
规定要求核对
-/
def check_5502998de470_7 : Rule := ⟨.provisions, "生产经营单位的生产经营场所、设施设备布局", "符合", "安全防护距离的要求", []⟩
theorem rule_5502998de470_7 (e : Evidence) :
    review check_5502998de470_7 e = .unmet ↔ gap check_5502998de470_7 e :=
  gap_iff check_5502998de470_7 e
example : tests check_5502998de470_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第十九条（节选）　餐饮服务生产经营单位燃气用具的安装、使用及其线路、管路的设计、敷设、维护保养、检测应当符合消防技术标准和管理规定，
规定要求核对
-/
def check_5502998de470_19 : Rule := ⟨.provisions, "餐饮服务生产经营单位燃气用具的安装、使用及其线路、管路的设计、敷设、维护保养、检测", "符合", "消防技术标准和管理规定", []⟩
theorem rule_5502998de470_19 (e : Evidence) :
    review check_5502998de470_19 e = .unmet ↔ gap check_5502998de470_19 e :=
  gap_iff check_5502998de470_19 e
example : tests check_5502998de470_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第九条（节选）　三江河道建设、整治、保护、利用和管理应当遵循甬江流域综合规划以及防洪治涝、清淤疏浚、干流堤线、水域保护等专业规划。
规划方案核对
-/
def check_786be5bc8a2a_9 : Rule := ⟨.planning, "三江河道建设、整治、保护、利用和管理", "遵循", "甬江流域综合规划以及防洪治涝、清淤疏浚、干流堤线、水域保护等专业规划", []⟩
theorem rule_786be5bc8a2a_9 (e : Evidence) :
    review check_786be5bc8a2a_9 e = .unmet ↔ gap check_786be5bc8a2a_9 e :=
  gap_iff check_786be5bc8a2a_9 e
example : tests check_786be5bc8a2a_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第十五条（节选）　在三江河道管理范围内建设防洪工程和其他水工程，应当符合流域综合规划和防洪规划，
规划方案核对
-/
def check_786be5bc8a2a_15 : Rule := ⟨.planning, "在三江河道管理范围内建设防洪工程和其他水工程，", "符合", "流域综合规划和防洪规划", []⟩
theorem rule_786be5bc8a2a_15 (e : Evidence) :
    review check_786be5bc8a2a_15 e = .unmet ↔ gap check_786be5bc8a2a_15 e :=
  gap_iff check_786be5bc8a2a_15 e
example : tests check_786be5bc8a2a_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第十六条（节选）　在三江河道管理范围内修建开发水利、防治水害、整治河道的各类工程和跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线等建（构）筑物及设施，应当符合防洪要求、河道专业规划和相关技术标准、技术规范，
标准规范核对
-/
def check_786be5bc8a2a_16 : Rule := ⟨.technical, "在三江河道管理范围内修建开发水利、防治水害、整治河道的各类工程和跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线等建（构）筑物及设施，", "符合", "防洪要求、河道专业规划和相关技术标准、技术规范", []⟩
theorem rule_786be5bc8a2a_16 (e : Evidence) :
    review check_786be5bc8a2a_16 e = .unmet ↔ gap check_786be5bc8a2a_16 e :=
  gap_iff check_786be5bc8a2a_16 e
example : tests check_786be5bc8a2a_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第九条（节选）　电梯机房、井道、底坑、通道等土建工程的设计和施工，应当符合法律、法规的规定和电梯安全技术规范以及其他相关设计规范。
标准规范核对
-/
def check_9d4dc449bf19_9 : Rule := ⟨.technical, "电梯机房、井道、底坑、通道等土建工程的设计和施工，", "符合", "法律、法规的规定和电梯安全技术规范以及其他相关设计规范", []⟩
theorem rule_9d4dc449bf19_9 (e : Evidence) :
    review check_9d4dc449bf19_9 e = .unmet ↔ gap check_9d4dc449bf19_9 e :=
  gap_iff check_9d4dc449bf19_9 e
example : tests check_9d4dc449bf19_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第四条（节选）　社会信用体系建设应当遵循政府推动、社会共建、统筹规划、依法实施、奖惩结合、强化应用的原则。
并列原则核对
-/
def check_ad1ef6f1b9bd_4 : Rule := ⟨.principles, "社会信用体系建设", "遵循", "政府推动", ["社会共建", "统筹规划", "依法实施", "奖惩结合", "强化应用"]⟩
theorem rule_ad1ef6f1b9bd_4 (e : Evidence) :
    review check_ad1ef6f1b9bd_4 e = .unmet ↔ gap check_ad1ef6f1b9bd_4 e :=
  gap_iff check_ad1ef6f1b9bd_4 e
example : tests check_ad1ef6f1b9bd_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第九条（节选）　精神卫生医疗机构的设置，应当符合国务院《医疗机构管理条例》的规定。
规定要求核对
-/
def check_37398e1d1bef_9 : Rule := ⟨.provisions, "精神卫生医疗机构的设置，", "符合", "国务院《医疗机构管理条例》的规定", []⟩
theorem rule_37398e1d1bef_9 (e : Evidence) :
    review check_37398e1d1bef_9 e = .unmet ↔ gap check_37398e1d1bef_9 e :=
  gap_iff check_37398e1d1bef_9 e
example : tests check_37398e1d1bef_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第二十二条（节选）　终身教育机构教师和管理人员的配备应当符合国家和省有关规定。
规定要求核对
-/
def check_c6d7483ef278_22 : Rule := ⟨.provisions, "终身教育机构教师和管理人员的配备", "符合", "国家和省有关规定", []⟩
theorem rule_c6d7483ef278_22 (e : Evidence) :
    review check_c6d7483ef278_22 e = .unmet ↔ gap check_c6d7483ef278_22 e :=
  gap_iff check_c6d7483ef278_22 e
example : tests check_c6d7483ef278_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第四条（节选）　职业教育校企合作应当遵循育人为本、自愿协商、优势互补、互惠共享的原则，
并列原则核对
-/
def check_e16403980e23_4 : Rule := ⟨.principles, "职业教育校企合作", "遵循", "育人为本", ["自愿协商", "优势互补", "互惠共享"]⟩
theorem rule_e16403980e23_4 (e : Evidence) :
    review check_e16403980e23_4 e = .unmet ↔ gap check_e16403980e23_4 e :=
  gap_iff check_e16403980e23_4 e
example : tests check_e16403980e23_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第十四条（节选）　生产过程中耗能高的产品的生产单位，应当执行国家和省规定的单位产品能耗限额标准。
标准规范核对
-/
def check_1787aa1f89ec_14 : Rule := ⟨.technical, "生产过程中耗能高的产品的生产单位，", "执行", "国家和省规定的单位产品能耗限额标准", []⟩
theorem rule_1787aa1f89ec_14 (e : Evidence) :
    review check_1787aa1f89ec_14 e = .unmet ↔ gap check_1787aa1f89ec_14 e :=
  gap_iff check_1787aa1f89ec_14 e
example : tests check_1787aa1f89ec_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第四条（节选）　菜市场的建设和管理应当遵循统一规划、规范管理、市场运作、政府扶持的原则，
并列原则核对
-/
def check_e4bc445c2a98_4 : Rule := ⟨.principles, "菜市场的建设和管理", "遵循", "统一规划", ["规范管理", "市场运作", "政府扶持"]⟩
theorem rule_e4bc445c2a98_4 (e : Evidence) :
    review check_e4bc445c2a98_4 e = .unmet ↔ gap check_e4bc445c2a98_4 e :=
  gap_iff check_e4bc445c2a98_4 e
example : tests check_e4bc445c2a98_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第八条（节选）　本市生产、销售的非机动车应当符合相关技术标准。
标准规范核对
-/
def check_019cb12078a6_8 : Rule := ⟨.technical, "本市生产、销售的非机动车", "符合", "相关技术标准", []⟩
theorem rule_019cb12078a6_8 (e : Evidence) :
    review check_019cb12078a6_8 e = .unmet ↔ gap check_019cb12078a6_8 e :=
  gap_iff check_019cb12078a6_8 e
example : tests check_019cb12078a6_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第三条（节选）　新区的开发建设应当坚持改革创新、先行先试、生态环保、宜居宜业、科学发展、融合发展的原则，
并列原则核对
-/
def check_434b2668630b_3 : Rule := ⟨.principles, "新区的开发建设", "坚持", "改革创新", ["先行先试", "生态环保", "宜居宜业", "科学发展", "融合发展"]⟩
theorem rule_434b2668630b_3 (e : Evidence) :
    review check_434b2668630b_3 e = .unmet ↔ gap check_434b2668630b_3 e :=
  gap_iff check_434b2668630b_3 e
example : tests check_434b2668630b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
