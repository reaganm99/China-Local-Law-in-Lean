import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第三十七条（节选）　向市人民代表大会及其常务委员会提出法规案的，可以由提案人组织起草法规草案。
许可条件与完整事项
-/
def check_008ac7551bd8_37 : Rule := ⟨.may, some "向市人民代表大会及其常务委员会提出法规案的", none, .none, "由提案人组织起草法规草案"⟩
theorem rule_008ac7551bd8_37 (e : Evidence) :
    review check_008ac7551bd8_37 e = .allowed ↔ established check_008ac7551bd8_37 e :=
  established_iff check_008ac7551bd8_37 e
example : tests check_008ac7551bd8_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第九条（节选）　各级绿化委员会及有条件的单位可以因地制宜，建立义务植树基地。
许可条件与完整事项
-/
def check_dee6175aa738_9 : Rule := ⟨.may, none, some "各级绿化委员会及有条件的单位", .none, "因地制宜，建立义务植树基地"⟩
theorem rule_dee6175aa738_9 (e : Evidence) :
    review check_dee6175aa738_9 e = .allowed ↔ established check_dee6175aa738_9 e :=
  established_iff check_dee6175aa738_9 e
example : tests check_dee6175aa738_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第二十七条（节选）　有关部门可以按照环境改善和整体功能提升的原则，在城市更新中对现行规划技术规范进行适用性优化。
许可条件与依据
-/
def check_919a965d6b6f_27 : Rule := ⟨.may, none, some "有关部门", .basis "按照环境改善和整体功能提升的原则", "在城市更新中对现行规划技术规范进行适用性优化"⟩
theorem rule_919a965d6b6f_27 (e : Evidence) :
    review check_919a965d6b6f_27 e = .allowed ↔ established check_919a965d6b6f_27 e :=
  established_iff check_919a965d6b6f_27 e
example : tests check_919a965d6b6f_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第三十五条（节选）　城市综合管廊内敷设的各种管线发生故障需要紧急抢修的，管线权属单位可以先行联络管廊运营单位进行抢修，在二十四小时内按规定补办批准手续。
许可条件与完整事项
-/
def check_bf4c1a855f11_35 : Rule := ⟨.may, some "城市综合管廊内敷设的各种管线发生故障需要紧急抢修的", some "管线权属单位", .none, "先行联络管廊运营单位进行抢修，在二十四小时内按规定补办批准手续"⟩
theorem rule_bf4c1a855f11_35 (e : Evidence) :
    review check_bf4c1a855f11_35 e = .allowed ↔ established check_bf4c1a855f11_35 e :=
  established_iff check_bf4c1a855f11_35 e
example : tests check_bf4c1a855f11_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
