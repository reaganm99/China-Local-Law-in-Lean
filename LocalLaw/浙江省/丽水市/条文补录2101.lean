import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第二十七条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_e412f7978218_27 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_e412f7978218_27 (e : Evidence) :
    review check_e412f7978218_27 e = .allowed ↔ established check_e412f7978218_27 e :=
  established_iff check_e412f7978218_27 e
example : tests check_e412f7978218_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前，可以将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见。
许可条件与完整事项
-/
def check_e412f7978218_43 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前", none, .none, "将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_e412f7978218_43 (e : Evidence) :
    review check_e412f7978218_43 e = .allowed ↔ established check_e412f7978218_43 e :=
  established_iff check_e412f7978218_43 e
example : tests check_e412f7978218_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第七条（节选）　市容环境卫生行政主管部门可以通过购买服务等方式推进市容和环境卫生服务市场化和社会化，引导社会资本参与环境卫生设施的建设和经营。
许可条件与完整事项
-/
def check_a584eab4605a_7 : Rule := ⟨.may, none, some "市容环境卫生行政主管部门", .none, "通过购买服务等方式推进市容和环境卫生服务市场化和社会化，引导社会资本参与环境卫生设施的建设和经营"⟩
theorem rule_a584eab4605a_7 (e : Evidence) :
    review check_a584eab4605a_7 e = .allowed ↔ established check_a584eab4605a_7 e :=
  established_iff check_a584eab4605a_7 e
example : tests check_a584eab4605a_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第六条（节选）　市、县（市、区）人民政府可以明确相应机构承担城镇集中式饮用水水源保护管理工作，开展日常巡查、监测、水域垃圾清理等具体工作。
许可条件与完整事项
-/
def check_e73df4ca2105_6 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "明确相应机构承担城镇集中式饮用水水源保护管理工作，开展日常巡查、监测、水域垃圾清理等具体工作"⟩
theorem rule_e73df4ca2105_6 (e : Evidence) :
    review check_e73df4ca2105_6 e = .allowed ↔ established check_e73df4ca2105_6 e :=
  established_iff check_e73df4ca2105_6 e
example : tests check_e73df4ca2105_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
