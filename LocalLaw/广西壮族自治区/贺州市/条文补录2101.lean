import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第十二条（节选）　市、县（区）人民政府可以根据实际情况的变化，对划定的秸秆全时禁烧区进行动态调整并及时向社会公布。
许可条件与依据
-/
def check_40c11a770837_12 : Rule := ⟨.may, none, some "市、县（区）人民政府", .basis "根据实际情况的变化", "对划定的秸秆全时禁烧区进行动态调整并及时向社会公布"⟩
theorem rule_40c11a770837_12 (e : Evidence) :
    review check_40c11a770837_12 e = .allowed ↔ established check_40c11a770837_12 e :=
  established_iff check_40c11a770837_12 e
example : tests check_40c11a770837_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第二十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_89df44f09412_22 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_89df44f09412_22 (e : Evidence) :
    review check_89df44f09412_22 e = .allowed ↔ established check_89df44f09412_22 e :=
  established_iff check_89df44f09412_22 e
example : tests check_89df44f09412_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第四十一条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会成员、常务委员会法制工作机构负责人列席会议，发表意见；
许可条件与完整事项
-/
def check_89df44f09412_41 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会成员、常务委员会法制工作机构负责人列席会议，发表意见"⟩
theorem rule_89df44f09412_41 (e : Evidence) :
    review check_89df44f09412_41 e = .allowed ↔ established check_89df44f09412_41 e :=
  established_iff check_89df44f09412_41 e
example : tests check_89df44f09412_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第六十六条（节选）　常务委员会根据立法工作需要，可以与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务；
许可条件与完整事项
-/
def check_89df44f09412_66 : Rule := ⟨.may, some "常务委员会根据立法工作需要", none, .none, "与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务"⟩
theorem rule_89df44f09412_66 (e : Evidence) :
    review check_89df44f09412_66 e = .allowed ↔ established check_89df44f09412_66 e :=
  established_iff check_89df44f09412_66 e
example : tests check_89df44f09412_66 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
