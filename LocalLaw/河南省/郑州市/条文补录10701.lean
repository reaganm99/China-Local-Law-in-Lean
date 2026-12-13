import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第十八条（节选）　会展场馆的设计、建设、使用，应当按照有关规定应用环保节能技术。
主语或事项与履行记录
-/
def check_a8758115b564_18 : Rule :=
  ⟨"会展场馆的设计、建设、使用，", .subject, "应当按照有关规定应用环保节能技术"⟩
theorem rule_a8758115b564_18 (e : Evidence) :
    review check_a8758115b564_18 e = .supports ↔ e.scope check_a8758115b564_18.lead = .yes ∧
      e.subject check_a8758115b564_18.lead = .yes ∧ frameMatches check_a8758115b564_18 e = .yes ∧ e.excepted = .no ∧
      found check_a8758115b564_18 e true = true ∧ found check_a8758115b564_18 e false = false :=
  support_iff check_a8758115b564_18 e
example : tests check_a8758115b564_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第十二条（节选）　上级人民政府或有关部门安排的农业基本建设项目及农业综合开发、农业产业化经营等专项农业项目，市、县（市、区）人民政府及其有关部门应当按照规定的比例及时足额安排配套资金。
主语或事项与履行记录
-/
def check_d4abce5eb44e_12 : Rule :=
  ⟨"上级人民政府或有关部门安排的农业基本建设项目及农业综合开发、农业产业化经营等专项农业项目，市、县（市、区）人民政府及其有关部门", .subject, "应当按照规定的比例及时足额安排配套资金"⟩
theorem rule_d4abce5eb44e_12 (e : Evidence) :
    review check_d4abce5eb44e_12 e = .supports ↔ e.scope check_d4abce5eb44e_12.lead = .yes ∧
      e.subject check_d4abce5eb44e_12.lead = .yes ∧ frameMatches check_d4abce5eb44e_12 e = .yes ∧ e.excepted = .no ∧
      found check_d4abce5eb44e_12 e true = true ∧ found check_d4abce5eb44e_12 e false = false :=
  support_iff check_d4abce5eb44e_12 e
example : tests check_d4abce5eb44e_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第十三条（节选）　按照国家规定计提的农业土地开发资金、新增建设用地土地有偿使用费和各级国土资源部门征收的耕地开垦费、土地复垦费和土地闲置费等土地专项资金，应当专项用于基本农田建设、土地整理、复垦和耕地开发。
主语或事项与履行记录
-/
def check_d4abce5eb44e_13 : Rule :=
  ⟨"按照国家规定计提的农业土地开发资金、新增建设用地土地有偿使用费和各级国土资源部门征收的耕地开垦费、土地复垦费和土地闲置费等土地专项资金，", .subject, "应当专项用于基本农田建设、土地整理、复垦和耕地开发"⟩
theorem rule_d4abce5eb44e_13 (e : Evidence) :
    review check_d4abce5eb44e_13 e = .supports ↔ e.scope check_d4abce5eb44e_13.lead = .yes ∧
      e.subject check_d4abce5eb44e_13.lead = .yes ∧ frameMatches check_d4abce5eb44e_13 e = .yes ∧ e.excepted = .no ∧
      found check_d4abce5eb44e_13 e true = true ∧ found check_d4abce5eb44e_13 e false = false :=
  support_iff check_d4abce5eb44e_13 e
example : tests check_d4abce5eb44e_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第三十三条（节选）　古树名木的移植和移植后五年内的养护，应当由专业绿化养护单位按照移植方案进行，移植费用以及移植后五年内的养护费用由建设单位承担。
主语或事项与履行记录
-/
def check_c7ab1e3d7b23_33 : Rule :=
  ⟨"古树名木的移植和移植后五年内的养护，", .subject, "应当由专业绿化养护单位按照移植方案进行，移植费用以及移植后五年内的养护费用由建设单位承担"⟩
theorem rule_c7ab1e3d7b23_33 (e : Evidence) :
    review check_c7ab1e3d7b23_33 e = .supports ↔ e.scope check_c7ab1e3d7b23_33.lead = .yes ∧
      e.subject check_c7ab1e3d7b23_33.lead = .yes ∧ frameMatches check_c7ab1e3d7b23_33 e = .yes ∧ e.excepted = .no ∧
      found check_c7ab1e3d7b23_33 e true = true ∧ found check_c7ab1e3d7b23_33 e false = false :=
  support_iff check_c7ab1e3d7b23_33 e
