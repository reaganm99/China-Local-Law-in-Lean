import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第九条（节选）　鼓励志愿者组织、企事业单位和公民个人参与养犬宣传教育和监督活动。
鼓励事项
-/
def check_1d38b14489e8_9 : Rule := ⟨.encourage, "", none, "志愿者组织、企事业单位和公民个人参与养犬宣传教育和监督活动"⟩
theorem rule_1d38b14489e8_9 (e : Evidence) (c : Claim) :
    review check_1d38b14489e8_9 e c = .matchesText ↔ applies check_1d38b14489e8_9 e c :=
  matches_iff check_1d38b14489e8_9 e c
example : tests check_1d38b14489e8_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第三十一条（节选）　鼓励社会捐资建设农村公共卫生厕所。
鼓励事项
-/
def check_83908b107ac3_31 : Rule := ⟨.encourage, "", none, "社会捐资建设农村公共卫生厕所"⟩
theorem rule_83908b107ac3_31 (e : Evidence) (c : Claim) :
    review check_83908b107ac3_31 e c = .matchesText ↔ applies check_83908b107ac3_31 e c :=
  matches_iff check_83908b107ac3_31 e c
example : tests check_83908b107ac3_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第八条（节选）　鼓励单位和个人捐资保护、认养古树名木。
鼓励事项
-/
def check_e692d64eda79_8 : Rule := ⟨.encourage, "", none, "单位和个人捐资保护、认养古树名木"⟩
theorem rule_e692d64eda79_8 (e : Evidence) (c : Claim) :
    review check_e692d64eda79_8 e c = .matchesText ↔ applies check_e692d64eda79_8 e c :=
  matches_iff check_e692d64eda79_8 e c
example : tests check_e692d64eda79_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第四条（节选）　鼓励投保环境污染责任保险。
鼓励事项
-/
def check_66b0fbec1776_4 : Rule := ⟨.encourage, "", none, "投保环境污染责任保险"⟩
theorem rule_66b0fbec1776_4 (e : Evidence) (c : Claim) :
    review check_66b0fbec1776_4 e c = .matchesText ↔ applies check_66b0fbec1776_4 e c :=
  matches_iff check_66b0fbec1776_4 e c
example : tests check_66b0fbec1776_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第二十八条（节选）　鼓励为他人提供力所能及的帮助。
鼓励事项
-/
def check_cc49fe915bac_28 : Rule := ⟨.encourage, "", none, "为他人提供力所能及的帮助"⟩
theorem rule_cc49fe915bac_28 (e : Evidence) (c : Claim) :
    review check_cc49fe915bac_28 e c = .matchesText ↔ applies check_cc49fe915bac_28 e c :=
  matches_iff check_cc49fe915bac_28 e c
example : tests check_cc49fe915bac_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第三十条（节选）　鼓励和支持开展全民阅读、全民健身活动。
鼓励与支持事项
-/
def check_cc49fe915bac_30 : Rule := ⟨.both, "", none, "开展全民阅读、全民健身活动"⟩
theorem rule_cc49fe915bac_30 (e : Evidence) (c : Claim) :
    review check_cc49fe915bac_30 e c = .matchesText ↔ applies check_cc49fe915bac_30 e c :=
  matches_iff check_cc49fe915bac_30 e c
example : tests check_cc49fe915bac_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第三十三条（节选）　鼓励沿街单位厕所向社会免费开放。
鼓励事项
-/
def check_cc49fe915bac_33 : Rule := ⟨.encourage, "", none, "沿街单位厕所向社会免费开放"⟩
theorem rule_cc49fe915bac_33 (e : Evidence) (c : Claim) :
    review check_cc49fe915bac_33 e c = .matchesText ↔ applies check_cc49fe915bac_33 e c :=
  matches_iff check_cc49fe915bac_33 e c
