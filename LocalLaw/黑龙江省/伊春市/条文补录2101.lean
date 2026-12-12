import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制。
许可条件与完整事项
-/
def check_b49fe23c210b_13 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制"⟩
theorem rule_b49fe23c210b_13 (e : Evidence) :
    review check_b49fe23c210b_13 e = .allowed ↔ established check_b49fe23c210b_13 e :=
  established_iff check_b49fe23c210b_13 e
example : tests check_b49fe23c210b_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第五十六条（节选）　违法建设当事人不签字的，可以由违法建设所在地社区、村委会确认。
许可条件与完整事项
-/
def check_e661935c6fa3_56 : Rule := ⟨.may, some "违法建设当事人不签字的", none, .none, "由违法建设所在地社区、村委会确认"⟩
theorem rule_e661935c6fa3_56 (e : Evidence) :
    review check_e661935c6fa3_56 e = .allowed ↔ established check_e661935c6fa3_56 e :=
  established_iff check_e661935c6fa3_56 e
example : tests check_e661935c6fa3_56 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
