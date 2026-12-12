import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第十二条（节选）　鼓励快递业与农业、工业、商贸等行业建立协同发展机制。
鼓励事项
-/
def check_8b7e3df0e11c_12 : Rule := ⟨.encourage, "", none, "快递业与农业、工业、商贸等行业建立协同发展机制"⟩
theorem rule_8b7e3df0e11c_12 (e : Evidence) (c : Claim) :
    review check_8b7e3df0e11c_12 e c = .matchesText ↔ applies check_8b7e3df0e11c_12 e c :=
  matches_iff check_8b7e3df0e11c_12 e c
example : tests check_8b7e3df0e11c_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第二十条（节选）　鼓励国家机关、企事业单位、社会组织所属的体育健身设施、停车场、厕所向公众开放；
鼓励事项
-/
def check_29ecb65061d1_20 : Rule := ⟨.encourage, "", none, "国家机关、企事业单位、社会组织所属的体育健身设施、停车场、厕所向公众开放"⟩
theorem rule_29ecb65061d1_20 (e : Evidence) (c : Claim) :
    review check_29ecb65061d1_20 e c = .matchesText ↔ applies check_29ecb65061d1_20 e c :=
  matches_iff check_29ecb65061d1_20 e c
example : tests check_29ecb65061d1_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第八条（节选）　鼓励和支持社会资本参与河道和水库的保护和治理活动。
鼓励与支持事项
-/
def check_2d43a677dec4_8 : Rule := ⟨.both, "", none, "社会资本参与河道和水库的保护和治理活动"⟩
theorem rule_2d43a677dec4_8 (e : Evidence) (c : Claim) :
    review check_2d43a677dec4_8 e c = .matchesText ↔ applies check_2d43a677dec4_8 e c :=
  matches_iff check_2d43a677dec4_8 e c
example : tests check_2d43a677dec4_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第四十一条（节选）　鼓励河道采砂现场监管实行监理制。
鼓励事项
-/
def check_2d43a677dec4_41 : Rule := ⟨.encourage, "", none, "河道采砂现场监管实行监理制"⟩
theorem rule_2d43a677dec4_41 (e : Evidence) (c : Claim) :
    review check_2d43a677dec4_41 e c = .matchesText ↔ applies check_2d43a677dec4_41 e c :=
  matches_iff check_2d43a677dec4_41 e c
example : tests check_2d43a677dec4_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第十条（节选）　支持、鼓励物业服务人加入行业协会。
鼓励与支持事项
-/
def check_499e39475d2a_10 : Rule := ⟨.both, "", none, "物业服务人加入行业协会"⟩
theorem rule_499e39475d2a_10 (e : Evidence) (c : Claim) :
    review check_499e39475d2a_10 e c = .matchesText ↔ applies check_499e39475d2a_10 e c :=
  matches_iff check_499e39475d2a_10 e c
example : tests check_499e39475d2a_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第二十九条（节选）　鼓励支持原住居民从事具有当地特色的传统手工业、特色产品的生产经营和非物质文化遗产传承利用等活动。
鼓励与支持事项
-/
def check_87f7cfd59687_29 : Rule := ⟨.both, "", none, "原住居民从事具有当地特色的传统手工业、特色产品的生产经营和非物质文化遗产传承利用等活动"⟩
theorem rule_87f7cfd59687_29 (e : Evidence) (c : Claim) :
    review check_87f7cfd59687_29 e c = .matchesText ↔ applies check_87f7cfd59687_29 e c :=
  matches_iff check_87f7cfd59687_29 e c
example : tests check_87f7cfd59687_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
