import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第二十一条（节选）　人防工程维修、设备设施保养，应当严格执行国家有关的技术规范，建立健全工程维修保养档案。
并列行动分别核对
-/
def check_c198bf5948d9_21 : Rule :=
  ⟨"人防工程维修、设备设施保养，应当", "严格执行国家有关的技术规范", "", "建立健全工程维修保养档案", .must⟩
theorem rule_c198bf5948d9_21 (e : Evidence) :
    review check_c198bf5948d9_21 e = .met ↔ complete check_c198bf5948d9_21 e :=
  met_iff check_c198bf5948d9_21 e
example : tests check_c198bf5948d9_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第十九条（节选）　从业人员应当持执业信息卡实名执业，并在其提供服务的住房租赁合同或者房地产经纪合同上签字、注明执业信息卡编号。
同案两步履行核对
-/
def check_ced654bb83db_19 : Rule :=
  ⟨"从业人员应当", "持执业信息卡实名执业", "并", "在其提供服务的住房租赁合同或者房地产经纪合同上签字、注明执业信息卡编号", .must⟩
theorem rule_ced654bb83db_19 (e : Evidence) :
    review check_ced654bb83db_19 e = .met ↔ complete check_ced654bb83db_19 e :=
  met_iff check_ced654bb83db_19 e
example : tests check_ced654bb83db_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第二十八条（节选）　农村公路养护资金应当用于农村公路养护，不得截留、挪用、侵占。
同案履行及禁止核对
-/
def check_a64842f22181_28 : Rule :=
  ⟨"农村公路养护资金应当", "用于农村公路养护", "不得", "截留、挪用、侵占", .mustNot⟩
theorem rule_a64842f22181_28 (e : Evidence) :
    review check_a64842f22181_28 e = .met ↔ complete check_a64842f22181_28 e :=
  met_iff check_a64842f22181_28 e
example : tests check_a64842f22181_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第二十条（节选）　用水单位的设备、空调等冷却水应当循环使用，不得直接排放。
同案履行及禁止核对
-/
def check_09ed195d39de_20 : Rule :=
  ⟨"用水单位的设备、空调等冷却水应当", "循环使用", "不得", "直接排放", .mustNot⟩
theorem rule_09ed195d39de_20 (e : Evidence) :
    review check_09ed195d39de_20 e = .met ↔ complete check_09ed195d39de_20 e :=
  met_iff check_09ed195d39de_20 e
example : tests check_09ed195d39de_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第二十六条（节选）　养犬人饲养犬只应当采取安全措施，不得损害社会公共利益和他人合法权益。
同案履行及禁止核对
-/
def check_36189ff49cb2_26 : Rule :=
  ⟨"养犬人饲养犬只应当", "采取安全措施", "不得", "损害社会公共利益和他人合法权益", .mustNot⟩
theorem rule_36189ff49cb2_26 (e : Evidence) :
    review check_36189ff49cb2_26 e = .met ↔ complete check_36189ff49cb2_26 e :=
  met_iff check_36189ff49cb2_26 e
example : tests check_36189ff49cb2_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第十五条（节选）　存储数据，应当选择安全性能、防护级别与其安全等级相匹配的存储载体，并且依法进行管理和维护。
同案两步履行核对
-/
def check_ff4c707c008f_15 : Rule :=
  ⟨"存储数据，应当", "选择安全性能、防护级别与其安全等级相匹配的存储载体", "并且", "依法进行管理和维护", .must⟩
theorem rule_ff4c707c008f_15 (e : Evidence) :
    review check_ff4c707c008f_15 e = .met ↔ complete check_ff4c707c008f_15 e :=
  met_iff check_ff4c707c008f_15 e
example : tests check_ff4c707c008f_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第四十四条（节选）　受理投诉的部门或者机构应当及时处理，并且将处理结果告知投诉人。
同案两步履行核对
-/
def check_9eca3a134421_44 : Rule :=
  ⟨"受理投诉的部门或者机构应当", "及时处理", "并且", "将处理结果告知投诉人", .must⟩
theorem rule_9eca3a134421_44 (e : Evidence) :
    review check_9eca3a134421_44 e = .met ↔ complete check_9eca3a134421_44 e :=
  met_iff check_9eca3a134421_44 e
example : tests check_9eca3a134421_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第十六条（节选）　城镇范围内新建、改建、扩建工程项目的附属绿化工程建设资金，应当按照不低于该项目总投资金额0.5%的比例预算列支，并用于绿地建设。
同案两步履行核对
-/
def check_43158a6b936e_16 : Rule :=
  ⟨"城镇范围内新建、改建、扩建工程项目的附属绿化工程建设资金，应当", "按照不低于该项目总投资金额0.5%的比例预算列支", "并", "用于绿地建设", .must⟩
theorem rule_43158a6b936e_16 (e : Evidence) :
    review check_43158a6b936e_16 e = .met ↔ complete check_43158a6b936e_16 e :=
  met_iff check_43158a6b936e_16 e
example : tests check_43158a6b936e_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第十九条（节选）　在本市从事网络预约出租汽车、网络货物运输和互联网租赁自行车的经营服务企业，应当将本企业基础信息、车辆及其营运等信息录入各自相应信息系统，并接入市交通主管部门监管平台。
同案两步履行核对
-/
def check_ff29260a9f8b_19 : Rule :=
  ⟨"在本市从事网络预约出租汽车、网络货物运输和互联网租赁自行车的经营服务企业，应当", "将本企业基础信息、车辆及其营运等信息录入各自相应信息系统", "并", "接入市交通主管部门监管平台", .must⟩
theorem rule_ff29260a9f8b_19 (e : Evidence) :
    review check_ff29260a9f8b_19 e = .met ↔ complete check_ff29260a9f8b_19 e :=
  met_iff check_ff29260a9f8b_19 e
example : tests check_ff29260a9f8b_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第三十四条（节选）　青岩古镇核心保护范围内因游客数量可能达到最大承载量时，古镇管理机构、景区经营管理单位等应当采取措施疏散、控制人流量，并即时向社会公告。
同案两步履行核对
-/
def check_d95d3177fdf7_34 : Rule :=
  ⟨"青岩古镇核心保护范围内因游客数量可能达到最大承载量时，古镇管理机构、景区经营管理单位等应当", "采取措施疏散、控制人流量", "并", "即时向社会公告", .must⟩
theorem rule_d95d3177fdf7_34 (e : Evidence) :
    review check_d95d3177fdf7_34 e = .met ↔ complete check_d95d3177fdf7_34 e :=
  met_iff check_d95d3177fdf7_34 e
example : tests check_d95d3177fdf7_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
