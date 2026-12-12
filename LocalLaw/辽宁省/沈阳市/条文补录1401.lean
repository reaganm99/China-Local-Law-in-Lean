import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第十九条（节选）　历史城区、历史文化街区、历史文化名村建设控制地带内的新建建筑物、构筑物，应当符合保护规划确定的建设控制要求。
规定要求核对
-/
def check_cdd50cb917f6_19 : Rule := ⟨.provisions, "历史城区、历史文化街区、历史文化名村建设控制地带内的新建建筑物、构筑物，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_cdd50cb917f6_19 (e : Evidence) :
    review check_cdd50cb917f6_19 e = .unmet ↔ gap check_cdd50cb917f6_19 e :=
  gap_iff check_cdd50cb917f6_19 e
example : tests check_cdd50cb917f6_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第十一条（节选）　公共体育设施的设计，应当符合国家规定的技术规范。
标准规范核对
-/
def check_e2642e249346_11 : Rule := ⟨.technical, "公共体育设施的设计，", "符合", "国家规定的技术规范", []⟩
theorem rule_e2642e249346_11 (e : Evidence) :
    review check_e2642e249346_11 e = .unmet ↔ gap check_e2642e249346_11 e :=
  gap_iff check_e2642e249346_11 e
example : tests check_e2642e249346_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第五条（节选）　公路路政管理工作应当遵循统一管理、分级负责、依法行政的原则。
并列原则核对
-/
def check_1dd93ce1ee1b_5 : Rule := ⟨.principles, "公路路政管理工作", "遵循", "统一管理", ["分级负责", "依法行政"]⟩
theorem rule_1dd93ce1ee1b_5 (e : Evidence) :
    review check_1dd93ce1ee1b_5 e = .unmet ↔ gap check_1dd93ce1ee1b_5 e :=
  gap_iff check_1dd93ce1ee1b_5 e
example : tests check_1dd93ce1ee1b_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第五条（节选）　再生资源的回收利用管理，应当坚持统筹规划、合理布局的原则，
并列原则核对
-/
def check_66861cdfde92_5 : Rule := ⟨.principles, "再生资源的回收利用管理，", "坚持", "统筹规划", ["合理布局"]⟩
theorem rule_66861cdfde92_5 (e : Evidence) :
    review check_66861cdfde92_5 e = .unmet ↔ gap check_66861cdfde92_5 e :=
  gap_iff check_66861cdfde92_5 e
example : tests check_66861cdfde92_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第二十条（节选）　再生资源的处理、收集、储存、运输等过程，应当遵守国家相关污染防治标准和技术规范。
标准规范核对
-/
def check_66861cdfde92_20 : Rule := ⟨.technical, "再生资源的处理、收集、储存、运输等过程，", "遵守", "国家相关污染防治标准和技术规范", []⟩
theorem rule_66861cdfde92_20 (e : Evidence) :
    review check_66861cdfde92_20 e = .unmet ↔ gap check_66861cdfde92_20 e :=
  gap_iff check_66861cdfde92_20 e
example : tests check_66861cdfde92_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第七条（节选）　农田水利工程设施建设应当遵守国家、省规定的相关建设程序和项目管理要求。
规定要求核对
-/
def check_3bf5821a4a0a_7 : Rule := ⟨.provisions, "农田水利工程设施建设", "遵守", "国家、省规定的相关建设程序和项目管理要求", []⟩
theorem rule_3bf5821a4a0a_7 (e : Evidence) :
    review check_3bf5821a4a0a_7 e = .unmet ↔ gap check_3bf5821a4a0a_7 e :=
  gap_iff check_3bf5821a4a0a_7 e
