import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第三十四条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_6a4070e826e5_34 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_6a4070e826e5_34 (e : Evidence) :
    review check_6a4070e826e5_34 e = .allowed ↔ established check_6a4070e826e5_34 e :=
  established_iff check_6a4070e826e5_34 e
example : tests check_6a4070e826e5_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第四十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市）区人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_6a4070e826e5_49 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市）区人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_6a4070e826e5_49 (e : Evidence) :
    review check_6a4070e826e5_49 e = .allowed ↔ established check_6a4070e826e5_49 e :=
  established_iff check_6a4070e826e5_49 e
example : tests check_6a4070e826e5_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第二十条（节选）　主任会议根据工作需要，可以委托常务委员会的工作机构、办事机构起草议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_10f051256158_20 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会的工作机构、办事机构起草议案草案，并向常务委员会会议作说明"⟩
theorem rule_10f051256158_20 (e : Evidence) :
    review check_10f051256158_20 e = .allowed ↔ established check_10f051256158_20 e :=
  established_iff check_10f051256158_20 e
example : tests check_10f051256158_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第二十五条（节选）　常务委员会联组会议可以听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论。
许可条件与完整事项
-/
def check_10f051256158_25 : Rule := ⟨.may, none, some "常务委员会联组会议", .none, "听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论"⟩
theorem rule_10f051256158_25 (e : Evidence) :
    review check_10f051256158_25 e = .allowed ↔ established check_10f051256158_25 e :=
  established_iff check_10f051256158_25 e
example : tests check_10f051256158_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第三十一条（节选）　常务委员会全体会议听取报告后，可以由分组会议、联组会议和全体会议进行审议。
许可条件与完整事项
-/
def check_10f051256158_31 : Rule := ⟨.may, some "常务委员会全体会议听取报告后", none, .none, "由分组会议、联组会议和全体会议进行审议"⟩
theorem rule_10f051256158_31 (e : Evidence) :
    review check_10f051256158_31 e = .allowed ↔ established check_10f051256158_31 e :=
  established_iff check_10f051256158_31 e
example : tests check_10f051256158_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第十八条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_4644d65bf309_18 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_4644d65bf309_18 (e : Evidence) :
    review check_4644d65bf309_18 e = .allowed ↔ established check_4644d65bf309_18 e :=
  established_iff check_4644d65bf309_18 e
example : tests check_4644d65bf309_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第二十六条（节选）　精神文明建设工作机构可以招募文明行为义务监督员，协助做好文明行为宣传、教育和不文明行为制止等工作。
许可条件与完整事项
-/
def check_dddb7f1c173c_26 : Rule := ⟨.may, none, some "精神文明建设工作机构", .none, "招募文明行为义务监督员，协助做好文明行为宣传、教育和不文明行为制止等工作"⟩
theorem rule_dddb7f1c173c_26 (e : Evidence) :
    review check_dddb7f1c173c_26 e = .allowed ↔ established check_dddb7f1c173c_26 e :=
  established_iff check_dddb7f1c173c_26 e
example : tests check_dddb7f1c173c_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第十条（节选）　对于上游来水对镜泊湖水生态环境的影响情况，牡丹江市人民政府生态环境主管部门可以向省人民政府生态环境主管部门报告。
许可条件与完整事项
-/
def check_7621443fc67e_10 : Rule := ⟨.may, some "对于上游来水对镜泊湖水生态环境的影响情况", some "牡丹江市人民政府生态环境主管部门", .none, "向省人民政府生态环境主管部门报告"⟩
theorem rule_7621443fc67e_10 (e : Evidence) :
    review check_7621443fc67e_10 e = .allowed ↔ established check_7621443fc67e_10 e :=
  established_iff check_7621443fc67e_10 e
example : tests check_7621443fc67e_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
