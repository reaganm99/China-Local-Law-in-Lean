import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第二十八条（节选）　保护规划应当符合国土空间总体规划、乡村全面振兴规划的要求，
规划方案核对
-/
def check_d27836e9ba4b_28 : Rule := ⟨.planning, "保护规划", "符合", "国土空间总体规划、乡村全面振兴规划的要求", []⟩
theorem rule_d27836e9ba4b_28 (e : Evidence) :
    review check_d27836e9ba4b_28 e = .unmet ↔ gap check_d27836e9ba4b_28 e :=
  gap_iff check_d27836e9ba4b_28 e
example : tests check_d27836e9ba4b_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第五十条（节选）　历史城区、历史文化街区、历史地段、历史文化名镇、名村、传统村落、历史建筑保护范围内的建设活动，应当符合保护规划和保护方案，
规划方案核对
-/
def check_d27836e9ba4b_50 : Rule := ⟨.planning, "历史城区、历史文化街区、历史地段、历史文化名镇、名村、传统村落、历史建筑保护范围内的建设活动，", "符合", "保护规划和保护方案", []⟩
theorem rule_d27836e9ba4b_50 (e : Evidence) :
    review check_d27836e9ba4b_50 e = .unmet ↔ gap check_d27836e9ba4b_50 e :=
  gap_iff check_d27836e9ba4b_50 e
example : tests check_d27836e9ba4b_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第十一条（节选）　中等职业学校、职业培训机构的设立、变更和终止应当符合法律法规规定，
规定要求核对
-/
def check_ab9b3469abc2_11 : Rule := ⟨.provisions, "中等职业学校、职业培训机构的设立、变更和终止", "符合", "法律法规规定", []⟩
theorem rule_ab9b3469abc2_11 (e : Evidence) :
    review check_ab9b3469abc2_11 e = .unmet ↔ gap check_ab9b3469abc2_11 e :=
  gap_iff check_ab9b3469abc2_11 e
example : tests check_ab9b3469abc2_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第四条（节选）　会展业的发展应当遵循市场运作、公平竞争、政府引导、行业自律的原则，
并列原则核对
-/
def check_e3e6db7db8c6_4 : Rule := ⟨.principles, "会展业的发展", "遵循", "市场运作", ["公平竞争", "政府引导", "行业自律"]⟩
theorem rule_e3e6db7db8c6_4 (e : Evidence) :
    review check_e3e6db7db8c6_4 e = .unmet ↔ gap check_e3e6db7db8c6_4 e :=
  gap_iff check_e3e6db7db8c6_4 e
example : tests check_e3e6db7db8c6_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第三十七条（节选）　会展搭建活动应当遵守相关安全管理规定和技术规范标准。
标准规范核对
-/
def check_e3e6db7db8c6_37 : Rule := ⟨.technical, "会展搭建活动", "遵守", "相关安全管理规定和技术规范标准", []⟩
theorem rule_e3e6db7db8c6_37 (e : Evidence) :
    review check_e3e6db7db8c6_37 e = .unmet ↔ gap check_e3e6db7db8c6_37 e :=
  gap_iff check_e3e6db7db8c6_37 e
example : tests check_e3e6db7db8c6_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第二十四条（节选）　公园内设置水、电、燃气、通信等管线和其他市政设施，应当符合公园景观和相关安全规范要求，
规定要求核对
-/
def check_429505fb179b_24 : Rule := ⟨.provisions, "公园内设置水、电、燃气、通信等管线和其他市政设施，", "符合", "公园景观和相关安全规范要求", []⟩
theorem rule_429505fb179b_24 (e : Evidence) :
    review check_429505fb179b_24 e = .unmet ↔ gap check_429505fb179b_24 e :=
  gap_iff check_429505fb179b_24 e
example : tests check_429505fb179b_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第十一条（节选）　出租汽车经营权招投标应当遵循公开透明、公正有序的原则。
并列原则核对
-/
def check_64a2967834fa_11 : Rule := ⟨.principles, "出租汽车经营权招投标", "遵循", "公开透明", ["公正有序"]⟩
theorem rule_64a2967834fa_11 (e : Evidence) :
    review check_64a2967834fa_11 e = .unmet ↔ gap check_64a2967834fa_11 e :=
  gap_iff check_64a2967834fa_11 e
