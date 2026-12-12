import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第三十条（节选）　忻城县人民政府根据忻城土司文化遗产的保护的需要，可以将与忻城土司文化相关联的非物质文化遗产代表性项目进行整理，建立忻城土司文化专题非物质文化遗产代表性项目名录，便于向社会集中展示。
许可条件与完整事项
-/
def check_d6eb366b492e_30 : Rule := ⟨.may, some "忻城县人民政府根据忻城土司文化遗产的保护的需要", none, .none, "将与忻城土司文化相关联的非物质文化遗产代表性项目进行整理，建立忻城土司文化专题非物质文化遗产代表性项目名录，便于向社会集中展示"⟩
theorem rule_d6eb366b492e_30 (e : Evidence) :
    review check_d6eb366b492e_30 e = .allowed ↔ established check_d6eb366b492e_30 e :=
  established_iff check_d6eb366b492e_30 e
example : tests check_d6eb366b492e_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第四十二条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_7e25c278474b_42 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_7e25c278474b_42 (e : Evidence) :
    review check_7e25c278474b_42 e = .allowed ↔ established check_7e25c278474b_42 e :=
  established_iff check_7e25c278474b_42 e
example : tests check_7e25c278474b_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第五十八条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、县（市、区）人民代表大会常务委员会可以向常务委员会书面提出地方性法规解释要求。
许可条件与完整事项
-/
def check_7e25c278474b_58 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、县（市、区）人民代表大会常务委员会", .none, "向常务委员会书面提出地方性法规解释要求"⟩
theorem rule_7e25c278474b_58 (e : Evidence) :
    review check_7e25c278474b_58 e = .allowed ↔ established check_7e25c278474b_58 e :=
  established_iff check_7e25c278474b_58 e
example : tests check_7e25c278474b_58 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第七十一条（节选）　常务委员会根据立法工作需要，可以与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务；
许可条件与完整事项
-/
def check_7e25c278474b_71 : Rule := ⟨.may, some "常务委员会根据立法工作需要", none, .none, "与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务"⟩
theorem rule_7e25c278474b_71 (e : Evidence) :
    review check_7e25c278474b_71 e = .allowed ↔ established check_7e25c278474b_71 e :=
  established_iff check_7e25c278474b_71 e
example : tests check_7e25c278474b_71 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