example : tests check_c7ab1e3d7b23_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第二十四条（节选）　城市设计导则、图则应当按照行政区域分别报市、县（市）、上街区人民政府批准。
主语或事项与履行记录
-/
def check_61601bbe5521_24 : Rule :=
  ⟨"城市设计导则、图则", .subject, "应当按照行政区域分别报市、县（市）、上街区人民政府批准"⟩
theorem rule_61601bbe5521_24 (e : Evidence) :
    review check_61601bbe5521_24 e = .supports ↔ e.scope check_61601bbe5521_24.lead = .yes ∧
      e.subject check_61601bbe5521_24.lead = .yes ∧ frameMatches check_61601bbe5521_24 e = .yes ∧ e.excepted = .no ∧
      found check_61601bbe5521_24 e true = true ∧ found check_61601bbe5521_24 e false = false :=
  support_iff check_61601bbe5521_24 e
example : tests check_61601bbe5521_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第二十七条（节选）　出售公有房屋必须持不动产权属证书和产权单位或有关主管部门同意出售的证明。
主语或事项与履行记录
-/
def check_412aa4014a8c_27 : Rule :=
  ⟨"出售公有房屋", .subject, "必须持不动产权属证书和产权单位或有关主管部门同意出售的证明"⟩
theorem rule_412aa4014a8c_27 (e : Evidence) :
    review check_412aa4014a8c_27 e = .supports ↔ e.scope check_412aa4014a8c_27.lead = .yes ∧
      e.subject check_412aa4014a8c_27.lead = .yes ∧ frameMatches check_412aa4014a8c_27 e = .yes ∧ e.excepted = .no ∧
      found check_412aa4014a8c_27 e true = true ∧ found check_412aa4014a8c_27 e false = false :=
  support_iff check_412aa4014a8c_27 e
example : tests check_412aa4014a8c_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第四十四条（节选）　新建、改建、扩建的城市集贸市场、批发市场、小商品市场及其他商业摊区，应当配套建设公共厕所、垃圾容器等环境卫生设施。
主语或事项与履行记录
-/
def check_6c397e3ba8c3_44 : Rule :=
  ⟨"新建、改建、扩建的城市集贸市场、批发市场、小商品市场及其他商业摊区，", .subject, "应当配套建设公共厕所、垃圾容器等环境卫生设施"⟩
theorem rule_6c397e3ba8c3_44 (e : Evidence) :
    review check_6c397e3ba8c3_44 e = .supports ↔ e.scope check_6c397e3ba8c3_44.lead = .yes ∧
      e.subject check_6c397e3ba8c3_44.lead = .yes ∧ frameMatches check_6c397e3ba8c3_44 e = .yes ∧ e.excepted = .no ∧
      found check_6c397e3ba8c3_44 e true = true ∧ found check_6c397e3ba8c3_44 e false = false :=
  support_iff check_6c397e3ba8c3_44 e
example : tests check_6c397e3ba8c3_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第十二条（节选）　与房地产开发项目配套的基础设施和公共设施，应当按照规划与开发项目同时设计、同时建设、同时交付使用。
主语或事项与履行记录
-/
def check_5ff23682b654_12 : Rule :=
  ⟨"与房地产开发项目配套的基础设施和公共设施，", .subject, "应当按照规划与开发项目同时设计、同时建设、同时交付使用"⟩
theorem rule_5ff23682b654_12 (e : Evidence) :
    review check_5ff23682b654_12 e = .supports ↔ e.scope check_5ff23682b654_12.lead = .yes ∧
      e.subject check_5ff23682b654_12.lead = .yes ∧ frameMatches check_5ff23682b654_12 e = .yes ∧ e.excepted = .no ∧
      found check_5ff23682b654_12 e true = true ∧ found check_5ff23682b654_12 e false = false :=
  support_iff check_5ff23682b654_12 e