example : tests check_64a2967834fa_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第四十八条（节选）　城市户外广告、灯光照明、城市雕塑的设置应当符合城市规划，
规划方案核对
-/
def check_c9ea1e6622f2_48 : Rule := ⟨.planning, "城市户外广告、灯光照明、城市雕塑的设置", "符合", "城市规划", []⟩
theorem rule_c9ea1e6622f2_48 (e : Evidence) :
    review check_c9ea1e6622f2_48 e = .unmet ↔ gap check_c9ea1e6622f2_48 e :=
  gap_iff check_c9ea1e6622f2_48 e
example : tests check_c9ea1e6622f2_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第四条（节选）　综合管廊的建设管理应当遵循政府主导、科学规划、有序推进、安全运行的原则。
并列原则核对
-/
def check_917b78c19c03_4 : Rule := ⟨.principles, "综合管廊的建设管理", "遵循", "政府主导", ["科学规划", "有序推进", "安全运行"]⟩
theorem rule_917b78c19c03_4 (e : Evidence) :
    review check_917b78c19c03_4 e = .unmet ↔ gap check_917b78c19c03_4 e :=
  gap_iff check_917b78c19c03_4 e
example : tests check_917b78c19c03_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第十二条（节选）　城市建筑物、街道、公共场所、园林绿地、公共设施和广告标志等应当符合国家和本市城市容貌标准，
标准规范核对
-/
def check_1ea097c8c981_12 : Rule := ⟨.technical, "城市建筑物、街道、公共场所、园林绿地、公共设施和广告标志等", "符合", "国家和本市城市容貌标准", []⟩
theorem rule_1ea097c8c981_12 (e : Evidence) :
    review check_1ea097c8c981_12 e = .unmet ↔ gap check_1ea097c8c981_12 e :=
  gap_iff check_1ea097c8c981_12 e
example : tests check_1ea097c8c981_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第二十条（节选）　搭建或封闭阳台必须符合市容环境卫生管理的规定。
规定要求核对
-/
def check_1ea097c8c981_20 : Rule := ⟨.provisions, "搭建或封闭阳台", "符合", "市容环境卫生管理的规定", []⟩
theorem rule_1ea097c8c981_20 (e : Evidence) :
    review check_1ea097c8c981_20 e = .unmet ↔ gap check_1ea097c8c981_20 e :=
  gap_iff check_1ea097c8c981_20 e
example : tests check_1ea097c8c981_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第三十九条（节选）　公共厕所必须符合卫生标准，
标准规范核对
-/
def check_1ea097c8c981_39 : Rule := ⟨.technical, "公共厕所", "符合", "卫生标准", []⟩
theorem rule_1ea097c8c981_39 (e : Evidence) :
    review check_1ea097c8c981_39 e = .unmet ↔ gap check_1ea097c8c981_39 e :=
  gap_iff check_1ea097c8c981_39 e
example : tests check_1ea097c8c981_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第四条（节选）　房屋租赁应当遵守法律、法规的规定，
规定要求核对
-/
def check_43c3ff0b4ddb_4 : Rule := ⟨.provisions, "房屋租赁", "遵守", "法律、法规的规定", []⟩
theorem rule_43c3ff0b4ddb_4 (e : Evidence) :
    review check_43c3ff0b4ddb_4 e = .unmet ↔ gap check_43c3ff0b4ddb_4 e :=
  gap_iff check_43c3ff0b4ddb_4 e
example : tests check_43c3ff0b4ddb_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第五条（节选）　城市污水处理和再生水利用应当坚持统一规划、合理布局、配套建设的原则，
并列原则核对
-/
def check_c71cad8116bb_5 : Rule := ⟨.principles, "城市污水处理和再生水利用", "坚持", "统一规划", ["合理布局", "配套建设"]⟩
theorem rule_c71cad8116bb_5 (e : Evidence) :
    review check_c71cad8116bb_5 e = .unmet ↔ gap check_c71cad8116bb_5 e :=
  gap_iff check_c71cad8116bb_5 e
