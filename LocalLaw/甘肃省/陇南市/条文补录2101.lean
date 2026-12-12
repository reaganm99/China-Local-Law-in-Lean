import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第十五条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_344d81a25f43_15 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_344d81a25f43_15 (e : Evidence) :
    review check_344d81a25f43_15 e = .allowed ↔ established check_344d81a25f43_15 e :=
  established_iff check_344d81a25f43_15 e
example : tests check_344d81a25f43_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第二条（节选）　武都区人民政府可以根据武都城区开发边界变化，依照法定程序调整南北两山绿化范围，报市人民政府批准后向社会公布。
许可条件与依据
-/
def check_2147d27e730c_2 : Rule := ⟨.may, none, some "武都区人民政府", .basis "根据武都城区开发边界变化", "依照法定程序调整南北两山绿化范围，报市人民政府批准后向社会公布"⟩
theorem rule_2147d27e730c_2 (e : Evidence) :
    review check_2147d27e730c_2 e = .allowed ↔ established check_2147d27e730c_2 e :=
  established_iff check_2147d27e730c_2 e
example : tests check_2147d27e730c_2 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
