import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第十条（节选）　自治州人民代表大会有权依照自治州政治、经济和文化特点，制定自治条例和单行条例，报自治区人民代表大会常务委员会批准后生效。
行使条件与依据
-/
def check_995ca5643240_10 : Rule := ⟨.right, none, some "自治州人民代表大会", .basis "依照自治州政治、经济和文化特点", "制定自治条例和单行条例，报自治区人民代表大会常务委员会批准后生效"⟩
theorem rule_995ca5643240_10 (e : Evidence) :
    review check_995ca5643240_10 e = .entitled ↔ established check_995ca5643240_10 e :=
  established_iff check_995ca5643240_10 e
example : tests check_995ca5643240_10 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第十四条（节选）　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法。
许可条件与完整事项
-/
def check_995ca5643240_14 : Rule := ⟨.may, some "自治州人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法"⟩
theorem rule_995ca5643240_14 (e : Evidence) :
    review check_995ca5643240_14 e = .allowed ↔ established check_995ca5643240_14 e :=
  established_iff check_995ca5643240_14 e
example : tests check_995ca5643240_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第十九条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_995ca5643240_19 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_995ca5643240_19 (e : Evidence) :
    review check_995ca5643240_19 e = .allowed ↔ established check_995ca5643240_19 e :=
  established_iff check_995ca5643240_19 e
example : tests check_995ca5643240_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第三十九条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_995ca5643240_39 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_995ca5643240_39 (e : Evidence) :
    review check_995ca5643240_39 e = .allowed ↔ established check_995ca5643240_39 e :=
  established_iff check_995ca5643240_39 e
example : tests check_995ca5643240_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第四条（节选）　遇有特殊情况，自治州人民代表大会常务委员会可以决定适当提前或推迟召开会议。
许可条件与完整事项
-/
def check_ff1f610a09ca_4 : Rule := ⟨.may, some "遇有特殊情况", some "自治州人民代表大会常务委员会", .none, "决定适当提前或推迟召开会议"⟩
theorem rule_ff1f610a09ca_4 (e : Evidence) :
    review check_ff1f610a09ca_4 e = .allowed ↔ established check_ff1f610a09ca_4 e :=
  established_iff check_ff1f610a09ca_4 e
example : tests check_ff1f610a09ca_4 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第九条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_ff1f610a09ca_9 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_ff1f610a09ca_9 (e : Evidence) :
    review check_ff1f610a09ca_9 e = .allowed ↔ established check_ff1f610a09ca_9 e :=
  established_iff check_ff1f610a09ca_9 e
example : tests check_ff1f610a09ca_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第六十一条（节选）　自治州人民代表大会举行会议时，各民族代表有权使用本民族语言文字提出议案和建议、批评、意见，使用本民族语言发言。
行使条件与完整事项
-/
def check_ff1f610a09ca_61 : Rule := ⟨.right, some "自治州人民代表大会举行会议时", some "各民族代表", .none, "使用本民族语言文字提出议案和建议、批评、意见，使用本民族语言发言"⟩
theorem rule_ff1f610a09ca_61 (e : Evidence) :
    review check_ff1f610a09ca_61 e = .entitled ↔ established check_ff1f610a09ca_61 e :=
  established_iff check_ff1f610a09ca_61 e
example : tests check_ff1f610a09ca_61 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