example : tests check_c71cad8116bb_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第二十三条（节选）　开发利用城市绿地地下空间的，应当符合建设规范，
标准规范核对
-/
def check_b6800c02fabb_23 : Rule := ⟨.technical, "开发利用城市绿地地下空间的，", "符合", "建设规范", []⟩
theorem rule_b6800c02fabb_23 (e : Evidence) :
    review check_b6800c02fabb_23 e = .unmet ↔ gap check_b6800c02fabb_23 e :=
  gap_iff check_b6800c02fabb_23 e
example : tests check_b6800c02fabb_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第四条（节选）　城市轨道交通应当遵循统一规划、优先发展、规范服务、安全运营的原则。
并列原则核对
-/
def check_8b2372de0ece_4 : Rule := ⟨.principles, "城市轨道交通", "遵循", "统一规划", ["优先发展", "规范服务", "安全运营"]⟩
theorem rule_8b2372de0ece_4 (e : Evidence) :
    review check_8b2372de0ece_4 e = .unmet ↔ gap check_8b2372de0ece_4 e :=
  gap_iff check_8b2372de0ece_4 e
example : tests check_8b2372de0ece_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第十二条（节选）　城市轨道交通建设必须坚持先勘察、后设计、再施工的原则，
并列原则核对
-/
def check_8b2372de0ece_12 : Rule := ⟨.principles, "城市轨道交通建设", "坚持", "先勘察", ["后设计", "再施工"]⟩
theorem rule_8b2372de0ece_12 (e : Evidence) :
    review check_8b2372de0ece_12 e = .unmet ↔ gap check_8b2372de0ece_12 e :=
  gap_iff check_8b2372de0ece_12 e
example : tests check_8b2372de0ece_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第二十五条（节选）　综合开发方案应当符合城市轨道交通规划，
规划方案核对
-/
def check_8b2372de0ece_25 : Rule := ⟨.planning, "综合开发方案", "符合", "城市轨道交通规划", []⟩
theorem rule_8b2372de0ece_25 (e : Evidence) :
    review check_8b2372de0ece_25 e = .unmet ↔ gap check_8b2372de0ece_25 e :=
  gap_iff check_8b2372de0ece_25 e
example : tests check_8b2372de0ece_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第二十八条（节选）　城市饮用水地下水源二级保护区内的地表水水质必须符合国家标准。
标准规范核对
-/
def check_db0e6432d667_28 : Rule := ⟨.technical, "城市饮用水地下水源二级保护区内的地表水水质", "符合", "国家标准", []⟩
theorem rule_db0e6432d667_28 (e : Evidence) :
    review check_db0e6432d667_28 e = .unmet ↔ gap check_db0e6432d667_28 e :=
  gap_iff check_db0e6432d667_28 e
example : tests check_db0e6432d667_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第二十九条（节选）　接受委托的第三方治理企业应当遵守环境保护法律、法规和相关技术规范。
标准规范核对
-/
def check_cb6296618fdc_29 : Rule := ⟨.technical, "接受委托的第三方治理企业", "遵守", "环境保护法律、法规和相关技术规范", []⟩
theorem rule_cb6296618fdc_29 (e : Evidence) :
    review check_cb6296618fdc_29 e = .unmet ↔ gap check_cb6296618fdc_29 e :=
  gap_iff check_cb6296618fdc_29 e
example : tests check_cb6296618fdc_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第十五条（节选）　城市住宅小区、机关、学校等单位建设的道路、排水、照明设施，应当符合市政工程设施建设技术规范，
标准规范核对
-/
def check_138cc67b1861_15 : Rule := ⟨.technical, "城市住宅小区、机关、学校等单位建设的道路、排水、照明设施，", "符合", "市政工程设施建设技术规范", []⟩
theorem rule_138cc67b1861_15 (e : Evidence) :
    review check_138cc67b1861_15 e = .unmet ↔ gap check_138cc67b1861_15 e :=
  gap_iff check_138cc67b1861_15 e
example : tests check_138cc67b1861_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第十条（节选）　建筑外立面装饰装修应当符合城市风貌相关规划和城市容貌标准。
标准规范核对
-/
def check_f4013dba9c85_10 : Rule := ⟨.technical, "建筑外立面装饰装修", "符合", "城市风貌相关规划和城市容貌标准", []⟩
theorem rule_f4013dba9c85_10 (e : Evidence) :
    review check_f4013dba9c85_10 e = .unmet ↔ gap check_f4013dba9c85_10 e :=
  gap_iff check_f4013dba9c85_10 e
