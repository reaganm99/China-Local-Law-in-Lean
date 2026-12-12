import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第四十三条（节选）　鼓励业主大会、业主委员会或者物业管理委员会根据物业服务信用分级分类情况选聘物业服务人。
鼓励事项
-/
def check_6e1c84881818_43 : Rule := ⟨.encourage, "", none, "业主大会、业主委员会或者物业管理委员会根据物业服务信用分级分类情况选聘物业服务人"⟩
theorem rule_6e1c84881818_43 (e : Evidence) (c : Claim) :
    review check_6e1c84881818_43 e c = .matchesText ↔ applies check_6e1c84881818_43 e c :=
  matches_iff check_6e1c84881818_43 e c
example : tests check_6e1c84881818_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第十五条（节选）　鼓励组建或者引入专业化供水单位对本行政区域内农村供水工程实行统一经营管理。
鼓励事项
-/
def check_30ee02ec2b22_15 : Rule := ⟨.encourage, "", none, "组建或者引入专业化供水单位对本行政区域内农村供水工程实行统一经营管理"⟩
theorem rule_30ee02ec2b22_15 (e : Evidence) (c : Claim) :
    review check_30ee02ec2b22_15 e c = .matchesText ↔ applies check_30ee02ec2b22_15 e c :=
  matches_iff check_30ee02ec2b22_15 e c
example : tests check_30ee02ec2b22_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第三十一条（节选）　鼓励生产、销售、使用节能和新能源机动车。
鼓励事项
-/
def check_dec71b6852e1_31 : Rule := ⟨.encourage, "", none, "生产、销售、使用节能和新能源机动车"⟩
theorem rule_dec71b6852e1_31 (e : Evidence) (c : Claim) :
    review check_dec71b6852e1_31 e c = .matchesText ↔ applies check_dec71b6852e1_31 e c :=
  matches_iff check_dec71b6852e1_31 e c
example : tests check_dec71b6852e1_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第四条（节选）　鼓励单位和个人将收藏的与张骞墓有关的文物和资料捐赠或者出借给张骞墓保护管理机构展示和研究。
鼓励事项
-/
def check_cdf153830a86_4 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的与张骞墓有关的文物和资料捐赠或者出借给张骞墓保护管理机构展示和研究"⟩
theorem rule_cdf153830a86_4 (e : Evidence) (c : Claim) :
    review check_cdf153830a86_4 e c = .matchesText ↔ applies check_cdf153830a86_4 e c :=
  matches_iff check_cdf153830a86_4 e c
example : tests check_cdf153830a86_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第七条（节选）　鼓励单位和个人通过投入资金、技术、劳动力、智力成果等方式参与文明行为促进工作。
鼓励事项
-/
def check_a28afd057b94_7 : Rule := ⟨.encourage, "", none, "单位和个人通过投入资金、技术、劳动力、智力成果等方式参与文明行为促进工作"⟩
theorem rule_a28afd057b94_7 (e : Evidence) (c : Claim) :
    review check_a28afd057b94_7 e c = .matchesText ↔ applies check_a28afd057b94_7 e c :=
  matches_iff check_a28afd057b94_7 e c
example : tests check_a28afd057b94_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第二十一条（节选）　鼓励开展文明单位、文明校园、文明村镇、文明社区、文明家庭等群众性精神文明创建活动。
鼓励事项
-/
def check_a28afd057b94_21 : Rule := ⟨.encourage, "", none, "开展文明单位、文明校园、文明村镇、文明社区、文明家庭等群众性精神文明创建活动"⟩
theorem rule_a28afd057b94_21 (e : Evidence) (c : Claim) :
    review check_a28afd057b94_21 e c = .matchesText ↔ applies check_a28afd057b94_21 e c :=
  matches_iff check_a28afd057b94_21 e c
example : tests check_a28afd057b94_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第二十四条（节选）　鼓励、支持国家机关、企业事业单位和其他组织通过设置文明行为宣传栏、荣誉墙、提示牌、不文明行为曝光栏等方式参与文明行为宣传。
鼓励与支持事项
-/
def check_a28afd057b94_24 : Rule := ⟨.both, "", none, "国家机关、企业事业单位和其他组织通过设置文明行为宣传栏、荣誉墙、提示牌、不文明行为曝光栏等方式参与文明行为宣传"⟩
theorem rule_a28afd057b94_24 (e : Evidence) (c : Claim) :
    review check_a28afd057b94_24 e c = .matchesText ↔ applies check_a28afd057b94_24 e c :=
  matches_iff check_a28afd057b94_24 e c
