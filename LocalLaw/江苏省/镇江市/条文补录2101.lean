import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第十三条（节选）　市人民代表大会常务委员会可以成立由市人民政府、专门委员会、常务委员会工作机构、法制工作委员会、市人民政府有关部门等单位参加的地方性法规起草工作领导小组，加强对法规起草工作的领导，研究解决起草中涉及的重大问题。
许可条件与完整事项
-/
def check_a006f5967c82_13 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "成立由市人民政府、专门委员会、常务委员会工作机构、法制工作委员会、市人民政府有关部门等单位参加的地方性法规起草工作领导小组，加强对法规起草工作的领导，研究解决起草中涉及的重大问题"⟩
theorem rule_a006f5967c82_13 (e : Evidence) :
    review check_a006f5967c82_13 e = .allowed ↔ established check_a006f5967c82_13 e :=
  established_iff check_a006f5967c82_13 e
example : tests check_a006f5967c82_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第十九条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_a006f5967c82_19 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_a006f5967c82_19 (e : Evidence) :
    review check_a006f5967c82_19 e = .allowed ↔ established check_a006f5967c82_19 e :=
  established_iff check_a006f5967c82_19 e
example : tests check_a006f5967c82_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第十九条（节选）　河道管理单位可以通过设立民间河湖长、政府购买服务等方式，实行河道日常管理社会化。
许可条件与方式
-/
def check_1fdde00d4b74_19 : Rule := ⟨.may, none, some "河道管理单位", .method "通过设立民间河湖长、政府购买服务等方式", "实行河道日常管理社会化"⟩
theorem rule_1fdde00d4b74_19 (e : Evidence) :
    review check_1fdde00d4b74_19 e = .allowed ↔ established check_1fdde00d4b74_19 e :=
  established_iff check_1fdde00d4b74_19 e
example : tests check_1fdde00d4b74_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第十八条（节选）　市、县级市（区）人民政府可以根据本行政区域老旧电梯安全管理的需要，建立电梯修理、更新、改造经费筹措机制，为筹措资金提供必要支持。
许可条件与依据
-/
def check_e68a25aa4d11_18 : Rule := ⟨.may, none, some "市、县级市（区）人民政府", .basis "根据本行政区域老旧电梯安全管理的需要", "建立电梯修理、更新、改造经费筹措机制，为筹措资金提供必要支持"⟩
theorem rule_e68a25aa4d11_18 (e : Evidence) :
    review check_e68a25aa4d11_18 e = .allowed ↔ established check_e68a25aa4d11_18 e :=
  established_iff check_e68a25aa4d11_18 e
example : tests check_e68a25aa4d11_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
