import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第二十五条（节选）　街道办事处、镇人民政府可以组织居（村）民委员会、业主委员会、业主代表等对物业服务人进行服务质量评价。
主体许可行为
-/
def check_edf1389b5a53_25 : Rule := ⟨.may, none, some "街道办事处、镇人民政府", "组织居（村）民委员会、业主委员会、业主代表等对物业服务人进行服务质量评价"⟩
theorem rule_edf1389b5a53_25 (x : Request) :
    basis check_edf1389b5a53_25 x = .allowed ↔ established check_edf1389b5a53_25 x :=
  basis_iff check_edf1389b5a53_25 x
example : tests check_edf1389b5a53_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第二十九条（节选）　单位和个人有权对有关部门及其工作人员不履行或者不正确履行文明行为促进法定职责的行为进行投诉和举报。
主体权利行使
-/
def check_b46706248e9c_29 : Rule := ⟨.right, none, some "单位和个人", "对有关部门及其工作人员不履行或者不正确履行文明行为促进法定职责的行为进行投诉和举报"⟩
theorem rule_b46706248e9c_29 (x : Request) :
    basis check_b46706248e9c_29 x = .entitled ↔ established check_b46706248e9c_29 x :=
  basis_iff check_b46706248e9c_29 x
example : tests check_b46706248e9c_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第四十条（节选）　任何单位和个人有权向特种设备安全监督管理部门和有关部门举报涉及电梯安全的违法行为。
主体权利行使
-/
def check_daae9d32e122_40 : Rule := ⟨.right, none, some "任何单位和个人", "向特种设备安全监督管理部门和有关部门举报涉及电梯安全的违法行为"⟩
theorem rule_daae9d32e122_40 (x : Request) :
    basis check_daae9d32e122_40 x = .entitled ↔ established check_daae9d32e122_40 x :=
  basis_iff check_daae9d32e122_40 x
example : tests check_daae9d32e122_40 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第七条（节选）　投资、捐资、认建、认养的单位或者个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_846c0842bf23_7 : Rule := ⟨.may, none, some "投资、捐资、认建、认养的单位或者个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_846c0842bf23_7 (x : Request) :
    basis check_846c0842bf23_7 x = .allowed ↔ established check_846c0842bf23_7 x :=
  basis_iff check_846c0842bf23_7 x
example : tests check_846c0842bf23_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第八条（节选）　任何单位和个人有权对破坏、损害绿化及其设施的行为进行劝阻和举报。
主体权利行使
-/
def check_846c0842bf23_8 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏、损害绿化及其设施的行为进行劝阻和举报"⟩
theorem rule_846c0842bf23_8 (x : Request) :
    basis check_846c0842bf23_8 x = .entitled ↔ established check_846c0842bf23_8 x :=
  basis_iff check_846c0842bf23_8 x
example : tests check_846c0842bf23_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
