import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第七条（节选）　捐资、认养的公民、法人和其他组织可以享有城市绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_a46551985046_7 : Rule := ⟨.may, none, some "捐资、认养的公民、法人和其他组织", "享有城市绿地、树木一定期限的冠名权"⟩
theorem rule_a46551985046_7 (x : Request) :
    basis check_a46551985046_7 x = .allowed ↔ established check_a46551985046_7 x :=
  basis_iff check_a46551985046_7 x
example : tests check_a46551985046_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
