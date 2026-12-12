import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第二十九条（节选）　市、县（市、区）人民政府可以通过盘活存量用房、回购、合作开发等方式筹集产业科创用房，保障科创产业、科研机构、科技公共服务平台、创新创业载体等用房需求。
许可条件与完整事项
-/
def check_a3dfeb309317_29 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "通过盘活存量用房、回购、合作开发等方式筹集产业科创用房，保障科创产业、科研机构、科技公共服务平台、创新创业载体等用房需求"⟩
theorem rule_a3dfeb309317_29 (e : Evidence) :
    review check_a3dfeb309317_29 e = .allowed ↔ established check_a3dfeb309317_29 e :=
  established_iff check_a3dfeb309317_29 e
example : tests check_a3dfeb309317_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第九条（节选）　农贸市场开办者、场内经营者可以依法成立行业组织，开展行业自律，促进行业规范有序发展。
许可条件与完整事项
-/
def check_033bdbfc7ceb_9 : Rule := ⟨.may, none, some "农贸市场开办者、场内经营者", .none, "依法成立行业组织，开展行业自律，促进行业规范有序发展"⟩
theorem rule_033bdbfc7ceb_9 (e : Evidence) :
    review check_033bdbfc7ceb_9 e = .allowed ↔ established check_033bdbfc7ceb_9 e :=
  established_iff check_033bdbfc7ceb_9 e
example : tests check_033bdbfc7ceb_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第二十四条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_3416fc61315e_24 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_3416fc61315e_24 (e : Evidence) :
    review check_3416fc61315e_24 e = .allowed ↔ established check_3416fc61315e_24 e :=
  established_iff check_3416fc61315e_24 e
example : tests check_3416fc61315e_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第三十七条（节选）　沿街单位、商铺对在其市容环卫责任区内随意停放非机动车的，可以予以劝阻，引导车辆停放至非机动车停放区（点）。
许可条件与完整事项
-/
def check_0512061ac914_37 : Rule := ⟨.may, some "沿街单位、商铺对在其市容环卫责任区内随意停放非机动车的", none, .none, "予以劝阻，引导车辆停放至非机动车停放区（点）"⟩
theorem rule_0512061ac914_37 (e : Evidence) :
    review check_0512061ac914_37 e = .allowed ↔ established check_0512061ac914_37 e :=
  established_iff check_0512061ac914_37 e
example : tests check_0512061ac914_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第二十四条（节选）　精神文明建设工作机构可以招募文明行为监督员，协助做好文明城市创建督查、文明行为宣传教育和不文明行为制止、纠正等工作。
许可条件与完整事项
-/
def check_8833c3937c2f_24 : Rule := ⟨.may, none, some "精神文明建设工作机构", .none, "招募文明行为监督员，协助做好文明城市创建督查、文明行为宣传教育和不文明行为制止、纠正等工作"⟩
theorem rule_8833c3937c2f_24 (e : Evidence) :
    review check_8833c3937c2f_24 e = .allowed ↔ established check_8833c3937c2f_24 e :=
  established_iff check_8833c3937c2f_24 e
example : tests check_8833c3937c2f_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第二十九条（节选）　市、县（市、区）人民政府可以根据生产、工作的具体情况，制定相关政策措施，推动落实带薪休假制度，为职工旅游休闲创造条件。
许可条件与依据
-/
def check_b96a6069c042_29 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .basis "根据生产、工作的具体情况", "制定相关政策措施，推动落实带薪休假制度，为职工旅游休闲创造条件"⟩
theorem rule_b96a6069c042_29 (e : Evidence) :
    review check_b96a6069c042_29 e = .allowed ↔ established check_b96a6069c042_29 e :=
  established_iff check_b96a6069c042_29 e
example : tests check_b96a6069c042_29 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第三十一条（节选）　政府可以通过奖励、补贴等方式，支持农村生活垃圾的分类收集、运输、处置。
许可条件与方式
-/
def check_de53272b50a8_31 : Rule := ⟨.may, none, some "政府", .method "通过奖励、补贴等方式", "支持农村生活垃圾的分类收集、运输、处置"⟩
theorem rule_de53272b50a8_31 (e : Evidence) :
    review check_de53272b50a8_31 e = .allowed ↔ established check_de53272b50a8_31 e :=
  established_iff check_de53272b50a8_31 e
example : tests check_de53272b50a8_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第三十五条（节选）　市、县（市、区）人民政府可以通过投资补助、购买服务、特许经营等方式，鼓励和引导社会资本参与生活垃圾源头减量和分类投放、收集、运输、处置以及回收利用。
许可条件与方式
-/
def check_de53272b50a8_35 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .method "通过投资补助、购买服务、特许经营等方式", "鼓励和引导社会资本参与生活垃圾源头减量和分类投放、收集、运输、处置以及回收利用"⟩
theorem rule_de53272b50a8_35 (e : Evidence) :
    review check_de53272b50a8_35 e = .allowed ↔ established check_de53272b50a8_35 e :=
  established_iff check_de53272b50a8_35 e
example : tests check_de53272b50a8_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
