import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第四十六条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_5d22049e413e_46 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_5d22049e413e_46 (e : Evidence) :
    review check_5d22049e413e_46 e = .allowed ↔ established check_5d22049e413e_46 e :=
  established_iff check_5d22049e413e_46 e
example : tests check_5d22049e413e_46 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第七十九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规。
许可条件与完整事项
-/
def check_5d22049e413e_79 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规"⟩
theorem rule_5d22049e413e_79 (e : Evidence) :
    review check_5d22049e413e_79 e = .allowed ↔ established check_5d22049e413e_79 e :=
  established_iff check_5d22049e413e_79 e
example : tests check_5d22049e413e_79 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第八十五条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_5d22049e413e_85 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_5d22049e413e_85 (e : Evidence) :
    review check_5d22049e413e_85 e = .allowed ↔ established check_5d22049e413e_85 e :=
  established_iff check_5d22049e413e_85 e
example : tests check_5d22049e413e_85 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第二十八条（节选）　市精神文明建设工作机构可以根据文明行为促进工作需要，确定重点治理的其他不文明行为，并向社会公布。
许可条件与依据
-/
def check_23b6aaa64ac6_28 : Rule := ⟨.may, none, some "市精神文明建设工作机构", .basis "根据文明行为促进工作需要", "确定重点治理的其他不文明行为，并向社会公布"⟩
theorem rule_23b6aaa64ac6_28 (e : Evidence) :
    review check_23b6aaa64ac6_28 e = .allowed ↔ established check_23b6aaa64ac6_28 e :=
  established_iff check_23b6aaa64ac6_28 e
example : tests check_23b6aaa64ac6_28 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
