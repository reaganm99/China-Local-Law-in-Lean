import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第八条（节选）　申领《特种行业许可证》，应当提交下列材料：（一）经营场所和相关设备设施的证明；（二）拟任法定代表人或者负责人的身份证件；（三）经营场所地理位置和内部结构平面示意图；（四）市场监督管理部门核发的营业执照；（五）依法应当提交的其他相关材料。
逐项要求的履行记录
-/
def check_a57812cb04a6_8 : Rule :=
  ⟨"申领《特种行业许可证》，应当提交下列材料：", .duty, ["经营场所和相关设备设施的证明", "拟任法定代表人或者负责人的身份证件", "经营场所地理位置和内部结构平面示意图", "市场监督管理部门核发的营业执照", "依法应当提交的其他相关材料"]⟩
theorem rule_a57812cb04a6_8 (e : Evidence) :
    confirmed check_a57812cb04a6_8 e = true ↔ e.sameCase = true ∧ e.common check_a57812cb04a6_8.head = .yes ∧
      (∃ s ∈ check_a57812cb04a6_8.items, matched check_a57812cb04a6_8 e s = true) ∧
      (requiresAll check_a57812cb04a6_8.mode = true → ∀ s ∈ check_a57812cb04a6_8.items, accounted check_a57812cb04a6_8 e s = true) :=
  confirmed_iff check_a57812cb04a6_8 e
set_option maxRecDepth 4096 in
example : tests check_a57812cb04a6_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第二十二条（节选）　从事寄卖业、二手机动车交易业经营活动应当遵守下列规定：（一）登记物品的名称、数量、规格和新旧程度等信息以及物品所属单位名称或者个人的姓名、住址、身份证件种类和号码；（二）物品为机动车的，核对行驶证原件，登记车辆的号牌、车型、发动机号码、车架号码、厂牌型号、车身颜色；（三）拟改变经营物品原貌的，在经营物品改变原貌前拍照并保存其照片；（四）登记材料和照片至少保存一年。
逐项要求的履行记录
-/
def check_a57812cb04a6_22 : Rule :=
  ⟨"从事寄卖业、二手机动车交易业经营活动应当遵守下列规定：", .duty, ["登记物品的名称、数量、规格和新旧程度等信息以及物品所属单位名称或者个人的姓名、住址、身份证件种类和号码", "物品为机动车的，核对行驶证原件，登记车辆的号牌、车型、发动机号码、车架号码、厂牌型号、车身颜色", "拟改变经营物品原貌的，在经营物品改变原貌前拍照并保存其照片", "登记材料和照片至少保存一年"]⟩
theorem rule_a57812cb04a6_22 (e : Evidence) :
    confirmed check_a57812cb04a6_22 e = true ↔ e.sameCase = true ∧ e.common check_a57812cb04a6_22.head = .yes ∧
      (∃ s ∈ check_a57812cb04a6_22.items, matched check_a57812cb04a6_22 e s = true) ∧
      (requiresAll check_a57812cb04a6_22.mode = true → ∀ s ∈ check_a57812cb04a6_22.items, accounted check_a57812cb04a6_22 e s = true) :=
  confirmed_iff check_a57812cb04a6_22 e
set_option maxRecDepth 4096 in
example : tests check_a57812cb04a6_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
