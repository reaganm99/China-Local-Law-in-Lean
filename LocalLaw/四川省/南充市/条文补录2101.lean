import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第四十八条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和市人民代表大会代表列席会议，发表意见。
许可条件与完整事项
-/
def check_d463517bf8b4_48 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和市人民代表大会代表列席会议，发表意见"⟩
theorem rule_d463517bf8b4_48 (e : Evidence) :
    review check_d463517bf8b4_48 e = .allowed ↔ established check_d463517bf8b4_48 e :=
  established_iff check_d463517bf8b4_48 e
example : tests check_d463517bf8b4_48 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第三十二条（节选）　市、县（市、区）人民政府文化行政主管部门可以通过戏剧节、文化演出、艺术研讨、对外交流等方式，支持传统地方戏剧开展交流活动，促进传统地方戏剧传播与发展。
许可条件与方式
-/
def check_4b4f180cab7f_32 : Rule := ⟨.may, none, some "市、县（市、区）人民政府文化行政主管部门", .method "通过戏剧节、文化演出、艺术研讨、对外交流等方式", "支持传统地方戏剧开展交流活动，促进传统地方戏剧传播与发展"⟩
theorem rule_4b4f180cab7f_32 (e : Evidence) :
    review check_4b4f180cab7f_32 e = .allowed ↔ established check_4b4f180cab7f_32 e :=
  established_iff check_4b4f180cab7f_32 e
example : tests check_4b4f180cab7f_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其有关部门可以依法通过购买服务、公开招募等方式，组建文明行为劝导队伍，开展劝导活动。
许可条件与完整事项
-/
def check_8d200477b451_31 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其有关部门", .none, "依法通过购买服务、公开招募等方式，组建文明行为劝导队伍，开展劝导活动"⟩
theorem rule_8d200477b451_31 (e : Evidence) :
    review check_8d200477b451_31 e = .allowed ↔ established check_8d200477b451_31 e :=
  established_iff check_8d200477b451_31 e
example : tests check_8d200477b451_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第三十六条（节选）　县（市、区）人民政府城市管理主管部门可以向社会公开选聘生活垃圾分类管理社会监督员，参与生活垃圾分类全过程管理的监督工作。
许可条件与完整事项
-/
def check_5c8363c90964_36 : Rule := ⟨.may, none, some "县（市、区）人民政府城市管理主管部门", .none, "向社会公开选聘生活垃圾分类管理社会监督员，参与生活垃圾分类全过程管理的监督工作"⟩
theorem rule_5c8363c90964_36 (e : Evidence) :
    review check_5c8363c90964_36 e = .allowed ↔ established check_5c8363c90964_36 e :=
  established_iff check_5c8363c90964_36 e
example : tests check_5c8363c90964_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
