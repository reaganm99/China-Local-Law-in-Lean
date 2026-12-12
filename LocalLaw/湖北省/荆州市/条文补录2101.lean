import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第十八条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_76a43f957cc2_18 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_76a43f957cc2_18 (e : Evidence) :
    review check_76a43f957cc2_18 e = .allowed ↔ established check_76a43f957cc2_18 e :=
  established_iff check_76a43f957cc2_18 e
example : tests check_76a43f957cc2_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第三十五条（节选）　有关专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_76a43f957cc2_35 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_76a43f957cc2_35 (e : Evidence) :
    review check_76a43f957cc2_35 e = .allowed ↔ established check_76a43f957cc2_35 e :=
  established_iff check_76a43f957cc2_35 e
example : tests check_76a43f957cc2_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第五十条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及县级人民代表大会常务委员会可以向常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_76a43f957cc2_50 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及县级人民代表大会常务委员会", .none, "向常务委员会提出法规解释要求"⟩
theorem rule_76a43f957cc2_50 (e : Evidence) :
    review check_76a43f957cc2_50 e = .allowed ↔ established check_76a43f957cc2_50 e :=
  established_iff check_76a43f957cc2_50 e
example : tests check_76a43f957cc2_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第三十九条（节选）　任何单位和个人有权对沮漳河流域保护工作提出意见和建议，对破坏沮漳河流域生态环境的行为进行投诉、举报。
行使条件与完整事项
-/
def check_eec162da5149_39 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对沮漳河流域保护工作提出意见和建议，对破坏沮漳河流域生态环境的行为进行投诉、举报"⟩
theorem rule_eec162da5149_39 (e : Evidence) :
    review check_eec162da5149_39 e = .entitled ↔ established check_eec162da5149_39 e :=
  established_iff check_eec162da5149_39 e
example : tests check_eec162da5149_39 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
