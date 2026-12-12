import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第三十七条（节选）　鼓励使用在环境中可降解且无害的农膜等环保产品。
鼓励事项
-/
def check_3599a8bb4526_37 : Rule := ⟨.encourage, "", none, "使用在环境中可降解且无害的农膜等环保产品"⟩
theorem rule_3599a8bb4526_37 (e : Evidence) (c : Claim) :
    review check_3599a8bb4526_37 e c = .matchesText ↔ applies check_3599a8bb4526_37 e c :=
  matches_iff check_3599a8bb4526_37 e c
example : tests check_3599a8bb4526_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第十八条（节选）　鼓励单位和个人将收藏的客家文化资料、实物捐赠或者出借给政府设立的收藏、研究等文化机构。
鼓励事项
-/
def check_c731c0733e39_18 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的客家文化资料、实物捐赠或者出借给政府设立的收藏、研究等文化机构"⟩
theorem rule_c731c0733e39_18 (e : Evidence) (c : Claim) :
    review check_c731c0733e39_18 e c = .matchesText ↔ applies check_c731c0733e39_18 e c :=
  matches_iff check_c731c0733e39_18 e c
example : tests check_c731c0733e39_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第十九条（节选）　支持推动列入保护名录对象的传承与发展。
支持事项
-/
def check_c731c0733e39_19 : Rule := ⟨.support, "", none, "推动列入保护名录对象的传承与发展"⟩
theorem rule_c731c0733e39_19 (e : Evidence) (c : Claim) :
    review check_c731c0733e39_19 e c = .matchesText ↔ applies check_c731c0733e39_19 e c :=
  matches_iff check_c731c0733e39_19 e c
example : tests check_c731c0733e39_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第二十一条（节选）　鼓励将列入保护名录的传统技艺研习列入相关职业教育专业方向。
鼓励事项
-/
def check_c731c0733e39_21 : Rule := ⟨.encourage, "", none, "将列入保护名录的传统技艺研习列入相关职业教育专业方向"⟩
theorem rule_c731c0733e39_21 (e : Evidence) (c : Claim) :
    review check_c731c0733e39_21 e c = .matchesText ↔ applies check_c731c0733e39_21 e c :=
  matches_iff check_c731c0733e39_21 e c
example : tests check_c731c0733e39_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第二十三条（节选）　鼓励单位和个人对具有重要价值的客家文化原始文献、典籍、资料进行整理、翻译、出版和推介。
鼓励事项
-/
def check_c731c0733e39_23 : Rule := ⟨.encourage, "", none, "单位和个人对具有重要价值的客家文化原始文献、典籍、资料进行整理、翻译、出版和推介"⟩
theorem rule_c731c0733e39_23 (e : Evidence) (c : Claim) :
    review check_c731c0733e39_23 e c = .matchesText ↔ applies check_c731c0733e39_23 e c :=
  matches_iff check_c731c0733e39_23 e c
example : tests check_c731c0733e39_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第二十五条（节选）　鼓励列入保护名录的非物质文化遗产代表性项目的保护单位、传习机构与学校开展客家文化保护传承合作。
鼓励事项
-/
def check_c731c0733e39_25 : Rule := ⟨.encourage, "", none, "列入保护名录的非物质文化遗产代表性项目的保护单位、传习机构与学校开展客家文化保护传承合作"⟩
theorem rule_c731c0733e39_25 (e : Evidence) (c : Claim) :
    review check_c731c0733e39_25 e c = .matchesText ↔ applies check_c731c0733e39_25 e c :=
  matches_iff check_c731c0733e39_25 e c
example : tests check_c731c0733e39_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第二十八条（节选）　鼓励机场、车站、旅游码头以及其他具备条件的公共场所设置宣传、展示客家文化的宣传牌、宣传栏和电子屏。
鼓励事项
-/
def check_c731c0733e39_28 : Rule := ⟨.encourage, "", none, "机场、车站、旅游码头以及其他具备条件的公共场所设置宣传、展示客家文化的宣传牌、宣传栏和电子屏"⟩
theorem rule_c731c0733e39_28 (e : Evidence) (c : Claim) :
    review check_c731c0733e39_28 e c = .matchesText ↔ applies check_c731c0733e39_28 e c :=
  matches_iff check_c731c0733e39_28 e c
example : tests check_c731c0733e39_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第三十四条（节选）　支持引进港澳台地区客家文化研究、创作、表演、传统技艺、文化服务等方面的人才。
支持事项
-/
def check_c731c0733e39_34 : Rule := ⟨.support, "", none, "引进港澳台地区客家文化研究、创作、表演、传统技艺、文化服务等方面的人才"⟩
theorem rule_c731c0733e39_34 (e : Evidence) (c : Claim) :
    review check_c731c0733e39_34 e c = .matchesText ↔ applies check_c731c0733e39_34 e c :=
  matches_iff check_c731c0733e39_34 e c
example : tests check_c731c0733e39_34 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第二十二条（节选）　鼓励、支持公民依法开展志愿服务活动。
鼓励与支持事项
-/
def check_6e514d429798_22 : Rule := ⟨.both, "", none, "公民依法开展志愿服务活动"⟩
theorem rule_6e514d429798_22 (e : Evidence) (c : Claim) :
    review check_6e514d429798_22 e c = .matchesText ↔ applies check_6e514d429798_22 e c :=
  matches_iff check_6e514d429798_22 e c
