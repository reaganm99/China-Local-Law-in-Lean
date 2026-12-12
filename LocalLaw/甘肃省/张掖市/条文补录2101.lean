import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第二十一条（节选）　市人民政府可以划定并公布高污染燃料禁燃区，并根据大气环境质量改善要求，逐步扩大禁燃区范围。
许可条件与完整事项
-/
def check_6f8457095d3f_21 : Rule := ⟨.may, none, some "市人民政府", .none, "划定并公布高污染燃料禁燃区，并根据大气环境质量改善要求，逐步扩大禁燃区范围"⟩
theorem rule_6f8457095d3f_21 (e : Evidence) :
    review check_6f8457095d3f_21 e = .allowed ↔ established check_6f8457095d3f_21 e :=
  established_iff check_6f8457095d3f_21 e
example : tests check_6f8457095d3f_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第二十一条（节选）　市人民代表大会有关专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_0c81645cd16c_21 : Rule := ⟨.may, some "市人民代表大会有关专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_0c81645cd16c_21 (e : Evidence) :
    review check_0c81645cd16c_21 e = .allowed ↔ established check_0c81645cd16c_21 e :=
  established_iff check_0c81645cd16c_21 e
example : tests check_0c81645cd16c_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第三十五条（节选）　市人民代表大会法制委员会审议法规案时，可以邀请市人民代表大会有关专门委员会、常务委员会有关工作机构、市人民政府司法行政部门、法规草案起草单位的负责人列席会议，发表意见。
许可条件与完整事项
-/
def check_0c81645cd16c_35 : Rule := ⟨.may, some "市人民代表大会法制委员会审议法规案时", none, .none, "邀请市人民代表大会有关专门委员会、常务委员会有关工作机构、市人民政府司法行政部门、法规草案起草单位的负责人列席会议，发表意见"⟩
theorem rule_0c81645cd16c_35 (e : Evidence) :
    review check_0c81645cd16c_35 e = .allowed ↔ established check_0c81645cd16c_35 e :=
  established_iff check_0c81645cd16c_35 e
example : tests check_0c81645cd16c_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
