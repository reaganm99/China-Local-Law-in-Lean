import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_4fa823215d34_12 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_4fa823215d34_12 (e : Evidence) :
    review check_4fa823215d34_12 e = .allowed ↔ established check_4fa823215d34_12 e :=
  established_iff check_4fa823215d34_12 e
example : tests check_4fa823215d34_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第四十四条（节选）　市人民政府、市中级人民法院、市人民检察院、专门委员会以及县（市、区）人民代表大会常务委员会可以向常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_4fa823215d34_44 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、专门委员会以及县（市、区）人民代表大会常务委员会", .none, "向常务委员会提出法规解释要求"⟩
theorem rule_4fa823215d34_44 (e : Evidence) :
    review check_4fa823215d34_44 e = .allowed ↔ established check_4fa823215d34_44 e :=
  established_iff check_4fa823215d34_44 e
example : tests check_4fa823215d34_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第十六条（节选）　乡镇人民政府、街道办事处可以通过公开招标确定专业企业，从事农村生活垃圾的运输。
许可条件与完整事项
-/
def check_3b262f58a21a_16 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处", .none, "通过公开招标确定专业企业，从事农村生活垃圾的运输"⟩
theorem rule_3b262f58a21a_16 (e : Evidence) :
    review check_3b262f58a21a_16 e = .allowed ↔ established check_3b262f58a21a_16 e :=
  established_iff check_3b262f58a21a_16 e
example : tests check_3b262f58a21a_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《襄阳市鱼梁洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5
原文节选
第八条（节选）　市人民政府和鱼梁洲管理机构可以结合鱼梁洲的自然禀赋和资源环境承载能力，适度开展观光旅游、休闲度假、体育竞赛、文化创意、科普教育等活动。
许可条件与依据
-/
def check_af7edc5a3775_8 : Rule := ⟨.may, none, some "市人民政府和鱼梁洲管理机构", .basis "结合鱼梁洲的自然禀赋和资源环境承载能力", "适度开展观光旅游、休闲度假、体育竞赛、文化创意、科普教育等活动"⟩
theorem rule_af7edc5a3775_8 (e : Evidence) :
    review check_af7edc5a3775_8 e = .allowed ↔ established check_af7edc5a3775_8 e :=
  established_iff check_af7edc5a3775_8 e
example : tests check_af7edc5a3775_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