example : tests check_f4013dba9c85_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第四十条（节选）　封闭阳台以及安装空调外机、太阳能热水器、防盗网、遮阳罩等设施的，应当遵守物业管理有关规定，
规定要求核对
-/
def check_f4013dba9c85_40 : Rule := ⟨.provisions, "封闭阳台以及安装空调外机、太阳能热水器、防盗网、遮阳罩等设施的，", "遵守", "物业管理有关规定", []⟩
theorem rule_f4013dba9c85_40 (e : Evidence) :
    review check_f4013dba9c85_40 e = .unmet ↔ gap check_f4013dba9c85_40 e :=
  gap_iff check_f4013dba9c85_40 e
example : tests check_f4013dba9c85_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第四条（节选）　从事建设工程勘察、设计活动，应当坚持先勘察、后设计、再施工的原则。
并列原则核对
-/
def check_09679902a487_4 : Rule := ⟨.principles, "从事建设工程勘察、设计活动，", "坚持", "先勘察", ["后设计", "再施工"]⟩
theorem rule_09679902a487_4 (e : Evidence) :
    review check_09679902a487_4 e = .unmet ↔ gap check_09679902a487_4 e :=
  gap_iff check_09679902a487_4 e
example : tests check_09679902a487_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第二十一条（节选）　建设工程勘察、设计费用，应当执行国家有关规定。
规定要求核对
-/
def check_09679902a487_21 : Rule := ⟨.provisions, "建设工程勘察、设计费用，", "执行", "国家有关规定", []⟩
theorem rule_09679902a487_21 (e : Evidence) :
    review check_09679902a487_21 e = .unmet ↔ gap check_09679902a487_21 e :=
  gap_iff check_09679902a487_21 e
example : tests check_09679902a487_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第二十四条（节选）　建设工程勘察、设计应当遵守国家有关建设工程勘察、设计程序的规定，
规定要求核对
-/
def check_09679902a487_24 : Rule := ⟨.provisions, "建设工程勘察、设计", "遵守", "国家有关建设工程勘察、设计程序的规定", []⟩
theorem rule_09679902a487_24 (e : Evidence) :
    review check_09679902a487_24 e = .unmet ↔ gap check_09679902a487_24 e :=
  gap_iff check_09679902a487_24 e
example : tests check_09679902a487_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第四条（节选）　户外广告设置应当坚持统一规划、总量控制、合理布局、安全规范、文明美观的原则。
并列原则核对
-/
def check_99a294d7202d_4 : Rule := ⟨.principles, "户外广告设置", "坚持", "统一规划", ["总量控制", "合理布局", "安全规范", "文明美观"]⟩
theorem rule_99a294d7202d_4 (e : Evidence) :
    review check_99a294d7202d_4 e = .unmet ↔ gap check_99a294d7202d_4 e :=
  gap_iff check_99a294d7202d_4 e
example : tests check_99a294d7202d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第三十条（节选）　设置户外广告设施应当符合户外广告设置规划、设施技术规范和节能、安全、生态环保的要求，
规定要求核对
-/
def check_99a294d7202d_30 : Rule := ⟨.provisions, "设置户外广告设施", "符合", "户外广告设置规划、设施技术规范和节能、安全、生态环保的要求", []⟩
theorem rule_99a294d7202d_30 (e : Evidence) :
    review check_99a294d7202d_30 e = .unmet ↔ gap check_99a294d7202d_30 e :=
  gap_iff check_99a294d7202d_30 e
example : tests check_99a294d7202d_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第三条（节选）　改革创新应当遵循法律、法规的规定，
规定要求核对
-/
def check_9d14d03d1de7_3 : Rule := ⟨.provisions, "改革创新", "遵循", "法律、法规的规定", []⟩
theorem rule_9d14d03d1de7_3 (e : Evidence) :
    review check_9d14d03d1de7_3 e = .unmet ↔ gap check_9d14d03d1de7_3 e :=
  gap_iff check_9d14d03d1de7_3 e
example : tests check_9d14d03d1de7_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第十条（节选）　新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、城乡道路、交通运输设施等，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_6506d34250ff_10 : Rule := ⟨.technical, "新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、城乡道路、交通运输设施等，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_6506d34250ff_10 (e : Evidence) :
    review check_6506d34250ff_10 e = .unmet ↔ gap check_6506d34250ff_10 e :=
  gap_iff check_6506d34250ff_10 e
