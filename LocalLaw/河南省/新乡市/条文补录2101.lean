import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第三十条（节选）　在紧急防汛抢险期间，防汛抗旱指挥机构可以根据防汛抢险需要，依法决定拆除壅水、阻水严重的桥梁、引道、码头和其它跨河工程设施。
许可条件与依据
-/
def check_1804721f0bae_30 : Rule := ⟨.may, some "在紧急防汛抢险期间", some "防汛抗旱指挥机构", .basis "根据防汛抢险需要", "依法决定拆除壅水、阻水严重的桥梁、引道、码头和其它跨河工程设施"⟩
theorem rule_1804721f0bae_30 (e : Evidence) :
    review check_1804721f0bae_30 e = .allowed ↔ established check_1804721f0bae_30 e :=
  established_iff check_1804721f0bae_30 e
example : tests check_1804721f0bae_30 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第九条（节选）　规模较大、相对独立、主体明确的产业园区、商务楼宇、商圈市场、公园景区以及党政机关、学校、医院、科研院所等单位可以单独设置专属网格。
许可条件与完整事项
-/
def check_b000c7a555cc_9 : Rule := ⟨.may, none, some "规模较大、相对独立、主体明确的产业园区、商务楼宇、商圈市场、公园景区以及党政机关、学校、医院、科研院所等单位", .none, "单独设置专属网格"⟩
theorem rule_b000c7a555cc_9 (e : Evidence) :
    review check_b000c7a555cc_9 e = .allowed ↔ established check_b000c7a555cc_9 e :=
  established_iff check_b000c7a555cc_9 e
example : tests check_b000c7a555cc_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第二十二条（节选）　供用热双方对供热计量结果产生争议时，可以委托法定计量检定机构进行检定，检定费用由责任方承担，无责任方时由申请方承担。
许可条件与完整事项
-/
def check_31d9dd2d0ee7_22 : Rule := ⟨.may, some "供用热双方对供热计量结果产生争议时", none, .none, "委托法定计量检定机构进行检定，检定费用由责任方承担，无责任方时由申请方承担"⟩
theorem rule_31d9dd2d0ee7_22 (e : Evidence) :
    review check_31d9dd2d0ee7_22 e = .allowed ↔ established check_31d9dd2d0ee7_22 e :=
  established_iff check_31d9dd2d0ee7_22 e
example : tests check_31d9dd2d0ee7_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
