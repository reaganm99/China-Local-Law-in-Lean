import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第十七条（节选）　有关专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_098a6b3f1848_17 : Rule := ⟨.may, some "有关专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_098a6b3f1848_17 (e : Evidence) :
    review check_098a6b3f1848_17 e = .allowed ↔ established check_098a6b3f1848_17 e :=
  established_iff check_098a6b3f1848_17 e
example : tests check_098a6b3f1848_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第二十五条（节选）　有关单位可以聘请文明行为劝导员，协助做好公共文明行为的宣传、引导和不文明行为的劝阻、制止等工作。
许可条件与完整事项
-/
def check_1ad5a704dfeb_25 : Rule := ⟨.may, none, some "有关单位", .none, "聘请文明行为劝导员，协助做好公共文明行为的宣传、引导和不文明行为的劝阻、制止等工作"⟩
theorem rule_1ad5a704dfeb_25 (e : Evidence) :
    review check_1ad5a704dfeb_25 e = .allowed ↔ established check_1ad5a704dfeb_25 e :=
  established_iff check_1ad5a704dfeb_25 e
example : tests check_1ad5a704dfeb_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第八条（节选）　居（村）民委员会、业主委员会可以召集居（村）民会议和业主大会，就养犬管理事项依法制定公约，并监督实施。
许可条件与完整事项
-/
def check_09e3fa417a65_8 : Rule := ⟨.may, none, some "居（村）民委员会、业主委员会", .none, "召集居（村）民会议和业主大会，就养犬管理事项依法制定公约，并监督实施"⟩
theorem rule_09e3fa417a65_8 (e : Evidence) :
    review check_09e3fa417a65_8 e = .allowed ↔ established check_09e3fa417a65_8 e :=
  established_iff check_09e3fa417a65_8 e
example : tests check_09e3fa417a65_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第三十二条（节选）　原住居民可以依据名城保护规划、历史文化街区保护规划和保护要求在原址居住，从事地方特色产业的生产经营等相关活动，促进名城原有社会形态、生活方式的延续传承。
许可条件与完整事项
-/
def check_f75aaeb10db0_32 : Rule := ⟨.may, none, some "原住居民", .none, "依据名城保护规划、历史文化街区保护规划和保护要求在原址居住，从事地方特色产业的生产经营等相关活动，促进名城原有社会形态、生活方式的延续传承"⟩
theorem rule_f75aaeb10db0_32 (e : Evidence) :
    review check_f75aaeb10db0_32 e = .allowed ↔ established check_f75aaeb10db0_32 e :=
  established_iff check_f75aaeb10db0_32 e
example : tests check_f75aaeb10db0_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
