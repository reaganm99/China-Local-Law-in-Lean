import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第十五条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告听取代表意见。
许可条件与完整事项
-/
def check_f0f6c9e5c15a_15 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告听取代表意见"⟩
theorem rule_f0f6c9e5c15a_15 (e : Evidence) :
    review check_f0f6c9e5c15a_15 e = .allowed ↔ established check_f0f6c9e5c15a_15 e :=
  established_iff check_f0f6c9e5c15a_15 e
example : tests check_f0f6c9e5c15a_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第二十条（节选）　市人民代表大会会议、代表团可以根据需要设发言人。
许可条件与完整事项
-/
def check_f0f6c9e5c15a_20 : Rule := ⟨.may, none, some "市人民代表大会会议、代表团", .none, "根据需要设发言人"⟩
theorem rule_f0f6c9e5c15a_20 (e : Evidence) :
    review check_f0f6c9e5c15a_20 e = .allowed ↔ established check_f0f6c9e5c15a_20 e :=
  established_iff check_f0f6c9e5c15a_20 e
example : tests check_f0f6c9e5c15a_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第二十八条（节选）　在不影响行人通行的情况下，城市管理主管部门可以在人行道上合理划设二轮车停放区域；
许可条件与完整事项
-/
def check_ea365291c51e_28 : Rule := ⟨.may, some "在不影响行人通行的情况下", some "城市管理主管部门", .none, "在人行道上合理划设二轮车停放区域"⟩
theorem rule_ea365291c51e_28 (e : Evidence) :
    review check_ea365291c51e_28 e = .allowed ↔ established check_ea365291c51e_28 e :=
  established_iff check_ea365291c51e_28 e
example : tests check_ea365291c51e_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第三十一条（节选）　市、县（市、区）人民政府及有关部门可以依法通过购买服务、资金援助、装备支持、教育培训等方式，支持和发展各类志愿服务组织，拓展志愿服务领域，加强专业能力建设。
许可条件与完整事项
-/
def check_f0eecf66679a_31 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及有关部门", .none, "依法通过购买服务、资金援助、装备支持、教育培训等方式，支持和发展各类志愿服务组织，拓展志愿服务领域，加强专业能力建设"⟩
theorem rule_f0eecf66679a_31 (e : Evidence) :
    review check_f0eecf66679a_31 e = .allowed ↔ established check_f0eecf66679a_31 e :=
  established_iff check_f0eecf66679a_31 e
example : tests check_f0eecf66679a_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第三十七条（节选）　市、县（市、区）精神文明建设指导委员会可以会同有关部门向社会招募文明劝导员，协助做好文明行为宣传、教育和不文明行为劝导等工作。
许可条件与完整事项
-/
def check_f0eecf66679a_37 : Rule := ⟨.may, none, some "市、县（市、区）精神文明建设指导委员会", .none, "会同有关部门向社会招募文明劝导员，协助做好文明行为宣传、教育和不文明行为劝导等工作"⟩
theorem rule_f0eecf66679a_37 (e : Evidence) :
    review check_f0eecf66679a_37 e = .allowed ↔ established check_f0eecf66679a_37 e :=
  established_iff check_f0eecf66679a_37 e
example : tests check_f0eecf66679a_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第十九条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_b2672f70f034_19 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_b2672f70f034_19 (e : Evidence) :
    review check_b2672f70f034_19 e = .allowed ↔ established check_b2672f70f034_19 e :=
  established_iff check_b2672f70f034_19 e
example : tests check_b2672f70f034_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第五十五条（节选）　市人民政府、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出法规解释的要求。
许可条件与完整事项
-/
def check_b2672f70f034_55 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会书面提出法规解释的要求"⟩
theorem rule_b2672f70f034_55 (e : Evidence) :
    review check_b2672f70f034_55 e = .allowed ↔ established check_b2672f70f034_55 e :=
  established_iff check_b2672f70f034_55 e
example : tests check_b2672f70f034_55 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
