import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第六条（节选）　市、县（市、区）人民政府可以采取政府购买服务、政府和社会资本合作、特许经营等方式，吸引社会资本参与农村垃圾、污水和粪污处理项目。
许可条件与方式
-/
def check_9ba7285563b9_6 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .method "采取政府购买服务、政府和社会资本合作、特许经营等方式", "吸引社会资本参与农村垃圾、污水和粪污处理项目"⟩
theorem rule_9ba7285563b9_6 (e : Evidence) :
    review check_9ba7285563b9_6 e = .allowed ↔ established check_9ba7285563b9_6 e :=
  established_iff check_9ba7285563b9_6 e
example : tests check_9ba7285563b9_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第十六条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_d308f6e77b95_16 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_d308f6e77b95_16 (e : Evidence) :
    review check_d308f6e77b95_16 e = .allowed ↔ established check_d308f6e77b95_16 e :=
  established_iff check_d308f6e77b95_16 e
example : tests check_d308f6e77b95_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第二十八条（节选）　有关专门委员会审议法规案时，可以邀请提案人、其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_d308f6e77b95_28 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请提案人、其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_d308f6e77b95_28 (e : Evidence) :
    review check_d308f6e77b95_28 e = .allowed ↔ established check_d308f6e77b95_28 e :=
  established_iff check_d308f6e77b95_28 e
example : tests check_d308f6e77b95_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第四十六条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_d308f6e77b95_46 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出法规解释要求"⟩
theorem rule_d308f6e77b95_46 (e : Evidence) :
    review check_d308f6e77b95_46 e = .allowed ↔ established check_d308f6e77b95_46 e :=
  established_iff check_d308f6e77b95_46 e
example : tests check_d308f6e77b95_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第六条（节选）　居民委员会、住宅小区业主委员会可以就本居住区内有关养犬事项制定公约，并组织实施，调解因养犬引起的纠纷。
许可条件与完整事项
-/
def check_3a41ff4b21d5_6 : Rule := ⟨.may, none, some "居民委员会、住宅小区业主委员会", .none, "就本居住区内有关养犬事项制定公约，并组织实施，调解因养犬引起的纠纷"⟩
theorem rule_3a41ff4b21d5_6 (e : Evidence) :
    review check_3a41ff4b21d5_6 e = .allowed ↔ established check_3a41ff4b21d5_6 e :=
  established_iff check_3a41ff4b21d5_6 e
example : tests check_3a41ff4b21d5_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
