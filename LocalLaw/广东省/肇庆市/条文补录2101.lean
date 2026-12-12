import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第二十六条（节选）　市、县（市、区）人民政府可以设立中小企业信贷风险补偿金，对提供中小企业融资服务的银行给予贷款风险补偿，对符合条件的中小企业给予应急转贷纾困等资金支持。
许可条件与完整事项
-/
def check_6712f5221ae7_26 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "设立中小企业信贷风险补偿金，对提供中小企业融资服务的银行给予贷款风险补偿，对符合条件的中小企业给予应急转贷纾困等资金支持"⟩
theorem rule_6712f5221ae7_26 (e : Evidence) :
    review check_6712f5221ae7_26 e = .allowed ↔ established check_6712f5221ae7_26 e :=
  established_iff check_6712f5221ae7_26 e
example : tests check_6712f5221ae7_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第二十四条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_b2c79f8cedf7_24 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_b2c79f8cedf7_24 (e : Evidence) :
    review check_b2c79f8cedf7_24 e = .allowed ↔ established check_b2c79f8cedf7_24 e :=
  established_iff check_b2c79f8cedf7_24 e
example : tests check_b2c79f8cedf7_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第六十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_b2c79f8cedf7_65 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向常务委员会提出地方性法规解释要求"⟩
theorem rule_b2c79f8cedf7_65 (e : Evidence) :
    review check_b2c79f8cedf7_65 e = .allowed ↔ established check_b2c79f8cedf7_65 e :=
  established_iff check_b2c79f8cedf7_65 e
example : tests check_b2c79f8cedf7_65 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第十四条（节选）　市人民政府可以根据特定区域环境保护和大气污染防治的需要划定扬尘污染防治重点区域，加强对城市建成区等人口密集区域的扬尘污染防治管理。
许可条件与完整事项
-/
def check_7915c59f7f4d_14 : Rule := ⟨.may, none, some "市人民政府", .none, "根据特定区域环境保护和大气污染防治的需要划定扬尘污染防治重点区域，加强对城市建成区等人口密集区域的扬尘污染防治管理"⟩
theorem rule_7915c59f7f4d_14 (e : Evidence) :
    review check_7915c59f7f4d_14 e = .allowed ↔ established check_7915c59f7f4d_14 e :=
  established_iff check_7915c59f7f4d_14 e
example : tests check_7915c59f7f4d_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
