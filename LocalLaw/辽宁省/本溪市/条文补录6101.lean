import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第二十七条（节选）　开发建设单位在办理竣工验收时应当同时向房产行政主管部门提交下列材料：（一）与供水、供电、供气、供热、有线电视、通讯等专业经营单位签订的验收接管协议；（二）前期物业管理招投标备案证或者协议选聘物业服务企业合同，临时管理规约，物业承接查验协议。
列举前两项分别核对
-/
def check_20d1ccc376ad_27 : Rule :=
  ⟨"开发建设单位在办理竣工验收时应当同时向房产行政主管部门提交下列材料", .must, "与供水、供电、供气、供热、有线电视、通讯等专业经营单位签订的验收接管协议", "前期物业管理招投标备案证或者协议选聘物业服务企业合同，临时管理规约，物业承接查验协议"⟩
theorem rule_20d1ccc376ad_27 (e : Evidence) (i : Position) :
    review check_20d1ccc376ad_27 e i = .fulfilled ↔
    e.applies check_20d1ccc376ad_27 i (words check_20d1ccc376ad_27 i) = .yes ∧
    e.fact check_20d1ccc376ad_27 i (words check_20d1ccc376ad_27 i) = .yes :=
  positive_iff check_20d1ccc376ad_27 e i
example : tests check_20d1ccc376ad_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第三十一条（节选）　本条例所称城市绿地包括：（一）公共绿地，即公园、动物园、植物园、广场绿地以及道路、立交桥、沿河两岸绿地；（二）居住区绿地，即居住小区绿地以及居民庭院绿地；
列举前两项归类核对
-/
def check_ccc165c7283c_31 : Rule :=
  ⟨"本条例所称城市绿地包括", .member, "公共绿地，即公园、动物园、植物园、广场绿地以及道路、立交桥、沿河两岸绿地", "居住区绿地，即居住小区绿地以及居民庭院绿地"⟩
theorem rule_ccc165c7283c_31 (e : Evidence) (i : Position) :
    review check_ccc165c7283c_31 e i = .listed ↔
    e.applies check_ccc165c7283c_31 i (words check_ccc165c7283c_31 i) = .yes ∧
    e.fact check_ccc165c7283c_31 i (words check_ccc165c7283c_31 i) = .yes :=
  positive_iff check_ccc165c7283c_31 e i
example : tests check_ccc165c7283c_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第三条（节选）　本条例所称市政设施包括：（一）城市道路，是指城市供车辆、行人通行的道路及其附属设施，包括机动车道、非机动车道、人行步道、地下通道、隔离带、绿化带、路肩、挡土墙、护坡、公共广场、公共停车场、桥梁（含立交桥、人行天桥、高架桥）、涵洞（箱涵）、隧道等；（二）城市道路照明设施，是指用于城市道路、公园和公共绿地等处的路灯配电室、变压器、配电箱、灯杆、灯具、管线、工作井以及附属设备等；
列举前两项归类核对
-/
def check_e302e78354fc_3 : Rule :=
  ⟨"本条例所称市政设施包括", .member, "城市道路，是指城市供车辆、行人通行的道路及其附属设施，包括机动车道、非机动车道、人行步道、地下通道、隔离带、绿化带、路肩、挡土墙、护坡、公共广场、公共停车场、桥梁（含立交桥、人行天桥、高架桥）、涵洞（箱涵）、隧道等", "城市道路照明设施，是指用于城市道路、公园和公共绿地等处的路灯配电室、变压器、配电箱、灯杆、灯具、管线、工作井以及附属设备等"⟩
theorem rule_e302e78354fc_3 (e : Evidence) (i : Position) :
    review check_e302e78354fc_3 e i = .listed ↔
    e.applies check_e302e78354fc_3 i (words check_e302e78354fc_3 i) = .yes ∧
    e.fact check_e302e78354fc_3 i (words check_e302e78354fc_3 i) = .yes :=
  positive_iff check_e302e78354fc_3 e i
example : tests check_e302e78354fc_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第八条（节选）　各级人民政府应当采取以下措施保障残疾人住房：（一）符合经济适用住房购买条件或者廉租住房租赁条件的城镇残疾人家庭，申请购买经济适用住房或者租赁廉租房的，应当给予优先购买或者租赁；（二）享受最低生活保障待遇的城镇残疾人家庭承租公有住房的，可按规定申请住房租金补贴或承租廉租住房；
列举前两项分别核对
-/
def check_c08150552c65_8 : Rule :=
  ⟨"各级人民政府应当采取以下措施保障残疾人住房", .must, "符合经济适用住房购买条件或者廉租住房租赁条件的城镇残疾人家庭，申请购买经济适用住房或者租赁廉租房的，应当给予优先购买或者租赁", "享受最低生活保障待遇的城镇残疾人家庭承租公有住房的，可按规定申请住房租金补贴或承租廉租住房"⟩
theorem rule_c08150552c65_8 (e : Evidence) (i : Position) :
    review check_c08150552c65_8 e i = .fulfilled ↔
    e.applies check_c08150552c65_8 i (words check_c08150552c65_8 i) = .yes ∧
    e.fact check_c08150552c65_8 i (words check_c08150552c65_8 i) = .yes :=
  positive_iff check_c08150552c65_8 e i
example : tests check_c08150552c65_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第二十八条（节选）　自助式物业服务的内容包括：（一）对住宅区物业共用部位、共用设施设备进行日常维修养护；（二）住宅区内共用部位、相关场地的卫生保洁，绿化设施等的管护；
列举前两项归类核对
-/
def check_aebbb4524b01_28 : Rule :=
  ⟨"自助式物业服务的内容包括", .member, "对住宅区物业共用部位、共用设施设备进行日常维修养护", "住宅区内共用部位、相关场地的卫生保洁，绿化设施等的管护"⟩
theorem rule_aebbb4524b01_28 (e : Evidence) (i : Position) :
    review check_aebbb4524b01_28 e i = .listed ↔
    e.applies check_aebbb4524b01_28 i (words check_aebbb4524b01_28 i) = .yes ∧
    e.fact check_aebbb4524b01_28 i (words check_aebbb4524b01_28 i) = .yes :=
  positive_iff check_aebbb4524b01_28 e i
example : tests check_aebbb4524b01_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
