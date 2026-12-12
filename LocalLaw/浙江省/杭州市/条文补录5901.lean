import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第四条（节选）　会展业发展遵循政府引导、市场运作、公平竞争、行业自律的原则。
多项原则分项复核
-/
def check_4334ea68a10f_4 : Rule :=
  ⟨"会展业发展", "遵循", "政府引导", "市场运作", ["公平竞争", "行业自律"]⟩
theorem rule_4334ea68a10f_4 (e : Evidence) :
    review check_4334ea68a10f_4 e = .met ↔ confirmed check_4334ea68a10f_4 e :=
  met_iff check_4334ea68a10f_4 e
example : tests check_4334ea68a10f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第四条（节选）　具身智能机器人产业发展应当坚持有效市场与有为政府相结合，遵循创新驱动、场景牵引、生态协同、安全可控的原则。
多项原则分项复核
-/
def check_abe2750c26eb_4 : Rule :=
  ⟨"具身智能机器人产业发展应当坚持有效市场与有为政府相结合，", "遵循", "创新驱动", "场景牵引", ["生态协同", "安全可控"]⟩
theorem rule_abe2750c26eb_4 (e : Evidence) :
    review check_abe2750c26eb_4 e = .met ↔ confirmed check_abe2750c26eb_4 e :=
  met_iff check_abe2750c26eb_4 e
example : tests check_abe2750c26eb_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文节选
第十二条（节选）　机关、企业、事业单位、社会团体和其他组织应当根据本单位特点，按照因地制宜、因时制宜、小型多样、注重实效的原则，
多项原则分项复核
-/
def check_30e8f663053d_12 : Rule :=
  ⟨"机关、企业、事业单位、社会团体和其他组织应当根据本单位特点，", "按照", "因地制宜", "因时制宜", ["小型多样", "注重实效"]⟩
theorem rule_30e8f663053d_12 (e : Evidence) :
    review check_30e8f663053d_12 e = .met ↔ confirmed check_30e8f663053d_12 e :=
  met_iff check_30e8f663053d_12 e
example : tests check_30e8f663053d_12 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第十条（节选）　编制公共汽车客运专项规划应当从经济社会发展的实际需要出发，按照统筹协调、适度超前、方便出行的原则，
多项原则分项复核
-/
def check_817154cf3755_10 : Rule :=
  ⟨"编制公共汽车客运专项规划应当从经济社会发展的实际需要出发，", "按照", "统筹协调", "适度超前", ["方便出行"]⟩
theorem rule_817154cf3755_10 (e : Evidence) :
    review check_817154cf3755_10 e = .met ↔ confirmed check_817154cf3755_10 e :=
  met_iff check_817154cf3755_10 e
example : tests check_817154cf3755_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第三条（节选）　农村集体经济组织的财务管理活动应当接受中国共产党农村基层组织的具体领导，遵循民主管理、公开透明、成员受益、支持公益的原则，
多项原则分项复核
-/
def check_e52333f8db5c_3 : Rule :=
  ⟨"农村集体经济组织的财务管理活动应当接受中国共产党农村基层组织的具体领导，", "遵循", "民主管理", "公开透明", ["成员受益", "支持公益"]⟩
theorem rule_e52333f8db5c_3 (e : Evidence) :
    review check_e52333f8db5c_3 e = .met ↔ confirmed check_e52333f8db5c_3 e :=
  met_iff check_e52333f8db5c_3 e
example : tests check_e52333f8db5c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第三条（节选）　古城墙保护应当遵循保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_310a62bb0129_3 : Rule :=
  ⟨"古城墙保护应当", "遵循", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_310a62bb0129_3 (e : Evidence) :
    review check_310a62bb0129_3 e = .met ↔ confirmed check_310a62bb0129_3 e :=
  met_iff check_310a62bb0129_3 e
example : tests check_310a62bb0129_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第四条（节选）　建设工程施工安全管理，坚持安全第一、预防为主、综合治理的原则，
多项原则分项复核
-/
def check_9068ab1e158f_4 : Rule :=
  ⟨"建设工程施工安全管理，", "坚持", "安全第一", "预防为主", ["综合治理"]⟩
theorem rule_9068ab1e158f_4 (e : Evidence) :
    review check_9068ab1e158f_4 e = .met ↔ confirmed check_9068ab1e158f_4 e :=
  met_iff check_9068ab1e158f_4 e
example : tests check_9068ab1e158f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第五条（节选）　处理涉及个人信息的数据应当遵循合法、正当、必要、诚信原则，
多项原则分项复核
-/
def check_920313a43a78_5 : Rule :=
  ⟨"处理涉及个人信息的数据应当", "遵循", "合法", "正当", ["必要", "诚信"]⟩
theorem rule_920313a43a78_5 (e : Evidence) :
    review check_920313a43a78_5 e = .met ↔ confirmed check_920313a43a78_5 e :=
  met_iff check_920313a43a78_5 e
