import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第四十四条（节选）　有关专门委员会审议地方性法规案时，可以召开全体会议，邀请其他专门委员会的组成人员和提案人出席会议，发表意见。
许可条件与完整事项
-/
def check_b2cfa1cf6481_44 : Rule := ⟨.may, some "有关专门委员会审议地方性法规案时", none, .none, "召开全体会议，邀请其他专门委员会的组成人员和提案人出席会议，发表意见"⟩
theorem rule_b2cfa1cf6481_44 (e : Evidence) :
    review check_b2cfa1cf6481_44 e = .allowed ↔ established check_b2cfa1cf6481_44 e :=
  established_iff check_b2cfa1cf6481_44 e
example : tests check_b2cfa1cf6481_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第二十七条（节选）　市人民政府及其有关部门可以根据农村人居环境卫生管理的需要，对条例涉及的专门事项作出配套的具体规定。
许可条件与依据
-/
def check_82cd2ca53bbc_27 : Rule := ⟨.may, none, some "市人民政府及其有关部门", .basis "根据农村人居环境卫生管理的需要", "对条例涉及的专门事项作出配套的具体规定"⟩
theorem rule_82cd2ca53bbc_27 (e : Evidence) :
    review check_82cd2ca53bbc_27 e = .allowed ↔ established check_82cd2ca53bbc_27 e :=
  established_iff check_82cd2ca53bbc_27 e
example : tests check_82cd2ca53bbc_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
