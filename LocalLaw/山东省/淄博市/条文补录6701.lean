import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第四十条（节选）　市、区县人民政府应当组织建立山体保护名录，
同一记录办理事项核对
-/
def check_4e77e667146b_40 : Rule :=
  ⟨"市、区县人民政府应当", false, .actOrganize, "建立山体保护名录"⟩
theorem rule_4e77e667146b_40 (e : Evidence) :
    review check_4e77e667146b_40 e = .matched ↔ backed check_4e77e667146b_40 e :=
  matched_iff check_4e77e667146b_40 e
example : tests check_4e77e667146b_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第九条（节选）　业主委员会、物业服务人应当配合有关部门做好物业服务区域内的养犬免疫宣传、信息搜集、矛盾纠纷调解等工作，
同一记录办理事项核对
-/
def check_6b7c0005acd7_9 : Rule :=
  ⟨"业主委员会、物业服务人应当", false, .actAssist, "有关部门做好物业服务区域内的养犬免疫宣传、信息搜集、矛盾纠纷调解等工作"⟩
theorem rule_6b7c0005acd7_9 (e : Evidence) :
    review check_6b7c0005acd7_9 e = .matched ↔ backed check_6b7c0005acd7_9 e :=
  matched_iff check_6b7c0005acd7_9 e
example : tests check_6b7c0005acd7_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第十一条（节选）　市、区县人民政府及其相关部门、镇人民政府、街道办事处应当开展依法养犬、文明养犬、狂犬病防治等宣传教育工作。
同一记录办理事项核对
-/
def check_6b7c0005acd7_11 : Rule :=
  ⟨"市、区县人民政府及其相关部门、镇人民政府、街道办事处应当", false, .actCarryOut, "依法养犬、文明养犬、狂犬病防治等宣传教育工作"⟩
theorem rule_6b7c0005acd7_11 (e : Evidence) :
    review check_6b7c0005acd7_11 e = .matched ↔ backed check_6b7c0005acd7_11 e :=
  matched_iff check_6b7c0005acd7_11 e
example : tests check_6b7c0005acd7_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第三十二条（节选）　区县人民政府根据实际可以划定犬只自由活动区域，
同一记录可选事项核对
-/
def check_6b7c0005acd7_32 : Rule :=
  ⟨"区县人民政府根据实际可以", true, .actDemarcate, "犬只自由活动区域"⟩
theorem rule_6b7c0005acd7_32 (e : Evidence) :
    review check_6b7c0005acd7_32 e = .matched ↔ backed check_6b7c0005acd7_32 e :=
  matched_iff check_6b7c0005acd7_32 e
example : tests check_6b7c0005acd7_32 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第十三条（节选）　生态恢复区、不适宜人工造林的荒山和其他应当采取封育措施的区域,规划为封山育林区。
同一记录办理事项核对
-/
def check_4eb250060ce2_13 : Rule :=
  ⟨"生态恢复区、不适宜人工造林的荒山和其他应当", false, .actTake, "封育措施的区域,规划为封山育林区"⟩
theorem rule_4eb250060ce2_13 (e : Evidence) :
    review check_4eb250060ce2_13 e = .matched ↔ backed check_4eb250060ce2_13 e :=
  matched_iff check_4eb250060ce2_13 e
example : tests check_4eb250060ce2_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第三十一条（节选）　市、区县人民政府应当设立森林生态效益补偿基金,对生态公益林经营管理者给予补偿。
同一记录办理事项核对
-/
def check_4eb250060ce2_31 : Rule :=
  ⟨"市、区县人民政府应当", false, .actCreate, "森林生态效益补偿基金,对生态公益林经营管理者给予补偿"⟩
theorem rule_4eb250060ce2_31 (e : Evidence) :
    review check_4eb250060ce2_31 e = .matched ↔ backed check_4eb250060ce2_31 e :=
  matched_iff check_4eb250060ce2_31 e
example : tests check_4eb250060ce2_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第十三条（节选）　编纂工作完成后，应当移交方志馆保存、管理，
同一记录办理事项核对
-/
def check_8b1025dee55c_13 : Rule :=
  ⟨"编纂工作完成后，应当", false, .actTransfer, "方志馆保存、管理"⟩
theorem rule_8b1025dee55c_13 (e : Evidence) :
    review check_8b1025dee55c_13 e = .matched ↔ backed check_8b1025dee55c_13 e :=
  matched_iff check_8b1025dee55c_13 e