example : tests check_3bf5821a4a0a_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第六条（节选）　发展地铁事业应当遵循政府主导、优先发展、科学规划、多元投资、综合开发、安全运营、规范服务的原则。
并列原则核对
-/
def check_7cf88e5d32b3_6 : Rule := ⟨.principles, "发展地铁事业", "遵循", "政府主导", ["优先发展", "科学规划", "多元投资", "综合开发", "安全运营", "规范服务"]⟩
theorem rule_7cf88e5d32b3_6 (e : Evidence) :
    review check_7cf88e5d32b3_6 e = .unmet ↔ gap check_7cf88e5d32b3_6 e :=
  gap_iff check_7cf88e5d32b3_6 e
example : tests check_7cf88e5d32b3_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第八条（节选）　地铁规划应当符合国民经济和社会发展规划、城市总体规划，
规划方案核对
-/
def check_7cf88e5d32b3_8 : Rule := ⟨.planning, "地铁规划", "符合", "国民经济和社会发展规划、城市总体规划", []⟩
theorem rule_7cf88e5d32b3_8 (e : Evidence) :
    review check_7cf88e5d32b3_8 e = .unmet ↔ gap check_7cf88e5d32b3_8 e :=
  gap_iff check_7cf88e5d32b3_8 e
example : tests check_7cf88e5d32b3_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第十五条（节选）　地下空间的开发和利用应当符合城乡规划，
规划方案核对
-/
def check_3b41a35a9a30_15 : Rule := ⟨.planning, "地下空间的开发和利用", "符合", "城乡规划", []⟩
theorem rule_3b41a35a9a30_15 (e : Evidence) :
    review check_3b41a35a9a30_15 e = .unmet ↔ gap check_3b41a35a9a30_15 e :=
  gap_iff check_3b41a35a9a30_15 e
example : tests check_3b41a35a9a30_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第三十二条（节选）　制定城市供水价格应当遵循补偿成本、合理收益、节约用水的原则。
并列原则核对
-/
def check_f2d8f4d6441a_32 : Rule := ⟨.principles, "制定城市供水价格", "遵循", "补偿成本", ["合理收益", "节约用水"]⟩
theorem rule_f2d8f4d6441a_32 (e : Evidence) :
    review check_f2d8f4d6441a_32 e = .unmet ↔ gap check_f2d8f4d6441a_32 e :=
  gap_iff check_f2d8f4d6441a_32 e
example : tests check_f2d8f4d6441a_32 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第十条（节选）　编制城市地下空间开发利用专项规划应当遵循竖向分层立体综合开发、横向相关空间连通、地面建筑与地下工程协调配合的原则，
并列原则核对
-/
def check_bb6f50f8b131_10 : Rule := ⟨.principles, "编制城市地下空间开发利用专项规划", "遵循", "竖向分层立体综合开发", ["横向相关空间连通", "地面建筑与地下工程协调配合"]⟩
theorem rule_bb6f50f8b131_10 (e : Evidence) :
    review check_bb6f50f8b131_10 e = .unmet ↔ gap check_bb6f50f8b131_10 e :=
  gap_iff check_bb6f50f8b131_10 e
example : tests check_bb6f50f8b131_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第十六条（节选）　城市地下空间建设项目的设计应当符合城市地下空间对生态保护、防水排涝、安全和设施运行、维护等方面的使用要求，
规定要求核对
-/
def check_bb6f50f8b131_16 : Rule := ⟨.provisions, "城市地下空间建设项目的设计", "符合", "城市地下空间对生态保护、防水排涝、安全和设施运行、维护等方面的使用要求", []⟩
theorem rule_bb6f50f8b131_16 (e : Evidence) :
    review check_bb6f50f8b131_16 e = .unmet ↔ gap check_bb6f50f8b131_16 e :=
  gap_iff check_bb6f50f8b131_16 e
