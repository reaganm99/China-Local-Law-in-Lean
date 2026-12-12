import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第八条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_239aa8b2b51d_8 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_239aa8b2b51d_8 (e : Evidence) :
    review check_239aa8b2b51d_8 e = .allowed ↔ established check_239aa8b2b51d_8 e :=
  established_iff check_239aa8b2b51d_8 e
example : tests check_239aa8b2b51d_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第二十五条（节选）　根据需要，可以要求有关机关、组织派人说明情况。
许可条件与完整事项
-/
def check_239aa8b2b51d_25 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派人说明情况"⟩
theorem rule_239aa8b2b51d_25 (e : Evidence) :
    review check_239aa8b2b51d_25 e = .allowed ↔ established check_239aa8b2b51d_25 e :=
  established_iff check_239aa8b2b51d_25 e
example : tests check_239aa8b2b51d_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第三十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_239aa8b2b51d_39 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_239aa8b2b51d_39 (e : Evidence) :
    review check_239aa8b2b51d_39 e = .allowed ↔ established check_239aa8b2b51d_39 e :=
  established_iff check_239aa8b2b51d_39 e
example : tests check_239aa8b2b51d_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第五十九条（节选）　市人民代表大会常务委员会根据区域协调发展的需要，可以与相邻市建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_239aa8b2b51d_59 : Rule := ⟨.may, some "市人民代表大会常务委员会根据区域协调发展的需要", none, .none, "与相邻市建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_239aa8b2b51d_59 (e : Evidence) :
    review check_239aa8b2b51d_59 e = .allowed ↔ established check_239aa8b2b51d_59 e :=
  established_iff check_239aa8b2b51d_59 e
example : tests check_239aa8b2b51d_59 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第七条（节选）　市、有关县（区）人民政府根据保护文物的实际需要，可以在安化黑茶文物保护单位的周围依照法定程序划定建设控制地带，并予以公布。
许可条件与完整事项
-/
def check_7b9782f5cf34_7 : Rule := ⟨.may, some "市、有关县（区）人民政府根据保护文物的实际需要", none, .none, "在安化黑茶文物保护单位的周围依照法定程序划定建设控制地带，并予以公布"⟩
theorem rule_7b9782f5cf34_7 (e : Evidence) :
    review check_7b9782f5cf34_7 e = .allowed ↔ established check_7b9782f5cf34_7 e :=
  established_iff check_7b9782f5cf34_7 e
example : tests check_7b9782f5cf34_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