example : tests check_6506d34250ff_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第十四条（节选）　老年人在享受优待服务时，应当遵守服务单位有关管理制度，
规定要求核对
-/
def check_6506d34250ff_14 : Rule := ⟨.provisions, "老年人在享受优待服务时，", "遵守", "服务单位有关管理制度", []⟩
theorem rule_6506d34250ff_14 (e : Evidence) :
    review check_6506d34250ff_14 e = .unmet ↔ gap check_6506d34250ff_14 e :=
  gap_iff check_6506d34250ff_14 e
example : tests check_6506d34250ff_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第十三条（节选）　利用土地、森林、山地、水域、湿地等自然资源开发旅游项目的，应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_14146639e4df_13 : Rule := ⟨.provisions, "利用土地、森林、山地、水域、湿地等自然资源开发旅游项目的，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_14146639e4df_13 (e : Evidence) :
    review check_14146639e4df_13 e = .unmet ↔ gap check_14146639e4df_13 e :=
  gap_iff check_14146639e4df_13 e
example : tests check_14146639e4df_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第四十二条（节选）　旅游客运车辆应当符合国家有关安全服务质量标准。
标准规范核对
-/
def check_14146639e4df_42 : Rule := ⟨.technical, "旅游客运车辆", "符合", "国家有关安全服务质量标准", []⟩
theorem rule_14146639e4df_42 (e : Evidence) :
    review check_14146639e4df_42 e = .unmet ↔ gap check_14146639e4df_42 e :=
  gap_iff check_14146639e4df_42 e
example : tests check_14146639e4df_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第三条（节选）　村镇建设应当坚持统筹城乡、统一规划、合理布局、节约土地、因地制宜、突出特色的原则，
并列原则核对
-/
def check_d93acc19c5bc_3 : Rule := ⟨.principles, "村镇建设", "坚持", "统筹城乡", ["统一规划", "合理布局", "节约土地", "因地制宜", "突出特色"]⟩
theorem rule_d93acc19c5bc_3 (e : Evidence) :
    review check_d93acc19c5bc_3 e = .unmet ↔ gap check_d93acc19c5bc_3 e :=
  gap_iff check_d93acc19c5bc_3 e
example : tests check_d93acc19c5bc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第八条（节选）　村镇建设应当符合镇规划、村庄规划及土地利用总体规划。
规划方案核对
-/
def check_d93acc19c5bc_8 : Rule := ⟨.planning, "村镇建设", "符合", "镇规划、村庄规划及土地利用总体规划", []⟩
theorem rule_d93acc19c5bc_8 (e : Evidence) :
    review check_d93acc19c5bc_8 e = .unmet ↔ gap check_d93acc19c5bc_8 e :=
  gap_iff check_d93acc19c5bc_8 e
example : tests check_d93acc19c5bc_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第九条（节选）　民用建筑建设项目的建设、设计、审查、施工、检测、监理等单位应当执行国家和地方建筑节能强制性标准。
标准规范核对
-/
def check_954c46650cc6_9 : Rule := ⟨.technical, "民用建筑建设项目的建设、设计、审查、施工、检测、监理等单位", "执行", "国家和地方建筑节能强制性标准", []⟩
theorem rule_954c46650cc6_9 (e : Evidence) :
    review check_954c46650cc6_9 e = .unmet ↔ gap check_954c46650cc6_9 e :=
  gap_iff check_954c46650cc6_9 e
example : tests check_954c46650cc6_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第二十八条（节选）　既有民用建筑节能改造应当坚持统筹安排、节能环保、经济实用、技术可行、保障安全的原则，
并列原则核对
-/
def check_954c46650cc6_28 : Rule := ⟨.principles, "既有民用建筑节能改造", "坚持", "统筹安排", ["节能环保", "经济实用", "技术可行", "保障安全"]⟩
theorem rule_954c46650cc6_28 (e : Evidence) :
    review check_954c46650cc6_28 e = .unmet ↔ gap check_954c46650cc6_28 e :=
  gap_iff check_954c46650cc6_28 e
