import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第十六条（节选）　任何单位和个人有权对生产、销售和使用禁限塑料制品和一次性不可降解塑料制品的行为进行举报。
主体权利行使
-/
def check_e23b1d2ad508_16 : Rule := ⟨.right, none, some "任何单位和个人", "对生产、销售和使用禁限塑料制品和一次性不可降解塑料制品的行为进行举报"⟩
theorem rule_e23b1d2ad508_16 (x : Request) :
    basis check_e23b1d2ad508_16 x = .entitled ↔ established check_e23b1d2ad508_16 x :=
  basis_iff check_e23b1d2ad508_16 x
example : tests check_e23b1d2ad508_16 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第二十六条（节选）　携犬人不听从管理的，管理者可以向区城市管理综合执法部门报告。
条件许可行为
-/
def check_5e5821c84c33_26 : Rule := ⟨.may, some "携犬人不听从管理的", some "管理者", "向区城市管理综合执法部门报告"⟩
theorem rule_5e5821c84c33_26 (x : Request) :
    basis check_5e5821c84c33_26 x = .allowed ↔ established check_5e5821c84c33_26 x :=
  basis_iff check_5e5821c84c33_26 x
example : tests check_5e5821c84c33_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第五条（节选）　任何单位和个人有权对违法开采、污染、破坏和浪费地下水的行为进行举报。
主体权利行使
-/
def check_219fd1f3191a_5 : Rule := ⟨.right, none, some "任何单位和个人", "对违法开采、污染、破坏和浪费地下水的行为进行举报"⟩
theorem rule_219fd1f3191a_5 (x : Request) :
    basis check_219fd1f3191a_5 x = .entitled ↔ established check_219fd1f3191a_5 x :=
  basis_iff check_219fd1f3191a_5 x
example : tests check_219fd1f3191a_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第七条（节选）　任何单位和个人有权依法获取海勃湾生态涵养区相关信息；
主体权利行使
-/
def check_c28a15f0abe8_7 : Rule := ⟨.right, none, some "任何单位和个人", "依法获取海勃湾生态涵养区相关信息"⟩
theorem rule_c28a15f0abe8_7 (x : Request) :
    basis check_c28a15f0abe8_7 x = .entitled ↔ established check_c28a15f0abe8_7 x :=
  basis_iff check_c28a15f0abe8_7 x
example : tests check_c28a15f0abe8_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