example : tests check_920313a43a78_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第十八条（节选）　除因防洪、航道、港口或者其他水工程占用河道管理范围及蓄滞洪区内的湿地外，经依法批准占用市级湿地、县级湿地的，建设单位应当按照先补后占、占补平衡的原则，
并列原则分项复核
-/
def check_c2bb5514f5c1_18 : Rule :=
  ⟨"除因防洪、航道、港口或者其他水工程占用河道管理范围及蓄滞洪区内的湿地外，经依法批准占用市级湿地、县级湿地的，建设单位应当", "按照", "先补后占", "占补平衡", []⟩
theorem rule_c2bb5514f5c1_18 (e : Evidence) :
    review check_c2bb5514f5c1_18 e = .met ↔ confirmed check_c2bb5514f5c1_18 e :=
  met_iff check_c2bb5514f5c1_18 e
example : tests check_c2bb5514f5c1_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第三条（节选）　燃气工作遵循统筹规划、保障安全、确保供应、规范服务、节能高效、方便用户的原则。
多项原则分项复核
-/
def check_3538b5e4481e_3 : Rule :=
  ⟨"燃气工作", "遵循", "统筹规划", "保障安全", ["确保供应", "规范服务", "节能高效", "方便用户"]⟩
theorem rule_3538b5e4481e_3 (e : Evidence) :
    review check_3538b5e4481e_3 e = .met ↔ confirmed check_3538b5e4481e_3 e :=
  met_iff check_3538b5e4481e_3 e
example : tests check_3538b5e4481e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第三条（节选）　精神卫生工作应当遵循预防为主、防治结合、重点干预、广泛覆盖的原则，
多项原则分项复核
-/
def check_75bf4d77c42c_3 : Rule :=
  ⟨"精神卫生工作应当", "遵循", "预防为主", "防治结合", ["重点干预", "广泛覆盖"]⟩
theorem rule_75bf4d77c42c_3 (e : Evidence) :
    review check_75bf4d77c42c_3 e = .met ↔ confirmed check_75bf4d77c42c_3 e :=
  met_iff check_75bf4d77c42c_3 e
example : tests check_75bf4d77c42c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第四条（节选）　良渚古城遗址的保护管理坚持有利于突出中华文明历史文化价值，有利于体现中华民族精神追求，有利于向世人展示全面真实的古代中国和现代中国的总体要求，遵循保护优先、科学规划、合理利用和可持续发展的原则，
多项原则分项复核
-/
def check_89cebb83f849_4 : Rule :=
  ⟨"良渚古城遗址的保护管理坚持有利于突出中华文明历史文化价值，有利于体现中华民族精神追求，有利于向世人展示全面真实的古代中国和现代中国的总体要求，", "遵循", "保护优先", "科学规划", ["合理利用和可持续发展"]⟩
theorem rule_89cebb83f849_4 (e : Evidence) :
    review check_89cebb83f849_4 e = .met ↔ confirmed check_89cebb83f849_4 e :=
  met_iff check_89cebb83f849_4 e
example : tests check_89cebb83f849_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第三条（节选）　本市对养犬实行严格控制、严格管理、禁限结合的原则。
多项原则分项复核
-/
def check_f08faaa45063_3 : Rule :=
  ⟨"本市对养犬", "实行", "严格控制", "严格管理", ["禁限结合"]⟩
theorem rule_f08faaa45063_3 (e : Evidence) :
    review check_f08faaa45063_3 e = .met ↔ confirmed check_f08faaa45063_3 e :=
  met_iff check_f08faaa45063_3 e
example : tests check_f08faaa45063_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第三条（节选）　本市非道路移动机械排气污染防治工作坚持源头治理、分类管理、防治结合、协同监管的原则。
多项原则分项复核
-/
def check_3e7d1a287ad5_3 : Rule :=
  ⟨"本市非道路移动机械排气污染防治工作", "坚持", "源头治理", "分类管理", ["防治结合", "协同监管"]⟩
theorem rule_3e7d1a287ad5_3 (e : Evidence) :
    review check_3e7d1a287ad5_3 e = .met ↔ confirmed check_3e7d1a287ad5_3 e :=
  met_iff check_3e7d1a287ad5_3 e
example : tests check_3e7d1a287ad5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第三条（节选）　高新区应当坚持改革推动、创新驱动和开放带动的发展原则，
并列原则分项复核
-/
def check_d85438399aa2_3 : Rule :=
  ⟨"高新区应当", "坚持", "改革推动", "创新驱动和开放带动的发展", []⟩
theorem rule_d85438399aa2_3 (e : Evidence) :
    review check_d85438399aa2_3 e = .met ↔ confirmed check_d85438399aa2_3 e :=
  met_iff check_d85438399aa2_3 e
example : tests check_d85438399aa2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
