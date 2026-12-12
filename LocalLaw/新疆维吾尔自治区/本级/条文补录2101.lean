import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第十六条（节选）　自治区人民代表大会有权依照当地民族的政治、经济和文化的特点，制定自治条例和单行条例，报全国人民代表大会常务委员会批准后生效。
行使条件与依据
-/
def check_a43a4efdddf9_16 : Rule := ⟨.right, none, some "自治区人民代表大会", .basis "依照当地民族的政治、经济和文化的特点", "制定自治条例和单行条例，报全国人民代表大会常务委员会批准后生效"⟩
theorem rule_a43a4efdddf9_16 (e : Evidence) :
    review check_a43a4efdddf9_16 e = .entitled ↔ established check_a43a4efdddf9_16 e :=
  established_iff check_a43a4efdddf9_16 e
example : tests check_a43a4efdddf9_16 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第二十条（节选）　自治区人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关省、自治区、直辖市人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法。
许可条件与完整事项
-/
def check_a43a4efdddf9_20 : Rule := ⟨.may, some "自治区人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关省、自治区、直辖市人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法"⟩
theorem rule_a43a4efdddf9_20 (e : Evidence) :
    review check_a43a4efdddf9_20 e = .allowed ↔ established check_a43a4efdddf9_20 e :=
  established_iff check_a43a4efdddf9_20 e
example : tests check_a43a4efdddf9_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第二十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_a43a4efdddf9_22 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_a43a4efdddf9_22 (e : Evidence) :
    review check_a43a4efdddf9_22 e = .allowed ↔ established check_a43a4efdddf9_22 e :=
  established_iff check_a43a4efdddf9_22 e
example : tests check_a43a4efdddf9_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第四十条（节选）　根据需要，可以要求有关机关、组织派有关负责人到会说明情况。
许可条件与完整事项
-/
def check_a43a4efdddf9_40 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人到会说明情况"⟩
theorem rule_a43a4efdddf9_40 (e : Evidence) :
    review check_a43a4efdddf9_40 e = .allowed ↔ established check_a43a4efdddf9_40 e :=
  established_iff check_a43a4efdddf9_40 e
example : tests check_a43a4efdddf9_40 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第九条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_f8fbae7d799a_9 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_f8fbae7d799a_9 (e : Evidence) :
    review check_f8fbae7d799a_9 e = .allowed ↔ established check_f8fbae7d799a_9 e :=
  established_iff check_f8fbae7d799a_9 e
example : tests check_f8fbae7d799a_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第六十一条（节选）　自治区人民代表大会举行会议时，各民族代表有权使用本民族语言文字提出议案和建议、批评、意见，使用本民族语言发言。
行使条件与完整事项
-/
def check_f8fbae7d799a_61 : Rule := ⟨.right, some "自治区人民代表大会举行会议时", some "各民族代表", .none, "使用本民族语言文字提出议案和建议、批评、意见，使用本民族语言发言"⟩
theorem rule_f8fbae7d799a_61 (e : Evidence) :
    review check_f8fbae7d799a_61 e = .entitled ↔ established check_f8fbae7d799a_61 e :=
  established_iff check_f8fbae7d799a_61 e
example : tests check_f8fbae7d799a_61 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55
原文节选
第十条（节选）　自治州、自治县人民代表大会或其常务委员会可以根据当地少数民族婚姻家庭的具体情况，依照中华人民共和国婚姻法和本规定的原则，制定某些变通或补充规定，报请自治区人民代表大会常务委员会批准施行。
许可条件与依据
-/
def check_886bbaeca13d_10 : Rule := ⟨.may, none, some "自治州、自治县人民代表大会或其常务委员会", .basis "根据当地少数民族婚姻家庭的具体情况", "依照中华人民共和国婚姻法和本规定的原则，制定某些变通或补充规定，报请自治区人民代表大会常务委员会批准施行"⟩
theorem rule_886bbaeca13d_10 (e : Evidence) :
    review check_886bbaeca13d_10 e = .allowed ↔ established check_886bbaeca13d_10 e :=
  established_iff check_886bbaeca13d_10 e
example : tests check_886bbaeca13d_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第二十二条（节选）　行业协会、商会等社会组织可以设立行业性专业性人民调解组织，调解行业专业领域以及特定类型的纠纷。
许可条件与完整事项
-/
def check_ddd6bba47abd_22 : Rule := ⟨.may, none, some "行业协会、商会等社会组织", .none, "设立行业性专业性人民调解组织，调解行业专业领域以及特定类型的纠纷"⟩
theorem rule_ddd6bba47abd_22 (e : Evidence) :
    review check_ddd6bba47abd_22 e = .allowed ↔ established check_ddd6bba47abd_22 e :=
  established_iff check_ddd6bba47abd_22 e
example : tests check_ddd6bba47abd_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第十四条（节选）　自治区人民政府可以与国家自然科学基金委员会共同出资，设立国家自然科学基金区域创新发展联合基金，吸引和集聚优势科研力量开展基础研究。
许可条件与完整事项
-/
def check_a983a44f3999_14 : Rule := ⟨.may, none, some "自治区人民政府", .none, "与国家自然科学基金委员会共同出资，设立国家自然科学基金区域创新发展联合基金，吸引和集聚优势科研力量开展基础研究"⟩
theorem rule_a983a44f3999_14 (e : Evidence) :
    review check_a983a44f3999_14 e = .allowed ↔ established check_a983a44f3999_14 e :=
  established_iff check_a983a44f3999_14 e
example : tests check_a983a44f3999_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