example : tests check_bb6f50f8b131_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第十条（节选）　城市建筑物、构筑物、道路、园林绿化、公共设施、广告标志、照明、公共场所、城市水域、居住区等容貌，应当符合国家、省和本市规定的城市容貌标准。
标准规范核对
-/
def check_2f130a0cf90e_10 : Rule := ⟨.technical, "城市建筑物、构筑物、道路、园林绿化、公共设施、广告标志、照明、公共场所、城市水域、居住区等容貌，", "符合", "国家、省和本市规定的城市容貌标准", []⟩
theorem rule_2f130a0cf90e_10 (e : Evidence) :
    review check_2f130a0cf90e_10 e = .unmet ↔ gap check_2f130a0cf90e_10 e :=
  gap_iff check_2f130a0cf90e_10 e
example : tests check_2f130a0cf90e_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第二十七条（节选）　清扫保洁、清运垃圾粪便、除雪、环境卫生设施建设，应当符合国家、省和本市规定的环境卫生质量标准。
标准规范核对
-/
def check_2f130a0cf90e_27 : Rule := ⟨.technical, "清扫保洁、清运垃圾粪便、除雪、环境卫生设施建设，", "符合", "国家、省和本市规定的环境卫生质量标准", []⟩
theorem rule_2f130a0cf90e_27 (e : Evidence) :
    review check_2f130a0cf90e_27 e = .unmet ↔ gap check_2f130a0cf90e_27 e :=
  gap_iff check_2f130a0cf90e_27 e
example : tests check_2f130a0cf90e_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第八条（节选）　城建档案的收集、整理、移交和接收标准应当符合国家、省的相关规定。
规定要求核对
-/
def check_0567c9cbefc0_8 : Rule := ⟨.provisions, "城建档案的收集、整理、移交和接收标准", "符合", "国家、省的相关规定", []⟩
theorem rule_0567c9cbefc0_8 (e : Evidence) :
    review check_0567c9cbefc0_8 e = .unmet ↔ gap check_0567c9cbefc0_8 e :=
  gap_iff check_0567c9cbefc0_8 e
example : tests check_0567c9cbefc0_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第二十六条（节选）　城建档案的存储、处理、传递、利用、销毁应当符合国家有关保密规定。
规定要求核对
-/
def check_0567c9cbefc0_26 : Rule := ⟨.provisions, "城建档案的存储、处理、传递、利用、销毁", "符合", "国家有关保密规定", []⟩
theorem rule_0567c9cbefc0_26 (e : Evidence) :
    review check_0567c9cbefc0_26 e = .unmet ↔ gap check_0567c9cbefc0_26 e :=
  gap_iff check_0567c9cbefc0_26 e
example : tests check_0567c9cbefc0_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第十条（节选）　城市排水应当遵循雨水、污水分流排放的原则。
并列原则核对
-/
def check_e391dbe112de_10 : Rule := ⟨.principles, "城市排水", "遵循", "雨水", ["污水分流排放"]⟩
theorem rule_e391dbe112de_10 (e : Evidence) :
    review check_e391dbe112de_10 e = .unmet ↔ gap check_e391dbe112de_10 e :=
  gap_iff check_e391dbe112de_10 e
example : tests check_e391dbe112de_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第十二条（节选）　新建、改建、扩建的城市排水工程，必须符合国家建设工程质量标准。
标准规范核对
-/
def check_e391dbe112de_12 : Rule := ⟨.technical, "新建、改建、扩建的城市排水工程，", "符合", "国家建设工程质量标准", []⟩
theorem rule_e391dbe112de_12 (e : Evidence) :
    review check_e391dbe112de_12 e = .unmet ↔ gap check_e391dbe112de_12 e :=
  gap_iff check_e391dbe112de_12 e
example : tests check_e391dbe112de_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第三十四条（节选）　机动车停放应当遵守法律、法规的规定。
规定要求核对
-/
def check_2429ea763ce3_34 : Rule := ⟨.provisions, "机动车停放", "遵守", "法律、法规的规定", []⟩
theorem rule_2429ea763ce3_34 (e : Evidence) :
    review check_2429ea763ce3_34 e = .unmet ↔ gap check_2429ea763ce3_34 e :=
  gap_iff check_2429ea763ce3_34 e
