import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第五十二条（节选）　市、区（市）人民政府可以邀请人大代表、政协委员、民主党派成员、专家学者、企业家代表、媒体记者、行业协会商会负责人和群众代表担任监督员，对营商环境工作进行监督。
许可条件与完整事项
-/
def check_41a42e14d482_52 : Rule := ⟨.may, none, some "市、区（市）人民政府", .none, "邀请人大代表、政协委员、民主党派成员、专家学者、企业家代表、媒体记者、行业协会商会负责人和群众代表担任监督员，对营商环境工作进行监督"⟩
theorem rule_41a42e14d482_52 (e : Evidence) :
    review check_41a42e14d482_52 e = .allowed ↔ established check_41a42e14d482_52 e :=
  established_iff check_41a42e14d482_52 e
example : tests check_41a42e14d482_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第三十三条（节选）　在沿街单位的市容环境责任区内随意停放非机动车的，沿街单位可以予以劝阻，引导停放至非机动车停放点；
许可条件与完整事项
-/
def check_69a74300a38c_33 : Rule := ⟨.may, some "在沿街单位的市容环境责任区内随意停放非机动车的", some "沿街单位", .none, "予以劝阻，引导停放至非机动车停放点"⟩
theorem rule_69a74300a38c_33 (e : Evidence) :
    review check_69a74300a38c_33 e = .allowed ↔ established check_69a74300a38c_33 e :=
  established_iff check_69a74300a38c_33 e
example : tests check_69a74300a38c_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第三十一条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_1a1ff0c24bb8_31 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_1a1ff0c24bb8_31 (e : Evidence) :
    review check_1a1ff0c24bb8_31 e = .allowed ↔ established check_1a1ff0c24bb8_31 e :=
  established_iff check_1a1ff0c24bb8_31 e
example : tests check_1a1ff0c24bb8_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第四十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会、区（市）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_1a1ff0c24bb8_49 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会、区（市）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_1a1ff0c24bb8_49 (e : Evidence) :
    review check_1a1ff0c24bb8_49 e = .allowed ↔ established check_1a1ff0c24bb8_49 e :=
  established_iff check_1a1ff0c24bb8_49 e
example : tests check_1a1ff0c24bb8_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第六十五条（节选）　市人民代表大会常务委员会可以聘请立法咨询专家，为地方立法提供智力支持和咨询服务。
许可条件与完整事项
-/
def check_1a1ff0c24bb8_65 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "聘请立法咨询专家，为地方立法提供智力支持和咨询服务"⟩
theorem rule_1a1ff0c24bb8_65 (e : Evidence) :
    review check_1a1ff0c24bb8_65 e = .allowed ↔ established check_1a1ff0c24bb8_65 e :=
  established_iff check_1a1ff0c24bb8_65 e
example : tests check_1a1ff0c24bb8_65 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
