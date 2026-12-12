import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第五十一条（节选）　制定或者修改的地方性法规、自治条例和单行条例实施满两年的，有关的专门委员会、常务委员会工作机构可以自行或者委托第三方进行立法后评估。
条件许可行为
-/
def check_1d541eeecafa_51 : Rule := ⟨.may, some "制定或者修改的地方性法规、自治条例和单行条例实施满两年的", some "有关的专门委员会、常务委员会工作机构", "自行或者委托第三方进行立法后评估"⟩
theorem rule_1d541eeecafa_51 (x : Request) :
    basis check_1d541eeecafa_51 x = .allowed ↔ established check_1d541eeecafa_51 x :=
  basis_iff check_1d541eeecafa_51 x
example : tests check_1d541eeecafa_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
