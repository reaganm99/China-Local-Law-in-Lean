import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_f9df89fcc933_8 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_f9df89fcc933_8 (e : Evidence) :
    review check_f9df89fcc933_8 e = .allowed ↔ established check_f9df89fcc933_8 e :=
  established_iff check_f9df89fcc933_8 e
example : tests check_f9df89fcc933_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第二十五条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_f9df89fcc933_25 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_f9df89fcc933_25 (e : Evidence) :
    review check_f9df89fcc933_25 e = .allowed ↔ established check_f9df89fcc933_25 e :=
  established_iff check_f9df89fcc933_25 e
example : tests check_f9df89fcc933_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第四十五条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和常务委员会工作机构的负责人员列席会议，发表意见。
许可条件与完整事项
-/
def check_f9df89fcc933_45 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和常务委员会工作机构的负责人员列席会议，发表意见"⟩
theorem rule_f9df89fcc933_45 (e : Evidence) :
    review check_f9df89fcc933_45 e = .allowed ↔ established check_f9df89fcc933_45 e :=
  established_iff check_f9df89fcc933_45 e
example : tests check_f9df89fcc933_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第四十六条（节选）　法制委员会审议地方性法规案时，可以邀请有关的专门委员会的成员和常务委员会工作机构的负责人员列席会议，发表意见。
许可条件与完整事项
-/
def check_f9df89fcc933_46 : Rule := ⟨.may, some "法制委员会审议地方性法规案时", none, .none, "邀请有关的专门委员会的成员和常务委员会工作机构的负责人员列席会议，发表意见"⟩
theorem rule_f9df89fcc933_46 (e : Evidence) :
    review check_f9df89fcc933_46 e = .allowed ↔ established check_f9df89fcc933_46 e :=
  established_iff check_f9df89fcc933_46 e
example : tests check_f9df89fcc933_46 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第七条（节选）　市人民代表大会常务委员会主任会议、市人民代表大会专门委员会、市人民代表大会常务委员会组成人员五人以上联名并经市人民代表大会常务委员会主任会议决定，可以要求市人民政府、市中级人民法院、市人民检察院向市人民代表大会常务委员会报告有关重大事项。
许可条件与完整事项
-/
def check_b0c5f2f61d67_7 : Rule := ⟨.may, some "市人民代表大会常务委员会主任会议、市人民代表大会专门委员会、市人民代表大会常务委员会组成人员五人以上联名并经市人民代表大会常务委员会主任会议决定", none, .none, "要求市人民政府、市中级人民法院、市人民检察院向市人民代表大会常务委员会报告有关重大事项"⟩
theorem rule_b0c5f2f61d67_7 (e : Evidence) :
    review check_b0c5f2f61d67_7 e = .allowed ↔ established check_b0c5f2f61d67_7 e :=
  established_iff check_b0c5f2f61d67_7 e
example : tests check_b0c5f2f61d67_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第八条（节选）　政府可以向具有本市常住户口的最低收入的住房困难家庭提供租金相对低廉的普通住房，即廉租住房。
许可条件与完整事项
-/
def check_0b7d940cc60a_8 : Rule := ⟨.may, none, some "政府", .none, "向具有本市常住户口的最低收入的住房困难家庭提供租金相对低廉的普通住房，即廉租住房"⟩
theorem rule_0b7d940cc60a_8 (e : Evidence) :
    review check_0b7d940cc60a_8 e = .allowed ↔ established check_0b7d940cc60a_8 e :=
  established_iff check_0b7d940cc60a_8 e
example : tests check_0b7d940cc60a_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第十四条（节选）　生态环境主管部门可以聘请社会人士为扬尘污染防治监督员，加强对扬尘污染防治工作的社会监督。
许可条件与完整事项
-/
def check_d40a66d9fc36_14 : Rule := ⟨.may, none, some "生态环境主管部门", .none, "聘请社会人士为扬尘污染防治监督员，加强对扬尘污染防治工作的社会监督"⟩
theorem rule_d40a66d9fc36_14 (e : Evidence) :
    review check_d40a66d9fc36_14 e = .allowed ↔ established check_d40a66d9fc36_14 e :=
  established_iff check_d40a66d9fc36_14 e
example : tests check_d40a66d9fc36_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第十四条（节选）　技术合同当事人可以持技术合同认定登记证明，按照国家相关规定申请享受优惠政策。
许可条件与完整事项
-/
def check_2b88db53c693_14 : Rule := ⟨.may, none, some "技术合同当事人", .none, "持技术合同认定登记证明，按照国家相关规定申请享受优惠政策"⟩
theorem rule_2b88db53c693_14 (e : Evidence) :
    review check_2b88db53c693_14 e = .allowed ↔ established check_2b88db53c693_14 e :=
  established_iff check_2b88db53c693_14 e
example : tests check_2b88db53c693_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
