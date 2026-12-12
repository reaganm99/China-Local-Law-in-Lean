import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第五条（节选）　本省各级行政机关，法律、法规授权的具有管理公共事务职能的组织，承担公共服务职能的企业事业单位，以及实行垂直管理的国务院部门派驻本省的机关或者派出机构（以下统称承办单位），应当按照规定建立健全诉求事项办理流程，
明示办理依据核对
-/
def check_aa13687ab1fb_5 : Rule :=
  ⟨"本省各级行政机关，法律、法规授权的具有管理公共事务职能的组织，承担公共服务职能的企业事业单位，以及实行垂直管理的国务院部门派驻本省的机关或者派出机构（以下统称承办单位），应当", false, "按照规定", "建立健全诉求事项办理流程", .rules, false⟩
theorem rule_aa13687ab1fb_5 (e : Evidence) :
    review check_aa13687ab1fb_5 e = .met ↔ observed check_aa13687ab1fb_5 e :=
  met_iff check_aa13687ab1fb_5 e
example : tests check_aa13687ab1fb_5 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第十三条（节选）　农村公路应当按照规定命名和编号。
明示办理依据核对
-/
def check_d1053381eeca_13 : Rule :=
  ⟨"农村公路应当", false, "按照规定", "命名和编号", .rules, false⟩
theorem rule_d1053381eeca_13 (e : Evidence) :
    review check_d1053381eeca_13 e = .met ↔ observed check_d1053381eeca_13 e :=
  met_iff check_d1053381eeca_13 e
example : tests check_d1053381eeca_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第三十九条（节选）　对于开发区管理机构或者其所属事业单位因特殊需要聘用的高层次管理人才和招商人员，可以按照有关规定探索实行年薪制、协议工资制等多种分配形式。
可选办理依据核对
-/
def check_4b9c0512a750_39 : Rule :=
  ⟨"对于开发区管理机构或者其所属事业单位因特殊需要聘用的高层次管理人才和招商人员，可以", true, "按照有关规定", "探索实行年薪制、协议工资制等多种分配形式", .rules, false⟩
theorem rule_4b9c0512a750_39 (e : Evidence) :
    review check_4b9c0512a750_39 e = .met ↔ observed check_4b9c0512a750_39 e :=
  met_iff check_4b9c0512a750_39 e
example : tests check_4b9c0512a750_39 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第三十六条（节选）　餐厨废弃物产生、收集单位和其他生产经营者，应当按照规定将餐厨废弃物交由具备相应资质条件的单位进行资源化利用和无害化处置。
明示办理依据核对
-/
def check_e3de8dab7a2d_36 : Rule :=
  ⟨"餐厨废弃物产生、收集单位和其他生产经营者，应当", false, "按照规定", "将餐厨废弃物交由具备相应资质条件的单位进行资源化利用和无害化处置", .rules, false⟩
theorem rule_e3de8dab7a2d_36 (e : Evidence) :
    review check_e3de8dab7a2d_36 e = .met ↔ observed check_e3de8dab7a2d_36 e :=
  met_iff check_e3de8dab7a2d_36 e
example : tests check_e3de8dab7a2d_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第三十八条（节选）　国家机关、人民团体、群众团体、企业事业单位和其他社会组织，可以按照规定对本系统、本单位为志愿服务事业作出突出贡献的人员给予奖励。
可选办理依据核对
-/
def check_1baaeea07f40_38 : Rule :=
  ⟨"国家机关、人民团体、群众团体、企业事业单位和其他社会组织，可以", true, "按照规定", "对本系统、本单位为志愿服务事业作出突出贡献的人员给予奖励", .rules, false⟩
theorem rule_1baaeea07f40_38 (e : Evidence) :
    review check_1baaeea07f40_38 e = .met ↔ observed check_1baaeea07f40_38 e :=
  met_iff check_1baaeea07f40_38 e
example : tests check_1baaeea07f40_38 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第二十四条（节选）　收费公路经营管理者收取车辆通行费，应当按照规定向通行车辆出具收费票据。
明示办理依据核对
-/
def check_1fe930c4113d_24 : Rule :=
  ⟨"收费公路经营管理者收取车辆通行费，应当", false, "按照规定", "向通行车辆出具收费票据", .rules, false⟩
theorem rule_1fe930c4113d_24 (e : Evidence) :
    review check_1fe930c4113d_24 e = .met ↔ observed check_1fe930c4113d_24 e :=
  met_iff check_1fe930c4113d_24 e