example : tests check_a28afd057b94_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第十五条（节选）　鼓励利用广场、公园、绿地等公共设施地下空间建设停车场。
鼓励事项
-/
def check_81c89f070323_15 : Rule := ⟨.encourage, "", none, "利用广场、公园、绿地等公共设施地下空间建设停车场"⟩
theorem rule_81c89f070323_15 (e : Evidence) (c : Claim) :
    review check_81c89f070323_15 e c = .matchesText ↔ applies check_81c89f070323_15 e c :=
  matches_iff check_81c89f070323_15 e c
example : tests check_81c89f070323_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第二十七条（节选）　鼓励国家机关、社会团体以及其他公益、公用企事业单位为前来办理业务的人员免费提供停放车辆服务。
鼓励事项
-/
def check_81c89f070323_27 : Rule := ⟨.encourage, "", none, "国家机关、社会团体以及其他公益、公用企事业单位为前来办理业务的人员免费提供停放车辆服务"⟩
theorem rule_81c89f070323_27 (e : Evidence) (c : Claim) :
    review check_81c89f070323_27 e c = .matchesText ↔ applies check_81c89f070323_27 e c :=
  matches_iff check_81c89f070323_27 e c
example : tests check_81c89f070323_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第八条（节选）　鼓励企业、社会组织和个人对汉江流域水质保护事业投资、捐赠。
鼓励事项
-/
def check_119ab8d99c60_8 : Rule := ⟨.encourage, "", none, "企业、社会组织和个人对汉江流域水质保护事业投资、捐赠"⟩
theorem rule_119ab8d99c60_8 (e : Evidence) (c : Claim) :
    review check_119ab8d99c60_8 e c = .matchesText ↔ applies check_119ab8d99c60_8 e c :=
  matches_iff check_119ab8d99c60_8 e c
example : tests check_119ab8d99c60_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第四十一条（节选）　鼓励县（区）之间建立生态保护补偿机制。
鼓励事项
-/
def check_119ab8d99c60_41 : Rule := ⟨.encourage, "", none, "县（区）之间建立生态保护补偿机制"⟩
theorem rule_119ab8d99c60_41 (e : Evidence) (c : Claim) :
    review check_119ab8d99c60_41 e c = .matchesText ↔ applies check_119ab8d99c60_41 e c :=
  matches_iff check_119ab8d99c60_41 e c
example : tests check_119ab8d99c60_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第八条（节选）　鼓励电动车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动车和不符合强制性国家标准的电动车。
鼓励事项
-/
def check_9a52990f049d_8 : Rule := ⟨.encourage, "", none, "电动车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动车和不符合强制性国家标准的电动车"⟩
theorem rule_9a52990f049d_8 (e : Evidence) (c : Claim) :
    review check_9a52990f049d_8 e c = .matchesText ↔ applies check_9a52990f049d_8 e c :=
  matches_iff check_9a52990f049d_8 e c
example : tests check_9a52990f049d_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第二十三条（节选）　鼓励电动车所有人投保第三者责任险、人身意外伤害险等相关保险。
鼓励事项
-/
def check_9a52990f049d_23 : Rule := ⟨.encourage, "", none, "电动车所有人投保第三者责任险、人身意外伤害险等相关保险"⟩
theorem rule_9a52990f049d_23 (e : Evidence) (c : Claim) :
    review check_9a52990f049d_23 e c = .matchesText ↔ applies check_9a52990f049d_23 e c :=
  matches_iff check_9a52990f049d_23 e c
example : tests check_9a52990f049d_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第十条（节选）　鼓励公民、法人和其他组织向市、县（区）文化主管部门提供陕南民歌资源信息。
鼓励事项
-/
def check_9d6f774e93e3_10 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向市、县（区）文化主管部门提供陕南民歌资源信息"⟩
theorem rule_9d6f774e93e3_10 (e : Evidence) (c : Claim) :
    review check_9d6f774e93e3_10 e c = .matchesText ↔ applies check_9d6f774e93e3_10 e c :=
  matches_iff check_9d6f774e93e3_10 e c
example : tests check_9d6f774e93e3_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
