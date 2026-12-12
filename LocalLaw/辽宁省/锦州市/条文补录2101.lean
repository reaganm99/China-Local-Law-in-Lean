import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第二十条（节选）　有关的专门委员会、常务委员会工作机构可以提前参与列入年度立法计划的立法项目的调研、起草、论证等，与起草人及时沟通、交换意见。
许可条件与完整事项
-/
def check_66e50e816a9c_20 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会工作机构", .none, "提前参与列入年度立法计划的立法项目的调研、起草、论证等，与起草人及时沟通、交换意见"⟩
theorem rule_66e50e816a9c_20 (e : Evidence) :
    review check_66e50e816a9c_20 e = .allowed ↔ established check_66e50e816a9c_20 e :=
  established_iff check_66e50e816a9c_20 e
example : tests check_66e50e816a9c_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第四十四条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见。
许可条件与完整事项
-/
def check_66e50e816a9c_44 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见"⟩
theorem rule_66e50e816a9c_44 (e : Evidence) :
    review check_66e50e816a9c_44 e = .allowed ↔ established check_66e50e816a9c_44 e :=
  established_iff check_66e50e816a9c_44 e
example : tests check_66e50e816a9c_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第四十五条（节选）　法制委员会审议地方性法规案时，可以邀请有关的专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见。
许可条件与完整事项
-/
def check_66e50e816a9c_45 : Rule := ⟨.may, some "法制委员会审议地方性法规案时", none, .none, "邀请有关的专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见"⟩
theorem rule_66e50e816a9c_45 (e : Evidence) :
    review check_66e50e816a9c_45 e = .allowed ↔ established check_66e50e816a9c_45 e :=
  established_iff check_66e50e816a9c_45 e
example : tests check_66e50e816a9c_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第六条（节选）　捐资单位和个人可以享有公园以及公园绿地、树木等一定期限的冠名权，具体办法由市人民政府规定。
许可条件与完整事项
-/
def check_d9fef56c45ff_6 : Rule := ⟨.may, none, some "捐资单位和个人", .none, "享有公园以及公园绿地、树木等一定期限的冠名权，具体办法由市人民政府规定"⟩
theorem rule_d9fef56c45ff_6 (e : Evidence) :
    review check_d9fef56c45ff_6 e = .allowed ↔ established check_d9fef56c45ff_6 e :=
  established_iff check_d9fef56c45ff_6 e
example : tests check_d9fef56c45ff_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