example : tests check_6e514d429798_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第二十八条（节选）　鼓励公民依法开展文明行为宣传和不文明行为劝导等活动。
鼓励事项
-/
def check_6e514d429798_28 : Rule := ⟨.encourage, "", none, "公民依法开展文明行为宣传和不文明行为劝导等活动"⟩
theorem rule_6e514d429798_28 (e : Evidence) (c : Claim) :
    review check_6e514d429798_28 e c = .matchesText ↔ applies check_6e514d429798_28 e c :=
  matches_iff check_6e514d429798_28 e c
example : tests check_6e514d429798_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第三十二条（节选）　鼓励大型企业建立与生产经营相适应的应急物资储备和紧急生产调度机制。
鼓励事项
-/
def check_26d719a891ec_32 : Rule := ⟨.encourage, "", none, "大型企业建立与生产经营相适应的应急物资储备和紧急生产调度机制"⟩
theorem rule_26d719a891ec_32 (e : Evidence) (c : Claim) :
    review check_26d719a891ec_32 e c = .matchesText ↔ applies check_26d719a891ec_32 e c :=
  matches_iff check_26d719a891ec_32 e c
example : tests check_26d719a891ec_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第六条（节选）　鼓励、支持单位和个人参与汀江流域生态环境保护和修复、资源合理利用、促进绿色发展的活动。
鼓励与支持事项
-/
def check_e2176cbef33e_6 : Rule := ⟨.both, "", none, "单位和个人参与汀江流域生态环境保护和修复、资源合理利用、促进绿色发展的活动"⟩
theorem rule_e2176cbef33e_6 (e : Evidence) (c : Claim) :
    review check_e2176cbef33e_6 e c = .matchesText ↔ applies check_e2176cbef33e_6 e c :=
  matches_iff check_e2176cbef33e_6 e c
example : tests check_e2176cbef33e_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第十二条（节选）　鼓励电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合强制性国家标准的电动自行车。
鼓励事项
-/
def check_0d4b833aeb67_12 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合强制性国家标准的电动自行车"⟩
theorem rule_0d4b833aeb67_12 (e : Evidence) (c : Claim) :
    review check_0d4b833aeb67_12 e c = .matchesText ↔ applies check_0d4b833aeb67_12 e c :=
  matches_iff check_0d4b833aeb67_12 e c
example : tests check_0d4b833aeb67_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第二十条（节选）　鼓励企业事业单位、社会组织、个人等社会力量参与电动自行车集中停放、充电场所建设及运营。
鼓励事项
-/
def check_0d4b833aeb67_20 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织、个人等社会力量参与电动自行车集中停放、充电场所建设及运营"⟩
theorem rule_0d4b833aeb67_20 (e : Evidence) (c : Claim) :
    review check_0d4b833aeb67_20 e c = .matchesText ↔ applies check_0d4b833aeb67_20 e c :=
  matches_iff check_0d4b833aeb67_20 e c
example : tests check_0d4b833aeb67_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第二十八条（节选）　鼓励电动自行车停放充电场所产权人或者管理人投保火灾公众责任保险以及财产火灾保险。
鼓励事项
-/
def check_0d4b833aeb67_28 : Rule := ⟨.encourage, "", none, "电动自行车停放充电场所产权人或者管理人投保火灾公众责任保险以及财产火灾保险"⟩
theorem rule_0d4b833aeb67_28 (e : Evidence) (c : Claim) :
    review check_0d4b833aeb67_28 e c = .matchesText ↔ applies check_0d4b833aeb67_28 e c :=
  matches_iff check_0d4b833aeb67_28 e c
example : tests check_0d4b833aeb67_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第二十八条（节选）　鼓励单位和个人将收藏的红色文化资料、实物捐赠或者出借给政府设立的收藏、研究等文化机构。
鼓励事项
-/
def check_099bab24fe28_28 : Rule := ⟨.encourage, "", none, "单位和个人将收藏的红色文化资料、实物捐赠或者出借给政府设立的收藏、研究等文化机构"⟩
theorem rule_099bab24fe28_28 (e : Evidence) (c : Claim) :
    review check_099bab24fe28_28 e c = .matchesText ↔ applies check_099bab24fe28_28 e c :=
  matches_iff check_099bab24fe28_28 e c
example : tests check_099bab24fe28_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第二十九条（节选）　鼓励对红色文化遗存进行合理利用。
鼓励事项
-/
def check_099bab24fe28_29 : Rule := ⟨.encourage, "", none, "对红色文化遗存进行合理利用"⟩
theorem rule_099bab24fe28_29 (e : Evidence) (c : Claim) :
    review check_099bab24fe28_29 e c = .matchesText ↔ applies check_099bab24fe28_29 e c :=
  matches_iff check_099bab24fe28_29 e c
example : tests check_099bab24fe28_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第三十一条（节选）　鼓励社会各界开展与红色文化遗存有关的理论和应用研究。
鼓励事项
-/
def check_099bab24fe28_31 : Rule := ⟨.encourage, "", none, "社会各界开展与红色文化遗存有关的理论和应用研究"⟩
theorem rule_099bab24fe28_31 (e : Evidence) (c : Claim) :
    review check_099bab24fe28_31 e c = .matchesText ↔ applies check_099bab24fe28_31 e c :=
  matches_iff check_099bab24fe28_31 e c
example : tests check_099bab24fe28_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