example : tests check_1fe930c4113d_24 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第二十六条（节选）　港口、码头、装卸站和船舶修造拆解单位应当按照规定配备足够的船舶污染物、废弃物的接收设施，
明示办理依据核对
-/
def check_aed9ba28e3b9_26 : Rule :=
  ⟨"港口、码头、装卸站和船舶修造拆解单位应当", false, "按照规定", "配备足够的船舶污染物、废弃物的接收设施", .rules, false⟩
theorem rule_aed9ba28e3b9_26 (e : Evidence) :
    review check_aed9ba28e3b9_26 e = .met ↔ observed check_aed9ba28e3b9_26 e :=
  met_iff check_aed9ba28e3b9_26 e
example : tests check_aed9ba28e3b9_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第三十九条（节选）　建设、施工、工程监理等有关单位应当按照各自职责对施工现场消防产品和有防火性能要求的建筑构件、建筑材料、室内装修装饰材料查验合格证明，
明示办理依据核对
-/
def check_01a9c73ee46d_39 : Rule :=
  ⟨"建设、施工、工程监理等有关单位应当", false, "按照各自职责", "对施工现场消防产品和有防火性能要求的建筑构件、建筑材料、室内装修装饰材料查验合格证明", .division, false⟩
theorem rule_01a9c73ee46d_39 (e : Evidence) :
    review check_01a9c73ee46d_39 e = .met ↔ observed check_01a9c73ee46d_39 e :=
  met_iff check_01a9c73ee46d_39 e
example : tests check_01a9c73ee46d_39 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第十八条（节选）　征收社会保险费应当按照规定开具缴费凭证。
明示办理依据核对
-/
def check_5503d16dbad6_18 : Rule :=
  ⟨"征收社会保险费应当", false, "按照规定", "开具缴费凭证", .rules, false⟩
theorem rule_5503d16dbad6_18 (e : Evidence) :
    review check_5503d16dbad6_18 e = .met ↔ observed check_5503d16dbad6_18 e :=
  met_iff check_5503d16dbad6_18 e
example : tests check_5503d16dbad6_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第四十四条（节选）　利用财政性资金设立的科学技术研究开发机构、高等学校的科学技术人员，可以按照规定到企业兼职、挂职、参与项目合作并取得合法报酬，
可选办理依据核对
-/
def check_1ee820d50066_44 : Rule :=
  ⟨"利用财政性资金设立的科学技术研究开发机构、高等学校的科学技术人员，可以", true, "按照规定", "到企业兼职、挂职、参与项目合作并取得合法报酬", .rules, false⟩
theorem rule_1ee820d50066_44 (e : Evidence) :
    review check_1ee820d50066_44 e = .met ↔ observed check_1ee820d50066_44 e :=
  met_iff check_1ee820d50066_44 e
example : tests check_1ee820d50066_44 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第七条（节选）　沿线地区开发区等各类园区的管理机构应当按照职责，做好管理区域内的通榆河水污染防治工作，
明示办理依据核对
-/
def check_0da37261e464_7 : Rule :=
  ⟨"沿线地区开发区等各类园区的管理机构应当", false, "按照职责", "做好管理区域内的通榆河水污染防治工作", .division, false⟩
theorem rule_0da37261e464_7 (e : Evidence) :
    review check_0da37261e464_7 e = .met ↔ observed check_0da37261e464_7 e :=
  met_iff check_0da37261e464_7 e
example : tests check_0da37261e464_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第二十条（节选）　班车、包车客运车辆应当按照规定放置营运标志牌，
明示办理依据核对
-/
def check_11c787d5efb1_20 : Rule :=
  ⟨"班车、包车客运车辆应当", false, "按照规定", "放置营运标志牌", .rules, false⟩
theorem rule_11c787d5efb1_20 (e : Evidence) :
    review check_11c787d5efb1_20 e = .met ↔ observed check_11c787d5efb1_20 e :=
  met_iff check_11c787d5efb1_20 e
example : tests check_11c787d5efb1_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第五十六条（节选）　省人民政府有关部门负责实施的行政审批事项，可以按照规定下放或者委托国家高新区管理机构负责实施。
可选办理依据核对
-/
def check_b469cd6bb122_56 : Rule :=
  ⟨"省人民政府有关部门负责实施的行政审批事项，可以", true, "按照规定", "下放或者委托国家高新区管理机构负责实施", .rules, false⟩
theorem rule_b469cd6bb122_56 (e : Evidence) :
    review check_b469cd6bb122_56 e = .met ↔ observed check_b469cd6bb122_56 e :=
  met_iff check_b469cd6bb122_56 e
example : tests check_b469cd6bb122_56 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
