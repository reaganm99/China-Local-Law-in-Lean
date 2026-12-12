import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第三十条（节选）　有关专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_8f14e4ea4198_30 : Rule := ⟨.may, some "有关专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_8f14e4ea4198_30 (e : Evidence) :
    review check_8f14e4ea4198_30 e = .allowed ↔ established check_8f14e4ea4198_30 e :=
  established_iff check_8f14e4ea4198_30 e
example : tests check_8f14e4ea4198_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第七十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_8f14e4ea4198_75 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_8f14e4ea4198_75 (e : Evidence) :
    review check_8f14e4ea4198_75 e = .allowed ↔ established check_8f14e4ea4198_75 e :=
  established_iff check_8f14e4ea4198_75 e
example : tests check_8f14e4ea4198_75 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第三十四条（节选）　符合条件的物业服务人可以根据业主委托开展养老、托育、家政、文化、健康等定制化和个性化特约服务，服务报酬由业主和物业服务人协商确定。
许可条件与完整事项
-/
def check_fe565ba2ea69_34 : Rule := ⟨.may, none, some "符合条件的物业服务人", .none, "根据业主委托开展养老、托育、家政、文化、健康等定制化和个性化特约服务，服务报酬由业主和物业服务人协商确定"⟩
theorem rule_fe565ba2ea69_34 (e : Evidence) :
    review check_fe565ba2ea69_34 e = .allowed ↔ established check_fe565ba2ea69_34 e :=
  established_iff check_fe565ba2ea69_34 e
example : tests check_fe565ba2ea69_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第三十七条（节选）　经业主共同决定，可以使用业主共有资金购买物业共有部分维修等保险服务。
许可条件与完整事项
-/
def check_fe565ba2ea69_37 : Rule := ⟨.may, some "经业主共同决定", none, .none, "使用业主共有资金购买物业共有部分维修等保险服务"⟩
theorem rule_fe565ba2ea69_37 (e : Evidence) :
    review check_fe565ba2ea69_37 e = .allowed ↔ established check_fe565ba2ea69_37 e :=
  established_iff check_fe565ba2ea69_37 e
example : tests check_fe565ba2ea69_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第四十三条（节选）　市、县（市、区）人民政府住房城乡建设主管部门、乡镇人民政府、街道办事处、村（居）民委员会可以根据物业服务标准和社区治理要求，委托专业评估机构对物业服务人参与社区治理情况和共用部分管理状况进行评估。
许可条件与依据
-/
def check_fe565ba2ea69_43 : Rule := ⟨.may, none, some "市、县（市、区）人民政府住房城乡建设主管部门、乡镇人民政府、街道办事处、村（居）民委员会", .basis "根据物业服务标准和社区治理要求", "委托专业评估机构对物业服务人参与社区治理情况和共用部分管理状况进行评估"⟩
theorem rule_fe565ba2ea69_43 (e : Evidence) :
    review check_fe565ba2ea69_43 e = .allowed ↔ established check_fe565ba2ea69_43 e :=
  established_iff check_fe565ba2ea69_43 e
example : tests check_fe565ba2ea69_43 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
