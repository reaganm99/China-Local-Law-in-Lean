import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第九条（节选）　任何单位和个人有权对破坏乡村清洁的行为进行制止、举报和投诉。
主体权利行使
-/
def check_c0b764f00d2f_9 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏乡村清洁的行为进行制止、举报和投诉"⟩
theorem rule_c0b764f00d2f_9 (x : Request) :
    basis check_c0b764f00d2f_9 x = .entitled ↔ established check_c0b764f00d2f_9 x :=
  basis_iff check_c0b764f00d2f_9 x
example : tests check_c0b764f00d2f_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第十二条（节选）　县（市、区）人民政府、乡（镇）人民政府、街道办事处、村（居）民委员会可以委托市场主体负责乡村生活垃圾的清扫、收集、转运和处理工作。
主体许可行为
-/
def check_c0b764f00d2f_12 : Rule := ⟨.may, none, some "县（市、区）人民政府、乡（镇）人民政府、街道办事处、村（居）民委员会", "委托市场主体负责乡村生活垃圾的清扫、收集、转运和处理工作"⟩
theorem rule_c0b764f00d2f_12 (x : Request) :
    basis check_c0b764f00d2f_12 x = .allowed ↔ established check_c0b764f00d2f_12 x :=
  basis_iff check_c0b764f00d2f_12 x
example : tests check_c0b764f00d2f_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