example : tests check_5ff23682b654_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第四十二条（节选）　在扬尘、扬沙等空气重污染天气情况下，对城市道路、广场和其他公共场所的清扫保洁工作，应当增加机械清扫、洒水、冲洗频次，降低地面积尘负荷。
主语或事项与履行记录
-/
def check_9879d3c21ec6_42 : Rule :=
  ⟨"在扬尘、扬沙等空气重污染天气情况下，对城市道路、广场和其他公共场所的清扫保洁工作，", .subject, "应当增加机械清扫、洒水、冲洗频次，降低地面积尘负荷"⟩
theorem rule_9879d3c21ec6_42 (e : Evidence) :
    review check_9879d3c21ec6_42 e = .supports ↔ e.scope check_9879d3c21ec6_42.lead = .yes ∧
      e.subject check_9879d3c21ec6_42.lead = .yes ∧ frameMatches check_9879d3c21ec6_42 e = .yes ∧ e.excepted = .no ∧
      found check_9879d3c21ec6_42 e true = true ∧ found check_9879d3c21ec6_42 e false = false :=
  support_iff check_9879d3c21ec6_42 e
example : tests check_9879d3c21ec6_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第八条（节选）　人民法院、人民检察院应当发挥职能作用，配合市、县（市）、区人民政府及其有关部门、妇女联合会、关心下一代工作委员会等，建立家庭教育工作联动机制，共同做好家庭教育促进工作。
主语或事项与履行记录
-/
def check_b447e5185fd3_8 : Rule :=
  ⟨"人民法院、人民检察院", .subject, "应当发挥职能作用，配合市、县（市）、区人民政府及其有关部门、妇女联合会、关心下一代工作委员会等，建立家庭教育工作联动机制，共同做好家庭教育促进工作"⟩
theorem rule_b447e5185fd3_8 (e : Evidence) :
    review check_b447e5185fd3_8 e = .supports ↔ e.scope check_b447e5185fd3_8.lead = .yes ∧
      e.subject check_b447e5185fd3_8.lead = .yes ∧ frameMatches check_b447e5185fd3_8 e = .yes ∧ e.excepted = .no ∧
      found check_b447e5185fd3_8 e true = true ∧ found check_b447e5185fd3_8 e false = false :=
  support_iff check_b447e5185fd3_8 e
example : tests check_b447e5185fd3_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第十四条（节选）　企业、事业单位起草劳动合同，应当有工会代表参加，听取工会意见。
主语或事项与履行记录
-/
def check_f4fa7755f77a_14 : Rule :=
  ⟨"企业、事业单位起草劳动合同，", .subject, "应当有工会代表参加，听取工会意见"⟩
theorem rule_f4fa7755f77a_14 (e : Evidence) :
    review check_f4fa7755f77a_14 e = .supports ↔ e.scope check_f4fa7755f77a_14.lead = .yes ∧
      e.subject check_f4fa7755f77a_14.lead = .yes ∧ frameMatches check_f4fa7755f77a_14 e = .yes ∧ e.excepted = .no ∧
      found check_f4fa7755f77a_14 e true = true ∧ found check_f4fa7755f77a_14 e false = false :=
  support_iff check_f4fa7755f77a_14 e
example : tests check_f4fa7755f77a_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第三十三条（节选）　在客运出租汽车停车场待客的车辆，应当服从管理，停放整齐，按序出车。
主语或事项与履行记录
-/
def check_ab3eb89e0c19_33 : Rule :=
  ⟨"在客运出租汽车停车场待客的车辆，", .subject, "应当服从管理，停放整齐，按序出车"⟩
theorem rule_ab3eb89e0c19_33 (e : Evidence) :
    review check_ab3eb89e0c19_33 e = .supports ↔ e.scope check_ab3eb89e0c19_33.lead = .yes ∧
      e.subject check_ab3eb89e0c19_33.lead = .yes ∧ frameMatches check_ab3eb89e0c19_33 e = .yes ∧ e.excepted = .no ∧
      found check_ab3eb89e0c19_33 e true = true ∧ found check_ab3eb89e0c19_33 e false = false :=
  support_iff check_ab3eb89e0c19_33 e
example : tests check_ab3eb89e0c19_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第十八条（节选）　拍摄电影、电视剧（片）或专业录像、专业摄影，需拍摄嵩山历史建筑群外景或局部景观，以及测绘、复制、拓印嵩山历史建筑或其单体文物的，应当持有国家或省文物行政部门的批准文件，并在文物行政部门的监督下进行。
前件与履行记录
-/
def check_77057484193a_18 : Rule :=
  ⟨"拍摄电影、电视剧（片）或专业录像、专业摄影，需拍摄嵩山历史建筑群外景或局部景观，以及测绘、复制、拓印嵩山历史建筑或其单体文物的，", .condition, "应当持有国家或省文物行政部门的批准文件，并在文物行政部门的监督下进行"⟩
