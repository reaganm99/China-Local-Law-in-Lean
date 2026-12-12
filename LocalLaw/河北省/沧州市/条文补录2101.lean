import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_97292c2c5e99_8 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_97292c2c5e99_8 (e : Evidence) :
    review check_97292c2c5e99_8 e = .allowed ↔ established check_97292c2c5e99_8 e :=
  established_iff check_97292c2c5e99_8 e
example : tests check_97292c2c5e99_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第三十条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_97292c2c5e99_30 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_97292c2c5e99_30 (e : Evidence) :
    review check_97292c2c5e99_30 e = .allowed ↔ established check_97292c2c5e99_30 e :=
  established_iff check_97292c2c5e99_30 e
example : tests check_97292c2c5e99_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第三十七条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_97292c2c5e99_37 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_97292c2c5e99_37 (e : Evidence) :
    review check_97292c2c5e99_37 e = .allowed ↔ established check_97292c2c5e99_37 e :=
  established_iff check_97292c2c5e99_37 e
example : tests check_97292c2c5e99_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第九条（节选）　建设单位可以书面约定施工单位为施工现场建筑垃圾处置责任单位，并约定施工单位在施工现场对建筑垃圾管理的具体要求和相关措施；
许可条件与完整事项
-/
def check_449bf207f876_9 : Rule := ⟨.may, none, some "建设单位", .none, "书面约定施工单位为施工现场建筑垃圾处置责任单位，并约定施工单位在施工现场对建筑垃圾管理的具体要求和相关措施"⟩
theorem rule_449bf207f876_9 (e : Evidence) :
    review check_449bf207f876_9 e = .allowed ↔ established check_449bf207f876_9 e :=
  established_iff check_449bf207f876_9 e
example : tests check_449bf207f876_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