example : tests check_954c46650cc6_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第三十八条（节选）　绿色建筑项目的建设、勘察、设计、施工、监理、施工图审查等单位应当执行绿色建筑相关标准，
标准规范核对
-/
def check_954c46650cc6_38 : Rule := ⟨.technical, "绿色建筑项目的建设、勘察、设计、施工、监理、施工图审查等单位", "执行", "绿色建筑相关标准", []⟩
theorem rule_954c46650cc6_38 (e : Evidence) :
    review check_954c46650cc6_38 e = .unmet ↔ gap check_954c46650cc6_38 e :=
  gap_iff check_954c46650cc6_38 e
example : tests check_954c46650cc6_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第十一条（节选）　本市行政区域内重大工程建设项目的规划，应当符合气象灾害防御规划的要求。
规划方案核对
-/
def check_d54a50f9525d_11 : Rule := ⟨.planning, "本市行政区域内重大工程建设项目的规划，", "符合", "气象灾害防御规划的要求", []⟩
theorem rule_d54a50f9525d_11 (e : Evidence) :
    review check_d54a50f9525d_11 e = .unmet ↔ gap check_d54a50f9525d_11 e :=
  gap_iff check_d54a50f9525d_11 e
example : tests check_d54a50f9525d_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第四十五条（节选）　使用农药应当符合国家有关农药安全使用的规定和标准。
标准规范核对
-/
def check_13c7196527c7_45 : Rule := ⟨.technical, "使用农药", "符合", "国家有关农药安全使用的规定和标准", []⟩
theorem rule_13c7196527c7_45 (e : Evidence) :
    review check_13c7196527c7_45 e = .unmet ↔ gap check_13c7196527c7_45 e :=
  gap_iff check_13c7196527c7_45 e
example : tests check_13c7196527c7_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第四条（节选）　流动人口计划生育工作应当坚持公平对待、合理引导、完善管理、优质服务的原则。
并列原则核对
-/
def check_4c967de3368c_4 : Rule := ⟨.principles, "流动人口计划生育工作", "坚持", "公平对待", ["合理引导", "完善管理", "优质服务"]⟩
theorem rule_4c967de3368c_4 (e : Evidence) :
    review check_4c967de3368c_4 e = .unmet ↔ gap check_4c967de3368c_4 e :=
  gap_iff check_4c967de3368c_4 e
example : tests check_4c967de3368c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第四条（节选）　灞河重点区域风貌管控应当遵循规划引领、突出特色、严格管理、有效保护的原则。
并列原则核对
-/
def check_fb8aa0af7602_4 : Rule := ⟨.principles, "灞河重点区域风貌管控", "遵循", "规划引领", ["突出特色", "严格管理", "有效保护"]⟩
theorem rule_fb8aa0af7602_4 (e : Evidence) :
    review check_fb8aa0af7602_4 e = .unmet ↔ gap check_fb8aa0af7602_4 e :=
  gap_iff check_fb8aa0af7602_4 e
example : tests check_fb8aa0af7602_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第十一条（节选）　临河建筑退让用地界线距离应当符合本市相关规范的要求，
规定要求核对
-/
def check_fb8aa0af7602_11 : Rule := ⟨.provisions, "临河建筑退让用地界线距离", "符合", "本市相关规范的要求", []⟩
theorem rule_fb8aa0af7602_11 (e : Evidence) :
    review check_fb8aa0af7602_11 e = .unmet ↔ gap check_fb8aa0af7602_11 e :=
  gap_iff check_fb8aa0af7602_11 e
example : tests check_fb8aa0af7602_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第三十四条（节选）　在用机动车辆噪声排放，应当符合国家规定的噪声排放标准。
标准规范核对
-/
def check_0ca721803c3d_34 : Rule := ⟨.technical, "在用机动车辆噪声排放，", "符合", "国家规定的噪声排放标准", []⟩
theorem rule_0ca721803c3d_34 (e : Evidence) :
    review check_0ca721803c3d_34 e = .unmet ↔ gap check_0ca721803c3d_34 e :=
  gap_iff check_0ca721803c3d_34 e
example : tests check_0ca721803c3d_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第十九条（节选）　其他从事急救医疗活动的医疗机构，应当遵守法律、法规有关急救医疗的规定，
规定要求核对
-/
def check_c93f040a9dc9_19 : Rule := ⟨.provisions, "其他从事急救医疗活动的医疗机构，", "遵守", "法律、法规有关急救医疗的规定", []⟩
theorem rule_c93f040a9dc9_19 (e : Evidence) :
    review check_c93f040a9dc9_19 e = .unmet ↔ gap check_c93f040a9dc9_19 e :=
  gap_iff check_c93f040a9dc9_19 e