example : tests check_2429ea763ce3_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第三十六条（节选）　停车人应当遵守停车场的管理规定。
规定要求核对
-/
def check_2429ea763ce3_36 : Rule := ⟨.provisions, "停车人", "遵守", "停车场的管理规定", []⟩
theorem rule_2429ea763ce3_36 (e : Evidence) :
    review check_2429ea763ce3_36 e = .unmet ↔ gap check_2429ea763ce3_36 e :=
  gap_iff check_2429ea763ce3_36 e
example : tests check_2429ea763ce3_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第十条（节选）　城市人均公共绿地面积和绿化覆盖率、绿地率等规划指标应当符合国家有关规定。
规定要求核对
-/
def check_a1efe5e31b9a_10 : Rule := ⟨.provisions, "城市人均公共绿地面积和绿化覆盖率、绿地率等规划指标", "符合", "国家有关规定", []⟩
theorem rule_a1efe5e31b9a_10 (e : Evidence) :
    review check_a1efe5e31b9a_10 e = .unmet ↔ gap check_a1efe5e31b9a_10 e :=
  gap_iff check_a1efe5e31b9a_10 e
example : tests check_a1efe5e31b9a_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第二十六条（节选）　绿地养护应当符合城市绿化养护技术规范。
标准规范核对
-/
def check_a1efe5e31b9a_26 : Rule := ⟨.technical, "绿地养护", "符合", "城市绿化养护技术规范", []⟩
theorem rule_a1efe5e31b9a_26 (e : Evidence) :
    review check_a1efe5e31b9a_26 e = .unmet ↔ gap check_a1efe5e31b9a_26 e :=
  gap_iff check_a1efe5e31b9a_26 e
example : tests check_a1efe5e31b9a_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第十一条（节选）　城市道路的建设应当符合城市道路技术规范。
标准规范核对
-/
def check_986a460e49dd_11 : Rule := ⟨.technical, "城市道路的建设", "符合", "城市道路技术规范", []⟩
theorem rule_986a460e49dd_11 (e : Evidence) :
    review check_986a460e49dd_11 e = .unmet ↔ gap check_986a460e49dd_11 e :=
  gap_iff check_986a460e49dd_11 e
example : tests check_986a460e49dd_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第七条（节选）　幼儿园建设应当执行国家和省、市规定的设计规范和建设标准，
标准规范核对
-/
def check_7cc8d1f1f843_7 : Rule := ⟨.technical, "幼儿园建设", "执行", "国家和省、市规定的设计规范和建设标准", []⟩
theorem rule_7cc8d1f1f843_7 (e : Evidence) :
    review check_7cc8d1f1f843_7 e = .unmet ↔ gap check_7cc8d1f1f843_7 e :=
  gap_iff check_7cc8d1f1f843_7 e
example : tests check_7cc8d1f1f843_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第五条（节选）　发展工业热力应当遵循统一规划、热电联产、集中供热、配套建设、节能环保的原则。
并列原则核对
-/
def check_e37fe7aefd50_5 : Rule := ⟨.principles, "发展工业热力", "遵循", "统一规划", ["热电联产", "集中供热", "配套建设", "节能环保"]⟩
theorem rule_e37fe7aefd50_5 (e : Evidence) :
    review check_e37fe7aefd50_5 e = .unmet ↔ gap check_e37fe7aefd50_5 e :=
  gap_iff check_e37fe7aefd50_5 e
example : tests check_e37fe7aefd50_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第十三条（节选）　勘察文件应当符合国家规定的勘察深度要求，
规定要求核对
-/
def check_62c7126ac2c4_13 : Rule := ⟨.provisions, "勘察文件", "符合", "国家规定的勘察深度要求", []⟩
theorem rule_62c7126ac2c4_13 (e : Evidence) :
    review check_62c7126ac2c4_13 e = .unmet ↔ gap check_62c7126ac2c4_13 e :=
  gap_iff check_62c7126ac2c4_13 e
