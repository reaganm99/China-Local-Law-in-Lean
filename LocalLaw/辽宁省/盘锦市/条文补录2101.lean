import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第十九条（节选）　村（居）民委员会可以通过建立村（居）民议事会、道德评议会、红白理事会、禁毒禁赌会等机制，开展各类文明创建活动。
许可条件与完整事项
-/
def check_94ed7415319b_19 : Rule := ⟨.may, none, some "村（居）民委员会", .none, "通过建立村（居）民议事会、道德评议会、红白理事会、禁毒禁赌会等机制，开展各类文明创建活动"⟩
theorem rule_94ed7415319b_19 (e : Evidence) :
    review check_94ed7415319b_19 e = .allowed ↔ established check_94ed7415319b_19 e :=
  established_iff check_94ed7415319b_19 e
example : tests check_94ed7415319b_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第六条（节选）　县（区）人民政府可以根据需要成立湿地保护协调机构，协调、决定湿地保护工作中的重大问题。
许可条件与完整事项
-/
def check_5cacc39e9402_6 : Rule := ⟨.may, none, some "县（区）人民政府", .none, "根据需要成立湿地保护协调机构，协调、决定湿地保护工作中的重大问题"⟩
theorem rule_5cacc39e9402_6 (e : Evidence) :
    review check_5cacc39e9402_6 e = .allowed ↔ established check_5cacc39e9402_6 e :=
  established_iff check_5cacc39e9402_6 e
example : tests check_5cacc39e9402_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
