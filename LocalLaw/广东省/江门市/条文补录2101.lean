import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文节选
第十八条（节选）　相关主管部门可以根据有关规定，对致力于传承发展侨乡广府菜并作出突出贡献的企业和个人给予政策优惠和奖励。
许可条件与依据
-/
def check_a0ddec8975c2_18 : Rule := ⟨.may, none, some "相关主管部门", .basis "根据有关规定", "对致力于传承发展侨乡广府菜并作出突出贡献的企业和个人给予政策优惠和奖励"⟩
theorem rule_a0ddec8975c2_18 (e : Evidence) :
    review check_a0ddec8975c2_18 e = .allowed ↔ established check_a0ddec8975c2_18 e :=
  established_iff check_a0ddec8975c2_18 e
example : tests check_a0ddec8975c2_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第六十七条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会可以向常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_3fd52927ae36_67 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会", .none, "向常务委员会提出地方性法规解释的要求"⟩
theorem rule_3fd52927ae36_67 (e : Evidence) :
    review check_3fd52927ae36_67 e = .allowed ↔ established check_3fd52927ae36_67 e :=
  established_iff check_3fd52927ae36_67 e
example : tests check_3fd52927ae36_67 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第四十八条（节选）　乡镇人民政府、街道办事处可以通过聘请、招募文明行为协管员、监督员、志愿者等，协助做好文明宣传和不文明行为劝阻、制止等工作。
许可条件与完整事项
-/
def check_a3288ac936e8_48 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处", .none, "通过聘请、招募文明行为协管员、监督员、志愿者等，协助做好文明宣传和不文明行为劝阻、制止等工作"⟩
theorem rule_a3288ac936e8_48 (e : Evidence) :
    review check_a3288ac936e8_48 e = .allowed ↔ established check_a3288ac936e8_48 e :=
  established_iff check_a3288ac936e8_48 e
example : tests check_a3288ac936e8_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第二十八条（节选）　气象主管机构发布台风、暴雨、雷雨大风等气象灾害预警信号时，可以根据气象灾害影响范围，实施分镇（街）预警。
许可条件与完整事项
-/
def check_253c90111840_28 : Rule := ⟨.may, some "气象主管机构发布台风、暴雨、雷雨大风等气象灾害预警信号时", none, .none, "根据气象灾害影响范围，实施分镇（街）预警"⟩
theorem rule_253c90111840_28 (e : Evidence) :
    review check_253c90111840_28 e = .allowed ↔ established check_253c90111840_28 e :=
  established_iff check_253c90111840_28 e
example : tests check_253c90111840_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
