import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第二十条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_fdd75db03942_20 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_fdd75db03942_20 (e : Evidence) :
    review check_fdd75db03942_20 e = .allowed ↔ established check_fdd75db03942_20 e :=
  established_iff check_fdd75db03942_20 e
example : tests check_fdd75db03942_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第六十八条（节选）　常务委员会根据工作需要，可以建立本市立法研究评估与咨询服务、立法专家顾问和基层立法联系点等制度。
许可条件与完整事项
-/
def check_fdd75db03942_68 : Rule := ⟨.may, some "常务委员会根据工作需要", none, .none, "建立本市立法研究评估与咨询服务、立法专家顾问和基层立法联系点等制度"⟩
theorem rule_fdd75db03942_68 (e : Evidence) :
    review check_fdd75db03942_68 e = .allowed ↔ established check_fdd75db03942_68 e :=
  established_iff check_fdd75db03942_68 e
example : tests check_fdd75db03942_68 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第七条（节选）　村（居）民委员会可以通过组织村（居）民制定村规民约、居民公约，促进村（居）民文明行为，引导村（居）民合法、文明、诚信、规范开展旅游经营活动，自觉维护旅游市场秩序。
许可条件与完整事项
-/
def check_21f5f5333ce7_7 : Rule := ⟨.may, none, some "村（居）民委员会", .none, "通过组织村（居）民制定村规民约、居民公约，促进村（居）民文明行为，引导村（居）民合法、文明、诚信、规范开展旅游经营活动，自觉维护旅游市场秩序"⟩
theorem rule_21f5f5333ce7_7 (e : Evidence) :
    review check_21f5f5333ce7_7 e = .allowed ↔ established check_21f5f5333ce7_7 e :=
  established_iff check_21f5f5333ce7_7 e
example : tests check_21f5f5333ce7_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第二十六条（节选）　根据石刻保护的需要，可以依法将经公布为文物保护单位的石刻的保护范围内集体所有的土地征收为国有土地。
许可条件与完整事项
-/
def check_3054a57c1cae_26 : Rule := ⟨.may, some "根据石刻保护的需要", none, .none, "依法将经公布为文物保护单位的石刻的保护范围内集体所有的土地征收为国有土地"⟩
theorem rule_3054a57c1cae_26 (e : Evidence) :
    review check_3054a57c1cae_26 e = .allowed ↔ established check_3054a57c1cae_26 e :=
  established_iff check_3054a57c1cae_26 e
example : tests check_3054a57c1cae_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
