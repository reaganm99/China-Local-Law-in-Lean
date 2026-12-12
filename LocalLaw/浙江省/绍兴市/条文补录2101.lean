import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第三十四条（节选）　越城区人民政府可以根据相关保护规划以及历史文化街区和历史地段的特征，按照业态特色化、差异化要求提出相关历史文化街区和历史地段改造利用方案，经专家评审、社会公示、市历史文化名城保护委员会研究，报市人民政府批准后组织实施。
许可条件与完整事项
-/
def check_d94837381a7b_34 : Rule := ⟨.may, none, some "越城区人民政府", .none, "根据相关保护规划以及历史文化街区和历史地段的特征，按照业态特色化、差异化要求提出相关历史文化街区和历史地段改造利用方案，经专家评审、社会公示、市历史文化名城保护委员会研究，报市人民政府批准后组织实施"⟩
theorem rule_d94837381a7b_34 (e : Evidence) :
    review check_d94837381a7b_34 e = .allowed ↔ established check_d94837381a7b_34 e :=
  established_iff check_d94837381a7b_34 e
example : tests check_d94837381a7b_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第二十六条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_1d643f0b43b8_26 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_1d643f0b43b8_26 (e : Evidence) :
    review check_1d643f0b43b8_26 e = .allowed ↔ established check_1d643f0b43b8_26 e :=
  established_iff check_1d643f0b43b8_26 e
example : tests check_1d643f0b43b8_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第四十二条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前，可以将该法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见。
许可条件与完整事项
-/
def check_1d643f0b43b8_42 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前", none, .none, "将该法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_1d643f0b43b8_42 (e : Evidence) :
    review check_1d643f0b43b8_42 e = .allowed ↔ established check_1d643f0b43b8_42 e :=
  established_iff check_1d643f0b43b8_42 e
example : tests check_1d643f0b43b8_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第九条（节选）　建设单位可以在城市轨道交通建设项目可行性研究阶段，依法对建设项目的安全生产条件、安全风险及其对周边环境影响进行论证和安全预评价。
许可条件与完整事项
-/
def check_1cd8e404c84f_9 : Rule := ⟨.may, none, some "建设单位", .none, "在城市轨道交通建设项目可行性研究阶段，依法对建设项目的安全生产条件、安全风险及其对周边环境影响进行论证和安全预评价"⟩
theorem rule_1cd8e404c84f_9 (e : Evidence) :
    review check_1cd8e404c84f_9 e = .allowed ↔ established check_1cd8e404c84f_9 e :=
  established_iff check_1cd8e404c84f_9 e
example : tests check_1cd8e404c84f_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第十八条（节选）　根据村庄规划或村庄设计要求，可以增加建筑风格、外观形象和色彩等内容。
许可条件与完整事项
-/
def check_bdb1d17e94fa_18 : Rule := ⟨.may, some "根据村庄规划或村庄设计要求", none, .none, "增加建筑风格、外观形象和色彩等内容"⟩
theorem rule_bdb1d17e94fa_18 (e : Evidence) :
    review check_bdb1d17e94fa_18 e = .allowed ↔ established check_bdb1d17e94fa_18 e :=
  established_iff check_bdb1d17e94fa_18 e
example : tests check_bdb1d17e94fa_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第二十四条（节选）　街道办事处、乡镇人民政府可以建立统一会计委托代理制度，加强对共有收益的收支、保值增值以及业主委员会运行经费使用的监管。
许可条件与完整事项
-/
def check_c234ef54cf3c_24 : Rule := ⟨.may, none, some "街道办事处、乡镇人民政府", .none, "建立统一会计委托代理制度，加强对共有收益的收支、保值增值以及业主委员会运行经费使用的监管"⟩
theorem rule_c234ef54cf3c_24 (e : Evidence) :
    review check_c234ef54cf3c_24 e = .allowed ↔ established check_c234ef54cf3c_24 e :=
  established_iff check_c234ef54cf3c_24 e
example : tests check_c234ef54cf3c_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