theorem rule_77057484193a_18 (e : Evidence) :
    review check_77057484193a_18 e = .supports ↔ e.scope check_77057484193a_18.lead = .yes ∧
      e.subject check_77057484193a_18.lead = .yes ∧ frameMatches check_77057484193a_18 e = .yes ∧ e.excepted = .no ∧
      found check_77057484193a_18 e true = true ∧ found check_77057484193a_18 e false = false :=
  support_iff check_77057484193a_18 e
example : tests check_77057484193a_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第四十七条（节选）　单位自筹资金架设公用路灯线路，应当报供电部门和市市政工程管理机构批准。
主语或事项与履行记录
-/
def check_dacd27a390c5_47 : Rule :=
  ⟨"单位自筹资金架设公用路灯线路，", .subject, "应当报供电部门和市市政工程管理机构批准"⟩
theorem rule_dacd27a390c5_47 (e : Evidence) :
    review check_dacd27a390c5_47 e = .supports ↔ e.scope check_dacd27a390c5_47.lead = .yes ∧
      e.subject check_dacd27a390c5_47.lead = .yes ∧ frameMatches check_dacd27a390c5_47 e = .yes ∧ e.excepted = .no ∧
      found check_dacd27a390c5_47 e true = true ∧ found check_dacd27a390c5_47 e false = false :=
  support_iff check_dacd27a390c5_47 e
example : tests check_dacd27a390c5_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第二十五条（节选）　户外广告和招牌的用语应当规范，标点符号、数字、计量单位等符合国家有关规定。
主语或事项与履行记录
-/
def check_f317c6cba3f7_25 : Rule :=
  ⟨"户外广告和招牌的用语", .subject, "应当规范，标点符号、数字、计量单位等符合国家有关规定"⟩
theorem rule_f317c6cba3f7_25 (e : Evidence) :
    review check_f317c6cba3f7_25 e = .supports ↔ e.scope check_f317c6cba3f7_25.lead = .yes ∧
      e.subject check_f317c6cba3f7_25.lead = .yes ∧ frameMatches check_f317c6cba3f7_25 e = .yes ∧ e.excepted = .no ∧
      found check_f317c6cba3f7_25 e true = true ∧ found check_f317c6cba3f7_25 e false = false :=
  support_iff check_f317c6cba3f7_25 e
example : tests check_f317c6cba3f7_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第十四条（节选）　市、县（市、区）人民政府教育督导机构应当根据国家有关教育的法律、法规和方针、政策以及上级教育督导机构、本级人民政府的要求，结合本地实际情况，制定年度教育督导计划，并组织实施。
主语或事项与履行记录
-/
def check_e4da6c259e93_14 : Rule :=
  ⟨"市、县（市、区）人民政府教育督导机构", .subject, "应当根据国家有关教育的法律、法规和方针、政策以及上级教育督导机构、本级人民政府的要求，结合本地实际情况，制定年度教育督导计划，并组织实施"⟩
theorem rule_e4da6c259e93_14 (e : Evidence) :
    review check_e4da6c259e93_14 e = .supports ↔ e.scope check_e4da6c259e93_14.lead = .yes ∧
      e.subject check_e4da6c259e93_14.lead = .yes ∧ frameMatches check_e4da6c259e93_14 e = .yes ∧ e.excepted = .no ∧
      found check_e4da6c259e93_14 e true = true ∧ found check_e4da6c259e93_14 e false = false :=
  support_iff check_e4da6c259e93_14 e
example : tests check_e4da6c259e93_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第十八条（节选）　家庭成员之间应当互相扶持，敬老爱幼。
主语或事项与履行记录
-/
def check_e743afd45c70_18 : Rule :=
  ⟨"家庭成员之间", .subject, "应当互相扶持，敬老爱幼"⟩
