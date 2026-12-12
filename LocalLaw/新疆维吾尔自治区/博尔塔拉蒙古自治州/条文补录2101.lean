import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第八条（节选）　自治州人民代表大会有权根据本地民族的政治、经济、文化的特点，制定自治条例和单行条例。
行使条件与依据
-/
def check_1d541eeecafa_8 : Rule := ⟨.right, none, some "自治州人民代表大会", .basis "根据本地民族的政治、经济、文化的特点", "制定自治条例和单行条例"⟩
theorem rule_1d541eeecafa_8 (e : Evidence) :
    review check_1d541eeecafa_8 e = .entitled ↔ established check_1d541eeecafa_8 e :=
  established_iff check_1d541eeecafa_8 e
example : tests check_1d541eeecafa_8 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第十条（节选）　自治州人民代表大会及其常务委员会可以根据区域协调发展的需要，与有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法。
许可条件与依据
-/
def check_1d541eeecafa_10 : Rule := ⟨.may, none, some "自治州人民代表大会及其常务委员会", .basis "根据区域协调发展的需要", "与有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法"⟩
theorem rule_1d541eeecafa_10 (e : Evidence) :
    review check_1d541eeecafa_10 e = .allowed ↔ established check_1d541eeecafa_10 e :=
  established_iff check_1d541eeecafa_10 e
example : tests check_1d541eeecafa_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
