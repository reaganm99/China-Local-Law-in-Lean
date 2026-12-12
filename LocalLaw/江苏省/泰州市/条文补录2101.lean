import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第五十五条（节选）　乡镇人民代表大会主席团在乡镇人民代表大会闭会期间，可以通过安排代表听取专项工作报告、执法检查、组织代表视察、调研等方式，对优化营商环境工作进行监督。
许可条件与方式
-/
def check_b18b82cdcd80_55 : Rule := ⟨.may, some "乡镇人民代表大会主席团在乡镇人民代表大会闭会期间", none, .method "通过安排代表听取专项工作报告、执法检查、组织代表视察、调研等方式", "对优化营商环境工作进行监督"⟩
theorem rule_b18b82cdcd80_55 (e : Evidence) :
    review check_b18b82cdcd80_55 e = .allowed ↔ established check_b18b82cdcd80_55 e :=
  established_iff check_b18b82cdcd80_55 e
example : tests check_b18b82cdcd80_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第二十九条（节选）　教育主管部门可以通过政府购买服务的方式，支持体育运动学校、体育社会组织为学校体育活动提供服务。
许可条件与方式
-/
def check_213cdfb1590b_29 : Rule := ⟨.may, none, some "教育主管部门", .method "通过政府购买服务的方式", "支持体育运动学校、体育社会组织为学校体育活动提供服务"⟩
theorem rule_213cdfb1590b_29 (e : Evidence) :
    review check_213cdfb1590b_29 e = .allowed ↔ established check_213cdfb1590b_29 e :=
  established_iff check_213cdfb1590b_29 e
example : tests check_213cdfb1590b_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第二十四条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_d069e9d7b926_24 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_d069e9d7b926_24 (e : Evidence) :
    review check_d069e9d7b926_24 e = .allowed ↔ established check_d069e9d7b926_24 e :=
  established_iff check_d069e9d7b926_24 e
example : tests check_d069e9d7b926_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第十八条（节选）　市、县级市（区）人民政府可以根据本行政区域老旧电梯安全管理的需要，建立电梯更新、改造、修理经费筹措机制。
许可条件与依据
-/
def check_1fbe2c8d7213_18 : Rule := ⟨.may, none, some "市、县级市（区）人民政府", .basis "根据本行政区域老旧电梯安全管理的需要", "建立电梯更新、改造、修理经费筹措机制"⟩
theorem rule_1fbe2c8d7213_18 (e : Evidence) :
    review check_1fbe2c8d7213_18 e = .allowed ↔ established check_1fbe2c8d7213_18 e :=
  established_iff check_1fbe2c8d7213_18 e
example : tests check_1fbe2c8d7213_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
