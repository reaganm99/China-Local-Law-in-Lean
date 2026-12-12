import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第三十八条（节选）　常务委员会根据年度工作计划和需要，可以结合听取和审议专项工作报告，开展工作评议。
许可条件与完整事项
-/
def check_8c9aadab148a_38 : Rule := ⟨.may, some "常务委员会根据年度工作计划和需要", none, .none, "结合听取和审议专项工作报告，开展工作评议"⟩
theorem rule_8c9aadab148a_38 (e : Evidence) :
    review check_8c9aadab148a_38 e = .allowed ↔ established check_8c9aadab148a_38 e :=
  established_iff check_8c9aadab148a_38 e
example : tests check_8c9aadab148a_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第四十四条（节选）　在审议时，有关专门委员会可以邀请提质询案的常务委员会组成人员参加，发表意见。
许可条件与完整事项
-/
def check_8c9aadab148a_44 : Rule := ⟨.may, some "在审议时", some "有关专门委员会", .none, "邀请提质询案的常务委员会组成人员参加，发表意见"⟩
theorem rule_8c9aadab148a_44 (e : Evidence) :
    review check_8c9aadab148a_44 e = .allowed ↔ established check_8c9aadab148a_44 e :=
  established_iff check_8c9aadab148a_44 e
example : tests check_8c9aadab148a_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第十二条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_7984eee300de_12 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_7984eee300de_12 (e : Evidence) :
    review check_7984eee300de_12 e = .allowed ↔ established check_7984eee300de_12 e :=
  established_iff check_7984eee300de_12 e
example : tests check_7984eee300de_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第二十一条（节选）　根据需要，代表大会会议可以举行新闻发布会、记者会。
许可条件与完整事项
-/
def check_7984eee300de_21 : Rule := ⟨.may, some "根据需要", some "代表大会会议", .none, "举行新闻发布会、记者会"⟩
theorem rule_7984eee300de_21 (e : Evidence) :
    review check_7984eee300de_21 e = .allowed ↔ established check_7984eee300de_21 e :=
  established_iff check_7984eee300de_21 e
example : tests check_7984eee300de_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第六十四条（节选）　经主持人同意，可以适当延长发言时间。
许可条件与完整事项
-/
def check_7984eee300de_64 : Rule := ⟨.may, some "经主持人同意", none, .none, "适当延长发言时间"⟩
theorem rule_7984eee300de_64 (e : Evidence) :
    review check_7984eee300de_64 e = .allowed ↔ established check_7984eee300de_64 e :=
  established_iff check_7984eee300de_64 e
example : tests check_7984eee300de_64 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第二十条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_d7404f1a78c8_20 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_d7404f1a78c8_20 (e : Evidence) :
    review check_d7404f1a78c8_20 e = .allowed ↔ established check_d7404f1a78c8_20 e :=
  established_iff check_d7404f1a78c8_20 e
example : tests check_d7404f1a78c8_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第十六条（节选）　家政服务消费者有权要求家政服务机构、家政服务人员如实提供家政服务机构有关信息和家政服务人员的教育状况、职业技能、相关工作经历、健康状况等个人资料，并查验相关证件。
行使条件与完整事项
-/
def check_bbe16b5affee_16 : Rule := ⟨.right, none, some "家政服务消费者", .none, "要求家政服务机构、家政服务人员如实提供家政服务机构有关信息和家政服务人员的教育状况、职业技能、相关工作经历、健康状况等个人资料，并查验相关证件"⟩
theorem rule_bbe16b5affee_16 (e : Evidence) :
    review check_bbe16b5affee_16 e = .entitled ↔ established check_bbe16b5affee_16 e :=
  established_iff check_bbe16b5affee_16 e
example : tests check_bbe16b5affee_16 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第十五条（节选）　老旧住宅小区的停车场不能满足居民停车需要的，可以按照相关法律法规规定，统筹利用业主共有场地建设临时停车泊位。
许可条件与依据
-/
def check_e15bc0ea569d_15 : Rule := ⟨.may, some "老旧住宅小区的停车场不能满足居民停车需要的", none, .basis "按照相关法律法规规定", "统筹利用业主共有场地建设临时停车泊位"⟩
theorem rule_e15bc0ea569d_15 (e : Evidence) :
    review check_e15bc0ea569d_15 e = .allowed ↔ established check_e15bc0ea569d_15 e :=
  established_iff check_e15bc0ea569d_15 e
example : tests check_e15bc0ea569d_15 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第二十九条（节选）　市、县（市、区）人民政府可以挖掘和利用当地的长城文化资源，探索特色长城县城、长城小镇、长城古村落、长城古堡、长城公园建设，深化文旅融合。
许可条件与完整事项
-/
def check_b2f38f12b7e2_29 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "挖掘和利用当地的长城文化资源，探索特色长城县城、长城小镇、长城古村落、长城古堡、长城公园建设，深化文旅融合"⟩
theorem rule_b2f38f12b7e2_29 (e : Evidence) :
    review check_b2f38f12b7e2_29 e = .allowed ↔ established check_b2f38f12b7e2_29 e :=
  established_iff check_b2f38f12b7e2_29 e
example : tests check_b2f38f12b7e2_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第二十条（节选）　任何组织和个人有权对食品小作坊、小经营店和小摊点违法行为进行监督，提出监督管理和便民服务的意见建议。
行使条件与完整事项
-/
def check_c120e6d173dc_20 : Rule := ⟨.right, none, some "任何组织和个人", .none, "对食品小作坊、小经营店和小摊点违法行为进行监督，提出监督管理和便民服务的意见建议"⟩
theorem rule_c120e6d173dc_20 (e : Evidence) :
    review check_c120e6d173dc_20 e = .entitled ↔ established check_c120e6d173dc_20 e :=
  established_iff check_c120e6d173dc_20 e
example : tests check_c120e6d173dc_20 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
