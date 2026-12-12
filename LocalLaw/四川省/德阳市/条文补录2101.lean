import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第四十二条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会和市人民代表大会代表列席会议，发表意见。
许可条件与完整事项
-/
def check_bf0f55f0c6b3_42 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会和市人民代表大会代表列席会议，发表意见"⟩
theorem rule_bf0f55f0c6b3_42 (e : Evidence) :
    review check_bf0f55f0c6b3_42 e = .allowed ↔ established check_bf0f55f0c6b3_42 e :=
  established_iff check_bf0f55f0c6b3_42 e
example : tests check_bf0f55f0c6b3_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第十六条（节选）　根据需要，可以划定早市、夜市、临时农副产品市场等。
许可条件与完整事项
-/
def check_44fc5c5e9d0f_16 : Rule := ⟨.may, some "根据需要", none, .none, "划定早市、夜市、临时农副产品市场等"⟩
theorem rule_44fc5c5e9d0f_16 (e : Evidence) :
    review check_44fc5c5e9d0f_16 e = .allowed ↔ established check_44fc5c5e9d0f_16 e :=
  established_iff check_44fc5c5e9d0f_16 e
example : tests check_44fc5c5e9d0f_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第二十二条（节选）　市人民政府可以根据大气环境治理需要，对高污染排放机动车采取区域限行措施。
许可条件与依据
-/
def check_2f28138581ab_22 : Rule := ⟨.may, none, some "市人民政府", .basis "根据大气环境治理需要", "对高污染排放机动车采取区域限行措施"⟩
theorem rule_2f28138581ab_22 (e : Evidence) :
    review check_2f28138581ab_22 e = .allowed ↔ established check_2f28138581ab_22 e :=
  established_iff check_2f28138581ab_22 e
example : tests check_2f28138581ab_22 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第七条（节选）　居民委员会可以组织道德讲堂、文明家庭评选等群众性活动，弘扬中华优秀传统文化，传承优良家教家风，引导社区居民崇德向善、孝老爱亲、邻里互助、诚实守信。
许可条件与完整事项
-/
def check_62f0ed91e0b8_7 : Rule := ⟨.may, none, some "居民委员会", .none, "组织道德讲堂、文明家庭评选等群众性活动，弘扬中华优秀传统文化，传承优良家教家风，引导社区居民崇德向善、孝老爱亲、邻里互助、诚实守信"⟩
theorem rule_62f0ed91e0b8_7 (e : Evidence) :
    review check_62f0ed91e0b8_7 e = .allowed ↔ established check_62f0ed91e0b8_7 e :=
  established_iff check_62f0ed91e0b8_7 e
example : tests check_62f0ed91e0b8_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