example : tests check_62c7126ac2c4_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第三条（节选）　建筑市场活动应当遵循依法经营、公平竞争、诚实信用的原则。
并列原则核对
-/
def check_8c80b917b285_3 : Rule := ⟨.principles, "建筑市场活动", "遵循", "依法经营", ["公平竞争", "诚实信用"]⟩
theorem rule_8c80b917b285_3 (e : Evidence) :
    review check_8c80b917b285_3 e = .unmet ↔ gap check_8c80b917b285_3 e :=
  gap_iff check_8c80b917b285_3 e
example : tests check_8c80b917b285_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第九条（节选）　新建建筑的供热设施应当符合国家现行建筑设计规范温度要求，
规定要求核对
-/
def check_8bc4ec1029c8_9 : Rule := ⟨.provisions, "新建建筑的供热设施", "符合", "国家现行建筑设计规范温度要求", []⟩
theorem rule_8bc4ec1029c8_9 (e : Evidence) :
    review check_8bc4ec1029c8_9 e = .unmet ↔ gap check_8bc4ec1029c8_9 e :=
  gap_iff check_8bc4ec1029c8_9 e
example : tests check_8bc4ec1029c8_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第二十三条（节选）　实施既有建筑节能改造，应当符合民用建筑节能强制性标准，
标准规范核对
-/
def check_55810b30d087_23 : Rule := ⟨.technical, "实施既有建筑节能改造，", "符合", "民用建筑节能强制性标准", []⟩
theorem rule_55810b30d087_23 (e : Evidence) :
    review check_55810b30d087_23 e = .unmet ↔ gap check_55810b30d087_23 e :=
  gap_iff check_55810b30d087_23 e
example : tests check_55810b30d087_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第九条（节选）　排放水污染物，应当符合水污染物排放标准、重点水污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求。
规定要求核对
-/
def check_f52b376657da_9 : Rule := ⟨.provisions, "排放水污染物，", "符合", "水污染物排放标准、重点水污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求", []⟩
theorem rule_f52b376657da_9 (e : Evidence) :
    review check_f52b376657da_9 e = .unmet ↔ gap check_f52b376657da_9 e :=
  gap_iff check_f52b376657da_9 e
example : tests check_f52b376657da_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第十二条（节选）　建设项目中新建、扩建工程的雨水年径流总量控制率等技术指标，应当符合海绵城市建设规划设计条件和技术标准要求。
规定要求核对
-/
def check_a94f6905ce35_12 : Rule := ⟨.provisions, "建设项目中新建、扩建工程的雨水年径流总量控制率等技术指标，", "符合", "海绵城市建设规划设计条件和技术标准要求", []⟩
theorem rule_a94f6905ce35_12 (e : Evidence) :
    review check_a94f6905ce35_12 e = .unmet ↔ gap check_a94f6905ce35_12 e :=
  gap_iff check_a94f6905ce35_12 e
example : tests check_a94f6905ce35_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第四条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则。
并列原则核对
-/
def check_72b2a6ac4a80_4 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_72b2a6ac4a80_4 (e : Evidence) :
    review check_72b2a6ac4a80_4 e = .unmet ↔ gap check_72b2a6ac4a80_4 e :=
  gap_iff check_72b2a6ac4a80_4 e
example : tests check_72b2a6ac4a80_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第四条（节选）　燃气事业发展应当坚持统筹规划、节能环保、安全稳定、公平竞争、规范服务、依法管理的原则。
并列原则核对
-/
def check_0c4013472330_4 : Rule := ⟨.principles, "燃气事业发展", "坚持", "统筹规划", ["节能环保", "安全稳定", "公平竞争", "规范服务", "依法管理"]⟩
theorem rule_0c4013472330_4 (e : Evidence) :
    review check_0c4013472330_4 e = .unmet ↔ gap check_0c4013472330_4 e :=
  gap_iff check_0c4013472330_4 e
