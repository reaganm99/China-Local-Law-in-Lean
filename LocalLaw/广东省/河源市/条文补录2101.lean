import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第三十四条（节选）　国有企业事业单位可以对高层次人才和急需紧缺人才（含高技能人才）实行年薪制、协议工资制、项目工资制等收入分配形式，设立领军人才特聘岗位津贴、带徒津贴等，按照实际贡献给予高层次人才和急需紧缺人才（含高技能人才）绩效奖励。
许可条件与完整事项
-/
def check_f33efc3ecf96_34 : Rule := ⟨.may, none, some "国有企业事业单位", .none, "对高层次人才和急需紧缺人才（含高技能人才）实行年薪制、协议工资制、项目工资制等收入分配形式，设立领军人才特聘岗位津贴、带徒津贴等，按照实际贡献给予高层次人才和急需紧缺人才（含高技能人才）绩效奖励"⟩
theorem rule_f33efc3ecf96_34 (e : Evidence) :
    review check_f33efc3ecf96_34 e = .allowed ↔ established check_f33efc3ecf96_34 e :=
  established_iff check_f33efc3ecf96_34 e
example : tests check_f33efc3ecf96_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第二十四条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_e7f25b64f67b_24 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_e7f25b64f67b_24 (e : Evidence) :
    review check_e7f25b64f67b_24 e = .allowed ↔ established check_e7f25b64f67b_24 e :=
  established_iff check_e7f25b64f67b_24 e
example : tests check_e7f25b64f67b_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第六十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（区）的人民代表大会常务委员会可以书面向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_e7f25b64f67b_63 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（区）的人民代表大会常务委员会", .none, "书面向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_e7f25b64f67b_63 (e : Evidence) :
    review check_e7f25b64f67b_63 e = .allowed ↔ established check_e7f25b64f67b_63 e :=
  established_iff check_e7f25b64f67b_63 e
example : tests check_e7f25b64f67b_63 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
