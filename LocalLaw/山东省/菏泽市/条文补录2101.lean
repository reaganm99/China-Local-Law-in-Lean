import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第四十三条（节选）　市、县（区）人民代表大会常务委员会可以通过听取和审议专项工作报告、规范性文件备案审查、专题询问、执法检查、质询、特定问题调查等方式，对优化营商环境工作进行监督。
许可条件与方式
-/
def check_0a599f01b7f1_43 : Rule := ⟨.may, none, some "市、县（区）人民代表大会常务委员会", .method "通过听取和审议专项工作报告、规范性文件备案审查、专题询问、执法检查、质询、特定问题调查等方式", "对优化营商环境工作进行监督"⟩
theorem rule_0a599f01b7f1_43 (e : Evidence) :
    review check_0a599f01b7f1_43 e = .allowed ↔ established check_0a599f01b7f1_43 e :=
  established_iff check_0a599f01b7f1_43 e
example : tests check_0a599f01b7f1_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第十五条（节选）　市、县区人民政府可以根据国家有关法律和省有关法规、规章的规定，采取招标投标方式，确定符合条件的供热企业，并与其签订供热特许经营协议。
许可条件与依据
-/
def check_bc7809cddabc_15 : Rule := ⟨.may, none, some "市、县区人民政府", .basis "根据国家有关法律和省有关法规、规章的规定", "采取招标投标方式，确定符合条件的供热企业，并与其签订供热特许经营协议"⟩
theorem rule_bc7809cddabc_15 (e : Evidence) :
    review check_bc7809cddabc_15 e = .allowed ↔ established check_bc7809cddabc_15 e :=
  established_iff check_bc7809cddabc_15 e
example : tests check_bc7809cddabc_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第十八条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_fa0e2ee84748_18 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_fa0e2ee84748_18 (e : Evidence) :
    review check_fa0e2ee84748_18 e = .allowed ↔ established check_fa0e2ee84748_18 e :=
  established_iff check_fa0e2ee84748_18 e
example : tests check_fa0e2ee84748_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第五十条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_fa0e2ee84748_50 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_fa0e2ee84748_50 (e : Evidence) :
    review check_fa0e2ee84748_50 e = .allowed ↔ established check_fa0e2ee84748_50 e :=
  established_iff check_fa0e2ee84748_50 e
example : tests check_fa0e2ee84748_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第四条（节选）　市、县（区）人民政府根据依法批准的流域水生态环境保护规划和实际需要，可以组织编制本行政区域的水生态环境保护规划。
许可条件与完整事项
-/
def check_0556c9396557_4 : Rule := ⟨.may, some "市、县（区）人民政府根据依法批准的流域水生态环境保护规划和实际需要", none, .none, "组织编制本行政区域的水生态环境保护规划"⟩
theorem rule_0556c9396557_4 (e : Evidence) :
    review check_0556c9396557_4 e = .allowed ↔ established check_0556c9396557_4 e :=
  established_iff check_0556c9396557_4 e
example : tests check_0556c9396557_4 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第九条（节选）　业主可以书面委托代理人参加业主大会会议，代理人接受委托业主的人数限制由业主大会议事规则确定。
许可条件与完整事项
-/
def check_1eda1e2d04f7_9 : Rule := ⟨.may, none, some "业主", .none, "书面委托代理人参加业主大会会议，代理人接受委托业主的人数限制由业主大会议事规则确定"⟩
theorem rule_1eda1e2d04f7_9 (e : Evidence) :
    review check_1eda1e2d04f7_9 e = .allowed ↔ established check_1eda1e2d04f7_9 e :=
  established_iff check_1eda1e2d04f7_9 e
example : tests check_1eda1e2d04f7_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
