import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第九条（节选）　自治州人民代表大会有权依照自治州民族的政治、经济和文化特点，制定自治条例和单行条例。
行使条件与依据
-/
def check_f8464127ec6a_9 : Rule := ⟨.right, none, some "自治州人民代表大会", .basis "依照自治州民族的政治、经济和文化特点", "制定自治条例和单行条例"⟩
theorem rule_f8464127ec6a_9 (e : Evidence) :
    review check_f8464127ec6a_9 e = .entitled ↔ established check_f8464127ec6a_9 e :=
  established_iff check_f8464127ec6a_9 e
example : tests check_f8464127ec6a_9 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第十四条（节选）　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法。
许可条件与完整事项
-/
def check_f8464127ec6a_14 : Rule := ⟨.may, some "自治州人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法"⟩
theorem rule_f8464127ec6a_14 (e : Evidence) :
    review check_f8464127ec6a_14 e = .allowed ↔ established check_f8464127ec6a_14 e :=
  established_iff check_f8464127ec6a_14 e
example : tests check_f8464127ec6a_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第十五条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_f8464127ec6a_15 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_f8464127ec6a_15 (e : Evidence) :
    review check_f8464127ec6a_15 e = .allowed ↔ established check_f8464127ec6a_15 e :=
  established_iff check_f8464127ec6a_15 e
example : tests check_f8464127ec6a_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第三十三条（节选）　根据需要，可以要求有关机关、组织派有关负责人到会说明情况。
许可条件与完整事项
-/
def check_f8464127ec6a_33 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人到会说明情况"⟩
theorem rule_f8464127ec6a_33 (e : Evidence) :
    review check_f8464127ec6a_33 e = .allowed ↔ established check_f8464127ec6a_33 e :=
  established_iff check_f8464127ec6a_33 e
example : tests check_f8464127ec6a_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第四十七条（节选）　自治州人民政府、自治州监察委员会、自治州中级人民法院、自治州人民检察院和自治州人民代表大会专门委员会以及县级人民代表大会常务委员会可以向常务委员会提出地方性法规、自治条例和单行条例解释要求。
许可条件与完整事项
-/
def check_f8464127ec6a_47 : Rule := ⟨.may, none, some "自治州人民政府、自治州监察委员会、自治州中级人民法院、自治州人民检察院和自治州人民代表大会专门委员会以及县级人民代表大会常务委员会", .none, "向常务委员会提出地方性法规、自治条例和单行条例解释要求"⟩
theorem rule_f8464127ec6a_47 (e : Evidence) :
    review check_f8464127ec6a_47 e = .allowed ↔ established check_f8464127ec6a_47 e :=
  established_iff check_f8464127ec6a_47 e
example : tests check_f8464127ec6a_47 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第六十二条（节选）　自治州人民代表大会举行会议时，各民族代表有权使用本民族语言文字提出议案建议、批评和意见，使用本民族语言发言。
行使条件与完整事项
-/
def check_073362df1073_62 : Rule := ⟨.right, some "自治州人民代表大会举行会议时", some "各民族代表", .none, "使用本民族语言文字提出议案建议、批评和意见，使用本民族语言发言"⟩
theorem rule_073362df1073_62 (e : Evidence) :
    review check_073362df1073_62 e = .entitled ↔ established check_073362df1073_62 e :=
  established_iff check_073362df1073_62 e
example : tests check_073362df1073_62 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
