import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关部门可以向社会力量购买公共文化服务，吸纳社会力量参与公共文化设施运行、管理与服务。
许可条件与完整事项
-/
def check_261dd8764af0_23 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其有关部门", .none, "向社会力量购买公共文化服务，吸纳社会力量参与公共文化设施运行、管理与服务"⟩
theorem rule_261dd8764af0_23 (e : Evidence) :
    review check_261dd8764af0_23 e = .allowed ↔ established check_261dd8764af0_23 e :=
  established_iff check_261dd8764af0_23 e
example : tests check_261dd8764af0_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第二十八条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_75f964af02f9_28 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_75f964af02f9_28 (e : Evidence) :
    review check_75f964af02f9_28 e = .allowed ↔ established check_75f964af02f9_28 e :=
  established_iff check_75f964af02f9_28 e
example : tests check_75f964af02f9_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前，可以将该地方性法规草案修改稿送省人民代表大会常务委员会法制工作委员会征求意见。
许可条件与完整事项
-/
def check_75f964af02f9_44 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前", none, .none, "将该地方性法规草案修改稿送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_75f964af02f9_44 (e : Evidence) :
    review check_75f964af02f9_44 e = .allowed ↔ established check_75f964af02f9_44 e :=
  established_iff check_75f964af02f9_44 e
example : tests check_75f964af02f9_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