example : tests check_c93f040a9dc9_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第三十条（节选）　涉及秦岭的各类区域规划和专项规划，应当符合省秦岭生态环境保护总体规划、秦岭生态环境保护规划的要求，
规划方案核对
-/
def check_d3c2dd0ec7f5_30 : Rule := ⟨.planning, "涉及秦岭的各类区域规划和专项规划，", "符合", "省秦岭生态环境保护总体规划、秦岭生态环境保护规划的要求", []⟩
theorem rule_d3c2dd0ec7f5_30 (e : Evidence) :
    review check_d3c2dd0ec7f5_30 e = .unmet ↔ gap check_d3c2dd0ec7f5_30 e :=
  gap_iff check_d3c2dd0ec7f5_30 e
example : tests check_d3c2dd0ec7f5_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第五十九条（节选）　古镇古村内新建、改建、扩建建筑物、构筑物和修缮具有代表性的古民居、店铺等传统建筑，应当符合秦岭生态环境保护规划和村镇规划要求，
规划方案核对
-/
def check_d3c2dd0ec7f5_59 : Rule := ⟨.planning, "古镇古村内新建、改建、扩建建筑物、构筑物和修缮具有代表性的古民居、店铺等传统建筑，", "符合", "秦岭生态环境保护规划和村镇规划要求", []⟩
theorem rule_d3c2dd0ec7f5_59 (e : Evidence) :
    review check_d3c2dd0ec7f5_59 e = .unmet ↔ gap check_d3c2dd0ec7f5_59 e :=
  gap_iff check_d3c2dd0ec7f5_59 e
example : tests check_d3c2dd0ec7f5_59 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第二十八条（节选）　新建农田灌溉设施应当符合国家节水灌溉标准，
标准规范核对
-/
def check_4cd559c5f47e_28 : Rule := ⟨.technical, "新建农田灌溉设施", "符合", "国家节水灌溉标准", []⟩
theorem rule_4cd559c5f47e_28 (e : Evidence) :
    review check_4cd559c5f47e_28 e = .unmet ↔ gap check_4cd559c5f47e_28 e :=
  gap_iff check_4cd559c5f47e_28 e
example : tests check_4cd559c5f47e_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第四条（节选）　集中供热应当遵循统筹规划、优化配置、节能环保、规范服务、强化监管的原则。
并列原则核对
-/
def check_e4c0864c3966_4 : Rule := ⟨.principles, "集中供热", "遵循", "统筹规划", ["优化配置", "节能环保", "规范服务", "强化监管"]⟩
theorem rule_e4c0864c3966_4 (e : Evidence) :
    review check_e4c0864c3966_4 e = .unmet ↔ gap check_e4c0864c3966_4 e :=
  gap_iff check_e4c0864c3966_4 e
example : tests check_e4c0864c3966_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第十九条（节选）　使用的设备、管材和计量器具，应当符合设计要求和国家规定的产品质量标准，
标准规范核对
-/
def check_e4c0864c3966_19 : Rule := ⟨.technical, "使用的设备、管材和计量器具，", "符合", "设计要求和国家规定的产品质量标准", []⟩
theorem rule_e4c0864c3966_19 (e : Evidence) :
    review check_e4c0864c3966_19 e = .unmet ↔ gap check_e4c0864c3966_19 e :=
  gap_iff check_e4c0864c3966_19 e
example : tests check_e4c0864c3966_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第六条（节选）　审查预算草案，应当遵循真实、合法、效益和具有预测性的原则。
并列原则核对
-/
def check_e4794d8d1fb3_6 : Rule := ⟨.principles, "审查预算草案，", "遵循", "真实", ["合法", "效益和具有预测性"]⟩
theorem rule_e4794d8d1fb3_6 (e : Evidence) :
    review check_e4794d8d1fb3_6 e = .unmet ↔ gap check_e4794d8d1fb3_6 e :=
  gap_iff check_e4794d8d1fb3_6 e
example : tests check_e4794d8d1fb3_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
