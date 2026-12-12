import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第二十九条（节选）　根据生态环境和世界遗产保护的需要，可以对经营的商品、服务项目以及使用的燃料、包装物等作出限制性规定。
许可条件与完整事项
-/
def check_97f6520b1cbd_29 : Rule := ⟨.may, some "根据生态环境和世界遗产保护的需要", none, .none, "对经营的商品、服务项目以及使用的燃料、包装物等作出限制性规定"⟩
theorem rule_97f6520b1cbd_29 (e : Evidence) :
    review check_97f6520b1cbd_29 e = .allowed ↔ established check_97f6520b1cbd_29 e :=
  established_iff check_97f6520b1cbd_29 e
example : tests check_97f6520b1cbd_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第三十八条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和市人民代表大会代表列席会议，发表意见。
许可条件与完整事项
-/
def check_30daabc5cd8f_38 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和市人民代表大会代表列席会议，发表意见"⟩
theorem rule_30daabc5cd8f_38 (e : Evidence) :
    review check_30daabc5cd8f_38 e = .allowed ↔ established check_30daabc5cd8f_38 e :=
  established_iff check_30daabc5cd8f_38 e
example : tests check_30daabc5cd8f_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第九条（节选）　城市管理行政执法部门可以与市政公用服务单位和建设工程施工单位通过签订协议等形式建立行政执法协助机制，制定制止违法建设的具体措施。
许可条件与完整事项
-/
def check_2aaf9b5d74ea_9 : Rule := ⟨.may, none, some "城市管理行政执法部门", .none, "与市政公用服务单位和建设工程施工单位通过签订协议等形式建立行政执法协助机制，制定制止违法建设的具体措施"⟩
theorem rule_2aaf9b5d74ea_9 (e : Evidence) :
    review check_2aaf9b5d74ea_9 e = .allowed ↔ established check_2aaf9b5d74ea_9 e :=
  established_iff check_2aaf9b5d74ea_9 e
example : tests check_2aaf9b5d74ea_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第三十三条（节选）　根据生态环境和世界遗产保护的需要，可以对经营的商品、服务项目以及使用的燃料、包装物等作出限制性规定。
许可条件与完整事项
-/
def check_6ddf28d3f5e0_33 : Rule := ⟨.may, some "根据生态环境和世界遗产保护的需要", none, .none, "对经营的商品、服务项目以及使用的燃料、包装物等作出限制性规定"⟩
theorem rule_6ddf28d3f5e0_33 (e : Evidence) :
    review check_6ddf28d3f5e0_33 e = .allowed ↔ established check_6ddf28d3f5e0_33 e :=
  established_iff check_6ddf28d3f5e0_33 e
example : tests check_6ddf28d3f5e0_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