example : tests check_8b1025dee55c_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第三十七条（节选）　城乡建设档案管理机构应当建立库藏档案信息知识图谱，
同一记录办理事项核对
-/
def check_acc2d22a4989_37 : Rule :=
  ⟨"城乡建设档案管理机构应当", false, .actBuild, "库藏档案信息知识图谱"⟩
theorem rule_acc2d22a4989_37 (e : Evidence) :
    review check_acc2d22a4989_37 e = .matched ↔ backed check_acc2d22a4989_37 e :=
  matched_iff check_acc2d22a4989_37 e
example : tests check_acc2d22a4989_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第二十四条（节选）　建设项目用地范围内独立设置的换热站、调压站、开闭所、给水加压泵房、中水处理站、公厕、垃圾转运站等建筑工程，建设单位或者个人应当申请办理建设工程规划许可证。
同一记录办理事项核对
-/
def check_06f1855bafa6_24 : Rule :=
  ⟨"建设项目用地范围内独立设置的换热站、调压站、开闭所、给水加压泵房、中水处理站、公厕、垃圾转运站等建筑工程，建设单位或者个人应当", false, .actApplyFor, "办理建设工程规划许可证"⟩
theorem rule_06f1855bafa6_24 (e : Evidence) :
    review check_06f1855bafa6_24 e = .matched ↔ backed check_06f1855bafa6_24 e :=
  matched_iff check_06f1855bafa6_24 e
example : tests check_06f1855bafa6_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第五条（节选）　房地产开发经营应当遵守历史文化名城名镇名村保护、文物保护和风景名胜区管理等法律、法规，
同一记录办理事项核对
-/
def check_a18af50f8859_5 : Rule :=
  ⟨"房地产开发经营应当", false, .actObserve, "历史文化名城名镇名村保护、文物保护和风景名胜区管理等法律、法规"⟩
theorem rule_a18af50f8859_5 (e : Evidence) :
    review check_a18af50f8859_5 e = .matched ↔ backed check_a18af50f8859_5 e :=
  matched_iff check_a18af50f8859_5 e
example : tests check_a18af50f8859_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第三十五条（节选）　不宜采用经评审的最低投标价法的招标项目，一般应当采取综合评估法进行评审。
同一记录办理事项核对
-/
def check_c4f65ec0abb4_35 : Rule :=
  ⟨"不宜采用经评审的最低投标价法的招标项目，一般应当", false, .actTake, "综合评估法进行评审"⟩
theorem rule_c4f65ec0abb4_35 (e : Evidence) :
    review check_c4f65ec0abb4_35 e = .matched ↔ backed check_c4f65ec0abb4_35 e :=
  matched_iff check_c4f65ec0abb4_35 e
example : tests check_c4f65ec0abb4_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第三十三条（节选）　市、区县人民政府应当组织有关部门，
同一记录办理事项核对
-/
def check_9dc7230bb69a_33 : Rule :=
  ⟨"市、区县人民政府应当", false, .actOrganize, "有关部门"⟩
theorem rule_9dc7230bb69a_33 (e : Evidence) :
    review check_9dc7230bb69a_33 e = .matched ↔ backed check_9dc7230bb69a_33 e :=
  matched_iff check_9dc7230bb69a_33 e
example : tests check_9dc7230bb69a_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第六十二条（节选）　业主或者物业使用人在住宅装饰装修工程开工前，应当告知物业服务人，
同一记录办理事项核对
-/
def check_a19fcb1ab656_62 : Rule :=
  ⟨"业主或者物业使用人在住宅装饰装修工程开工前，应当", false, .actInform, "物业服务人"⟩
theorem rule_a19fcb1ab656_62 (e : Evidence) :
    review check_a19fcb1ab656_62 e = .matched ↔ backed check_a19fcb1ab656_62 e :=
  matched_iff check_a19fcb1ab656_62 e
example : tests check_a19fcb1ab656_62 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第三十八条（节选）　市、区县人民政府应当设立节能专项资金。
同一记录办理事项核对
-/
def check_95c5e029e881_38 : Rule :=
  ⟨"市、区县人民政府应当", false, .actCreate, "节能专项资金"⟩
theorem rule_95c5e029e881_38 (e : Evidence) :
    review check_95c5e029e881_38 e = .matched ↔ backed check_95c5e029e881_38 e :=
  matched_iff check_95c5e029e881_38 e
example : tests check_95c5e029e881_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