example : tests check_0c4013472330_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第十条（节选）　燃气设施建设工程应当符合燃气发展规划。
规划方案核对
-/
def check_0c4013472330_10 : Rule := ⟨.planning, "燃气设施建设工程", "符合", "燃气发展规划", []⟩
theorem rule_0c4013472330_10 (e : Evidence) :
    review check_0c4013472330_10 e = .unmet ↔ gap check_0c4013472330_10 e :=
  gap_iff check_0c4013472330_10 e
example : tests check_0c4013472330_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第十五条（节选）　特许经营的期限和特许经营协议的订立、履行、变更、终止以及监督管理应当符合国家有关规定。
规定要求核对
-/
def check_0c4013472330_15 : Rule := ⟨.provisions, "特许经营的期限和特许经营协议的订立、履行、变更、终止以及监督管理", "符合", "国家有关规定", []⟩
theorem rule_0c4013472330_15 (e : Evidence) :
    review check_0c4013472330_15 e = .unmet ↔ gap check_0c4013472330_15 e :=
  gap_iff check_0c4013472330_15 e
example : tests check_0c4013472330_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第十条（节选）　新建、改建、扩建生活垃圾收集、运输、处置设施应当符合生活垃圾治理规划和国家技术标准。
标准规范核对
-/
def check_06c0477e609c_10 : Rule := ⟨.technical, "新建、改建、扩建生活垃圾收集、运输、处置设施", "符合", "生活垃圾治理规划和国家技术标准", []⟩
theorem rule_06c0477e609c_10 (e : Evidence) :
    review check_06c0477e609c_10 e = .unmet ↔ gap check_06c0477e609c_10 e :=
  gap_iff check_06c0477e609c_10 e
example : tests check_06c0477e609c_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第四条（节选）　知识产权保护和促进工作应当遵循激励创造、有效运用、依法保护、科学管理、系统协同、优化服务的原则。
并列原则核对
-/
def check_e39de1ad2ede_4 : Rule := ⟨.principles, "知识产权保护和促进工作", "遵循", "激励创造", ["有效运用", "依法保护", "科学管理", "系统协同", "优化服务"]⟩
theorem rule_e39de1ad2ede_4 (e : Evidence) :
    review check_e39de1ad2ede_4 e = .unmet ↔ gap check_e39de1ad2ede_4 e :=
  gap_iff check_e39de1ad2ede_4 e
example : tests check_e39de1ad2ede_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第八条（节选）　社会信用体系建设应当遵循党委领导、政府主导、统筹规划、社会共建、信息共享、奖惩结合、维护安全的原则。
并列原则核对
-/
def check_7964b1f8de6f_8 : Rule := ⟨.principles, "社会信用体系建设", "遵循", "党委领导", ["政府主导", "统筹规划", "社会共建", "信息共享", "奖惩结合", "维护安全"]⟩
theorem rule_7964b1f8de6f_8 (e : Evidence) :
    review check_7964b1f8de6f_8 e = .unmet ↔ gap check_7964b1f8de6f_8 e :=
  gap_iff check_7964b1f8de6f_8 e
example : tests check_7964b1f8de6f_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第十一条（节选）　社会信用信息的采集、归集、披露、查询、共享、修复、应用以及管理活动，应当遵循合法、正当、必要、审慎、准确的原则，
并列原则核对
-/
def check_7964b1f8de6f_11 : Rule := ⟨.principles, "社会信用信息的采集、归集、披露、查询、共享、修复、应用以及管理活动，", "遵循", "合法", ["正当", "必要", "审慎", "准确"]⟩
theorem rule_7964b1f8de6f_11 (e : Evidence) :
    review check_7964b1f8de6f_11 e = .unmet ↔ gap check_7964b1f8de6f_11 e :=
  gap_iff check_7964b1f8de6f_11 e
example : tests check_7964b1f8de6f_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
