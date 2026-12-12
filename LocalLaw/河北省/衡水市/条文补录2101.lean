import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第二十九条（节选）　文物收藏单位以外的公民、法人和非法人组织可以依法收藏文物。
许可条件与完整事项
-/
def check_ccd1e62d2979_29 : Rule := ⟨.may, none, some "文物收藏单位以外的公民、法人和非法人组织", .none, "依法收藏文物"⟩
theorem rule_ccd1e62d2979_29 (e : Evidence) :
    review check_ccd1e62d2979_29 e = .allowed ↔ established check_ccd1e62d2979_29 e :=
  established_iff check_ccd1e62d2979_29 e
example : tests check_ccd1e62d2979_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第十二条（节选）　物业管理委员会、业主大会和业主委员会、建设单位、物业服务企业可以委托物业服务第三方评估机构，开展物业承接查验、物业服务费用、物业服务质量等评估活动。
许可条件与完整事项
-/
def check_56d1cfab6dd6_12 : Rule := ⟨.may, none, some "物业管理委员会、业主大会和业主委员会、建设单位、物业服务企业", .none, "委托物业服务第三方评估机构，开展物业承接查验、物业服务费用、物业服务质量等评估活动"⟩
theorem rule_56d1cfab6dd6_12 (e : Evidence) :
    review check_56d1cfab6dd6_12 e = .allowed ↔ established check_56d1cfab6dd6_12 e :=
  established_iff check_56d1cfab6dd6_12 e
example : tests check_56d1cfab6dd6_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第十六条（节选）　村民委员会、居民委员会可以制定村（居）民生态环境保护公约，并组织实施。
许可条件与完整事项
-/
def check_64c2593cbcf4_16 : Rule := ⟨.may, none, some "村民委员会、居民委员会", .none, "制定村（居）民生态环境保护公约，并组织实施"⟩
theorem rule_64c2593cbcf4_16 (e : Evidence) :
    review check_64c2593cbcf4_16 e = .allowed ↔ established check_64c2593cbcf4_16 e :=
  established_iff check_64c2593cbcf4_16 e
example : tests check_64c2593cbcf4_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
