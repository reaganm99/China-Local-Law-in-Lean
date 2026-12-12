import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第四条（节选）　自治州人民代表大会有权依照当地民族的政治、经济和文化的特点，制定自治条例和单行条例，报自治区人民代表大会常务委员会批准后生效。
行使条件与依据
-/
def check_de809fdb6188_4 : Rule := ⟨.right, none, some "自治州人民代表大会", .basis "依照当地民族的政治、经济和文化的特点", "制定自治条例和单行条例，报自治区人民代表大会常务委员会批准后生效"⟩
theorem rule_de809fdb6188_4 (e : Evidence) :
    review check_de809fdb6188_4 e = .entitled ↔ established check_de809fdb6188_4 e :=
  established_iff check_de809fdb6188_4 e
example : tests check_de809fdb6188_4 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第六条（节选）　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规。
许可条件与完整事项
-/
def check_de809fdb6188_6 : Rule := ⟨.may, some "自治州人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规"⟩
theorem rule_de809fdb6188_6 (e : Evidence) :
    review check_de809fdb6188_6 e = .allowed ↔ established check_de809fdb6188_6 e :=
  established_iff check_de809fdb6188_6 e
example : tests check_de809fdb6188_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第十四条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_de809fdb6188_14 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_de809fdb6188_14 (e : Evidence) :
    review check_de809fdb6188_14 e = .allowed ↔ established check_de809fdb6188_14 e :=
  established_iff check_de809fdb6188_14 e
example : tests check_de809fdb6188_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第三十二条（节选）　根据需要，可以要求有关机关、组织派有关负责人到会说明情况。
许可条件与完整事项
-/
def check_de809fdb6188_32 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人到会说明情况"⟩
theorem rule_de809fdb6188_32 (e : Evidence) :
    review check_de809fdb6188_32 e = .allowed ↔ established check_de809fdb6188_32 e :=
  established_iff check_de809fdb6188_32 e
example : tests check_de809fdb6188_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第十条（节选）　根据需要，塔城地区代表团和阿勒泰地区代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_e565cc57b887_10 : Rule := ⟨.may, some "根据需要", some "塔城地区代表团和阿勒泰地区代表团", .none, "分设若干代表小组"⟩
theorem rule_e565cc57b887_10 (e : Evidence) :
    review check_e565cc57b887_10 e = .allowed ↔ established check_e565cc57b887_10 e :=
  established_iff check_e565cc57b887_10 e
example : tests check_e565cc57b887_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第二十条（节选）　根据需要，可以举行新闻发布会、记者会，设新闻发言人。
许可条件与完整事项
-/
def check_e565cc57b887_20 : Rule := ⟨.may, some "根据需要", none, .none, "举行新闻发布会、记者会，设新闻发言人"⟩
theorem rule_e565cc57b887_20 (e : Evidence) :
    review check_e565cc57b887_20 e = .allowed ↔ established check_e565cc57b887_20 e :=
  established_iff check_e565cc57b887_20 e
example : tests check_e565cc57b887_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第四十九条（节选）　自治州人民代表大会常务委员会、各专门委员会可以制定相关制度和规则，加强对组成人员的监督管理。
许可条件与完整事项
-/
def check_e565cc57b887_49 : Rule := ⟨.may, none, some "自治州人民代表大会常务委员会、各专门委员会", .none, "制定相关制度和规则，加强对组成人员的监督管理"⟩
theorem rule_e565cc57b887_49 (e : Evidence) :
    review check_e565cc57b887_49 e = .allowed ↔ established check_e565cc57b887_49 e :=
  established_iff check_e565cc57b887_49 e
example : tests check_e565cc57b887_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
