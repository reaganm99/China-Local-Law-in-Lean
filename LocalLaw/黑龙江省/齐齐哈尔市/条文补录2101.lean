import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第二十条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_10332f7df3b4_20 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_10332f7df3b4_20 (e : Evidence) :
    review check_10332f7df3b4_20 e = .allowed ↔ established check_10332f7df3b4_20 e :=
  established_iff check_10332f7df3b4_20 e
example : tests check_10332f7df3b4_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第二十九条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_10332f7df3b4_29 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_10332f7df3b4_29 (e : Evidence) :
    review check_10332f7df3b4_29 e = .allowed ↔ established check_10332f7df3b4_29 e :=
  established_iff check_10332f7df3b4_29 e
example : tests check_10332f7df3b4_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第三十一条（节选）　常务委员会组成人员可以对法规草案有关内容开展调查研究，准备审议意见。
许可条件与完整事项
-/
def check_10332f7df3b4_31 : Rule := ⟨.may, none, some "常务委员会组成人员", .none, "对法规草案有关内容开展调查研究，准备审议意见"⟩
theorem rule_10332f7df3b4_31 (e : Evidence) :
    review check_10332f7df3b4_31 e = .allowed ↔ established check_10332f7df3b4_31 e :=
  established_iff check_10332f7df3b4_31 e
example : tests check_10332f7df3b4_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第六条（节选）　遇有特殊需要，可以临时召集会议。
许可条件与完整事项
-/
def check_1d64eb3027bf_6 : Rule := ⟨.may, some "遇有特殊需要", none, .none, "临时召集会议"⟩
theorem rule_1d64eb3027bf_6 (e : Evidence) :
    review check_1d64eb3027bf_6 e = .allowed ↔ established check_1d64eb3027bf_6 e :=
  established_iff check_1d64eb3027bf_6 e
example : tests check_1d64eb3027bf_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第二十四条（节选）　常务委员会全体会议听取报告后，可以由分组会议、联组会议进行审议。
许可条件与完整事项
-/
def check_1d64eb3027bf_24 : Rule := ⟨.may, some "常务委员会全体会议听取报告后", none, .none, "由分组会议、联组会议进行审议"⟩
theorem rule_1d64eb3027bf_24 (e : Evidence) :
    review check_1d64eb3027bf_24 e = .allowed ↔ established check_1d64eb3027bf_24 e :=
  established_iff check_1d64eb3027bf_24 e
example : tests check_1d64eb3027bf_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第二十四条（节选）　各级人民政府可以采取购买服务等方式，引导社会力量参与公益性农业技术推广服务。
许可条件与方式
-/
def check_d819d76c342a_24 : Rule := ⟨.may, none, some "各级人民政府", .method "采取购买服务等方式", "引导社会力量参与公益性农业技术推广服务"⟩
theorem rule_d819d76c342a_24 (e : Evidence) :
    review check_d819d76c342a_24 e = .allowed ↔ established check_d819d76c342a_24 e :=
  established_iff check_d819d76c342a_24 e
example : tests check_d819d76c342a_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第十二条（节选）　城乡规划行政主管部门可以组织编制沿江、沿湖等重要景观地段，历史文化街区、城市广场、商业文化中心以及重要交通枢纽周边的城市设计，纳入各层次城乡规划。
许可条件与完整事项
-/
def check_50564963874a_12 : Rule := ⟨.may, none, some "城乡规划行政主管部门", .none, "组织编制沿江、沿湖等重要景观地段，历史文化街区、城市广场、商业文化中心以及重要交通枢纽周边的城市设计，纳入各层次城乡规划"⟩
theorem rule_50564963874a_12 (e : Evidence) :
    review check_50564963874a_12 e = .allowed ↔ established check_50564963874a_12 e :=
  established_iff check_50564963874a_12 e
example : tests check_50564963874a_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
