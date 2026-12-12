import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第十条（节选）　镇人民政府、街道办事处可以坚持融合共建、资源共享、便于公众阅读的原则，在新时代文明实践所、镇（街道）综合文化站、村（社区）基层综合性文化服务中心等公共文化设施的合理区域设立农家书屋、社区书屋等全民阅读服务设施。
许可条件与完整事项
-/
def check_e2026add92f2_10 : Rule := ⟨.may, none, some "镇人民政府、街道办事处", .none, "坚持融合共建、资源共享、便于公众阅读的原则，在新时代文明实践所、镇（街道）综合文化站、村（社区）基层综合性文化服务中心等公共文化设施的合理区域设立农家书屋、社区书屋等全民阅读服务设施"⟩
theorem rule_e2026add92f2_10 (e : Evidence) :
    review check_e2026add92f2_10 e = .allowed ↔ established check_e2026add92f2_10 e :=
  established_iff check_e2026add92f2_10 e
example : tests check_e2026add92f2_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第十一条（节选）　国家机关、企业事业单位和其他社会组织可以利用本单位场地和设施设立职工书屋，为职工提供阅读服务。
许可条件与完整事项
-/
def check_e2026add92f2_11 : Rule := ⟨.may, none, some "国家机关、企业事业单位和其他社会组织", .none, "利用本单位场地和设施设立职工书屋，为职工提供阅读服务"⟩
theorem rule_e2026add92f2_11 (e : Evidence) :
    review check_e2026add92f2_11 e = .allowed ↔ established check_e2026add92f2_11 e :=
  established_iff check_e2026add92f2_11 e
example : tests check_e2026add92f2_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第二十四条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_2a8025cadf57_24 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_2a8025cadf57_24 (e : Evidence) :
    review check_2a8025cadf57_24 e = .allowed ↔ established check_2a8025cadf57_24 e :=
  established_iff check_2a8025cadf57_24 e
example : tests check_2a8025cadf57_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第五十七条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及本市各县（市、区）的人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_2a8025cadf57_57 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及本市各县（市、区）的人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_2a8025cadf57_57 (e : Evidence) :
    review check_2a8025cadf57_57 e = .allowed ↔ established check_2a8025cadf57_57 e :=
  established_iff check_2a8025cadf57_57 e
example : tests check_2a8025cadf57_57 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
