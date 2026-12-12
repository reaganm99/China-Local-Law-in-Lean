import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_ddab9aed31ca_6 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_ddab9aed31ca_6 (e : Evidence) :
    review check_ddab9aed31ca_6 e = .allowed ↔ established check_ddab9aed31ca_6 e :=
  established_iff check_ddab9aed31ca_6 e
example : tests check_ddab9aed31ca_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第十一条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_ddab9aed31ca_11 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_ddab9aed31ca_11 (e : Evidence) :
    review check_ddab9aed31ca_11 e = .allowed ↔ established check_ddab9aed31ca_11 e :=
  established_iff check_ddab9aed31ca_11 e
example : tests check_ddab9aed31ca_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第二十七条（节选）　有关的专门委员会审议和工作委员会审查法规案时，可以邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见。
许可条件与完整事项
-/
def check_ddab9aed31ca_27 : Rule := ⟨.may, some "有关的专门委员会审议和工作委员会审查法规案时", none, .none, "邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见"⟩
theorem rule_ddab9aed31ca_27 (e : Evidence) :
    review check_ddab9aed31ca_27 e = .allowed ↔ established check_ddab9aed31ca_27 e :=
  established_iff check_ddab9aed31ca_27 e
example : tests check_ddab9aed31ca_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第五十八条（节选）　市地方性法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_ddab9aed31ca_58 : Rule := ⟨.may, some "市地方性法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_ddab9aed31ca_58 (e : Evidence) :
    review check_ddab9aed31ca_58 e = .allowed ↔ established check_ddab9aed31ca_58 e :=
  established_iff check_ddab9aed31ca_58 e
example : tests check_ddab9aed31ca_58 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