theorem rule_e743afd45c70_18 (e : Evidence) :
    review check_e743afd45c70_18 e = .supports ↔ e.scope check_e743afd45c70_18.lead = .yes ∧
      e.subject check_e743afd45c70_18.lead = .yes ∧ frameMatches check_e743afd45c70_18 e = .yes ∧ e.excepted = .no ∧
      found check_e743afd45c70_18 e true = true ∧ found check_e743afd45c70_18 e false = false :=
  support_iff check_e743afd45c70_18 e
example : tests check_e743afd45c70_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第二十条（节选）　各类广告发布媒介应当以健康的形式表达广告内容，并有义务刊播公益广告，倡导良好道德风尚。
主语或事项与履行记录
-/
def check_e743afd45c70_20 : Rule :=
  ⟨"各类广告发布媒介", .subject, "应当以健康的形式表达广告内容，并有义务刊播公益广告，倡导良好道德风尚"⟩
theorem rule_e743afd45c70_20 (e : Evidence) :
    review check_e743afd45c70_20 e = .supports ↔ e.scope check_e743afd45c70_20.lead = .yes ∧
      e.subject check_e743afd45c70_20.lead = .yes ∧ frameMatches check_e743afd45c70_20 e = .yes ∧ e.excepted = .no ∧
      found check_e743afd45c70_20 e true = true ∧ found check_e743afd45c70_20 e false = false :=
  support_iff check_e743afd45c70_20 e
example : tests check_e743afd45c70_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第三十八条（节选）　燃气器具的生产企业、销售企业在销售地应当设立或指定维修站（点），为用户提供维修服务。
主语或事项与履行记录
-/
def check_c436ee3d9097_38 : Rule :=
  ⟨"燃气器具的生产企业、销售企业在销售地", .subject, "应当设立或指定维修站（点），为用户提供维修服务"⟩
theorem rule_c436ee3d9097_38 (e : Evidence) :
    review check_c436ee3d9097_38 e = .supports ↔ e.scope check_c436ee3d9097_38.lead = .yes ∧
      e.subject check_c436ee3d9097_38.lead = .yes ∧ frameMatches check_c436ee3d9097_38 e = .yes ∧ e.excepted = .no ∧
      found check_c436ee3d9097_38 e true = true ∧ found check_c436ee3d9097_38 e false = false :=
  support_iff check_c436ee3d9097_38 e
example : tests check_c436ee3d9097_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第二十五条（节选）　郑韩故城遗址保护经费应当专款专用，接受财政、审计等部门的监督。
主语或事项与履行记录
-/
def check_bfe2488d6c84_25 : Rule :=
  ⟨"郑韩故城遗址保护经费", .subject, "应当专款专用，接受财政、审计等部门的监督"⟩
theorem rule_bfe2488d6c84_25 (e : Evidence) :
    review check_bfe2488d6c84_25 e = .supports ↔ e.scope check_bfe2488d6c84_25.lead = .yes ∧
      e.subject check_bfe2488d6c84_25.lead = .yes ∧ frameMatches check_bfe2488d6c84_25 e = .yes ∧ e.excepted = .no ∧
      found check_bfe2488d6c84_25 e true = true ∧ found check_bfe2488d6c84_25 e false = false :=
  support_iff check_bfe2488d6c84_25 e
example : tests check_bfe2488d6c84_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第九条（节选）　申请举行集会、游行、示威，其负责人必须持本人身份证或者其他有效身份证明，在集会、游行、示威举行日期的五日前向主管机关递交申请书，并填写《集会游行示威申请表》。
主语或事项与履行记录
-/
def check_7acf1d803c0b_9 : Rule :=
  ⟨"申请举行集会、游行、示威，其负责人", .subject, "必须持本人身份证或者其他有效身份证明，在集会、游行、示威举行日期的五日前向主管机关递交申请书，并填写《集会游行示威申请表》"⟩
theorem rule_7acf1d803c0b_9 (e : Evidence) :
    review check_7acf1d803c0b_9 e = .supports ↔ e.scope check_7acf1d803c0b_9.lead = .yes ∧
      e.subject check_7acf1d803c0b_9.lead = .yes ∧ frameMatches check_7acf1d803c0b_9 e = .yes ∧ e.excepted = .no ∧
      found check_7acf1d803c0b_9 e true = true ∧ found check_7acf1d803c0b_9 e false = false :=
  support_iff check_7acf1d803c0b_9 e
example : tests check_7acf1d803c0b_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