example : tests check_cc49fe915bac_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第十七条（节选）　鼓励社会力量依法设立博物馆等。
鼓励事项
-/
def check_7ab21dc29727_17 : Rule := ⟨.encourage, "", none, "社会力量依法设立博物馆等"⟩
theorem rule_7ab21dc29727_17 (e : Evidence) (c : Claim) :
    review check_7ab21dc29727_17 e c = .matchesText ↔ applies check_7ab21dc29727_17 e c :=
  matches_iff check_7ab21dc29727_17 e c
example : tests check_7ab21dc29727_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第二十九条（节选）　鼓励企业事业单位向行业协会、产业联盟等社会机构提供有加工价值、不涉及商业秘密的生产经营管理数据。
鼓励事项
-/
def check_9749cb09df81_29 : Rule := ⟨.encourage, "", none, "企业事业单位向行业协会、产业联盟等社会机构提供有加工价值、不涉及商业秘密的生产经营管理数据"⟩
theorem rule_9749cb09df81_29 (e : Evidence) (c : Claim) :
    review check_9749cb09df81_29 e c = .matchesText ↔ applies check_9749cb09df81_29 e c :=
  matches_iff check_9749cb09df81_29 e c
example : tests check_9749cb09df81_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第四十二条（节选）　鼓励居民应用防盗、烟雾及气体泄漏自动报警、紧急呼叫和智能门禁等智能家居设备。
鼓励事项
-/
def check_9749cb09df81_42 : Rule := ⟨.encourage, "", none, "居民应用防盗、烟雾及气体泄漏自动报警、紧急呼叫和智能门禁等智能家居设备"⟩
theorem rule_9749cb09df81_42 (e : Evidence) (c : Claim) :
    review check_9749cb09df81_42 e c = .matchesText ↔ applies check_9749cb09df81_42 e c :=
  matches_iff check_9749cb09df81_42 e c
example : tests check_9749cb09df81_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第六十四条（节选）　鼓励各级各部门通过购买服务和市场化运作等方式推进智慧城市项目建设。
鼓励事项
-/
def check_9749cb09df81_64 : Rule := ⟨.encourage, "", none, "各级各部门通过购买服务和市场化运作等方式推进智慧城市项目建设"⟩
theorem rule_9749cb09df81_64 (e : Evidence) (c : Claim) :
    review check_9749cb09df81_64 e c = .matchesText ↔ applies check_9749cb09df81_64 e c :=
  matches_iff check_9749cb09df81_64 e c
example : tests check_9749cb09df81_64 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第六十三条（节选）　鼓励、支持对农作物秸秆等农业废弃物进行回收和资源化利用。
鼓励与支持事项
-/
def check_037a28b8c8f0_63 : Rule := ⟨.both, "", none, "对农作物秸秆等农业废弃物进行回收和资源化利用"⟩
theorem rule_037a28b8c8f0_63 (e : Evidence) (c : Claim) :
    review check_037a28b8c8f0_63 e c = .matchesText ↔ applies check_037a28b8c8f0_63 e c :=
  matches_iff check_037a28b8c8f0_63 e c
example : tests check_037a28b8c8f0_63 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第八条（节选）　鼓励社会资本参与湿地保护、利用、修复。
鼓励事项
-/
def check_868d250f2187_8 : Rule := ⟨.encourage, "", none, "社会资本参与湿地保护、利用、修复"⟩
theorem rule_868d250f2187_8 (e : Evidence) (c : Claim) :
    review check_868d250f2187_8 e c = .matchesText ↔ applies check_868d250f2187_8 e c :=
  matches_iff check_868d250f2187_8 e c
example : tests check_868d250f2187_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第四十八条（节选）　鼓励有条件的楼栋加装电梯。
鼓励事项
-/
def check_c8b7975faa86_48 : Rule := ⟨.encourage, "", some "有条件的", "楼栋加装电梯"⟩
theorem rule_c8b7975faa86_48 (e : Evidence) (c : Claim) :
    review check_c8b7975faa86_48 e c = .matchesText ↔ applies check_c8b7975faa86_48 e c :=
  matches_iff check_c8b7975faa86_48 e c
example : tests check_c8b7975faa86_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
