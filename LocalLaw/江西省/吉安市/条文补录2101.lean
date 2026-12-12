import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第十二条（节选）　市、县（市、区）人民政府可以按照国家城市容貌标准，根据本地城市发展需要和城市规划要求，制定本地的城市容貌标准。
许可条件与依据
-/
def check_8c7b31f3f7b5_12 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .basis "按照国家城市容貌标准", "根据本地城市发展需要和城市规划要求，制定本地的城市容貌标准"⟩
theorem rule_8c7b31f3f7b5_12 (e : Evidence) :
    review check_8c7b31f3f7b5_12 e = .allowed ↔ established check_8c7b31f3f7b5_12 e :=
  established_iff check_8c7b31f3f7b5_12 e
example : tests check_8c7b31f3f7b5_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第二十一条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_66c67b599b06_21 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_66c67b599b06_21 (e : Evidence) :
    review check_66c67b599b06_21 e = .allowed ↔ established check_66c67b599b06_21 e :=
  established_iff check_66c67b599b06_21 e
example : tests check_66c67b599b06_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
