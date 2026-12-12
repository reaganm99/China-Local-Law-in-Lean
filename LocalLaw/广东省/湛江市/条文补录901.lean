import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第八条（节选）　配套设施设备和相关场地能够分割、独立使用的，可以划定为不同的物业管理区域。
条件许可行为
-/
def check_fe565ba2ea69_8 : Rule := ⟨.may, some "配套设施设备和相关场地能够分割、独立使用的", none, "划定为不同的物业管理区域"⟩
theorem rule_fe565ba2ea69_8 (x : Request) :
    basis check_fe565ba2ea69_8 x = .allowed ↔ established check_fe565ba2ea69_8 x :=
  basis_iff check_fe565ba2ea69_8 x
example : tests check_fe565ba2ea69_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第三十二条（节选）　城市管理和综合执法部门可以面向社会公开选任社会监督员。
主体许可行为
-/
def check_2c29fa8beeac_32 : Rule := ⟨.may, none, some "城市管理和综合执法部门", "面向社会公开选任社会监督员"⟩
theorem rule_2c29fa8beeac_32 (x : Request) :
    basis check_2c29fa8beeac_32 x = .allowed ↔ established check_2c29fa8beeac_32 x :=
  basis_iff check_2c29fa8beeac_32 x
example : tests check_2c29fa8beeac_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第三十三条（节选）　任何单位和个人有权对违反生活垃圾分类管理的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_2c29fa8beeac_33 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾分类管理的行为进行劝阻、投诉和举报"⟩
theorem rule_2c29fa8beeac_33 (x : Request) :
    basis check_2c29fa8beeac_33 x = .entitled ↔ established check_2c29fa8beeac_33 x :=
  basis_iff check_2c29fa8beeac_33 x
example : tests check_2c29fa8beeac_33 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
