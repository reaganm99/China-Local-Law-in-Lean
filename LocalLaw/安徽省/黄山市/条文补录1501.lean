import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第二十三条（节选）　鼓励居民庭院绿化。
鼓励事项
-/
def check_e00c3f7fa86a_23 : Rule := ⟨.encourage, "", none, "居民庭院绿化"⟩
theorem rule_e00c3f7fa86a_23 (e : Evidence) (c : Claim) :
    review check_e00c3f7fa86a_23 e c = .matchesText ↔ applies check_e00c3f7fa86a_23 e c :=
  matches_iff check_e00c3f7fa86a_23 e c
example : tests check_e00c3f7fa86a_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第十一条（节选）　鼓励在历史文化街区、博物馆、文化馆、展馆、酒店等场所宣传、展示、推广茶文化。
鼓励事项
-/
def check_804c3d8efeb6_11 : Rule := ⟨.encourage, "", none, "在历史文化街区、博物馆、文化馆、展馆、酒店等场所宣传、展示、推广茶文化"⟩
theorem rule_804c3d8efeb6_11 (e : Evidence) (c : Claim) :
    review check_804c3d8efeb6_11 e c = .matchesText ↔ applies check_804c3d8efeb6_11 e c :=
  matches_iff check_804c3d8efeb6_11 e c
example : tests check_804c3d8efeb6_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第十三条（节选）　支持黄山传统名茶制茶、评茶、茶艺等从业人员参加职业技能等级认定以及职业技能培训、竞赛等活动。
支持事项
-/
def check_804c3d8efeb6_13 : Rule := ⟨.support, "", none, "黄山传统名茶制茶、评茶、茶艺等从业人员参加职业技能等级认定以及职业技能培训、竞赛等活动"⟩
theorem rule_804c3d8efeb6_13 (e : Evidence) (c : Claim) :
    review check_804c3d8efeb6_13 e c = .matchesText ↔ applies check_804c3d8efeb6_13 e c :=
  matches_iff check_804c3d8efeb6_13 e c
example : tests check_804c3d8efeb6_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第十八条（节选）　鼓励支持茶叶初制厂标准化、智能化、清洁化改造。
鼓励与支持事项
-/
def check_804c3d8efeb6_18 : Rule := ⟨.both, "", none, "茶叶初制厂标准化、智能化、清洁化改造"⟩
theorem rule_804c3d8efeb6_18 (e : Evidence) (c : Claim) :
    review check_804c3d8efeb6_18 e c = .matchesText ↔ applies check_804c3d8efeb6_18 e c :=
  matches_iff check_804c3d8efeb6_18 e c
example : tests check_804c3d8efeb6_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第十条（节选）　鼓励农村集体经济组织通过注册公司、组建合作社、村民入股、依法收回闲置宅基地房屋等方式整村连片开发民宿。
鼓励事项
-/
def check_2b9aee0fd7bf_10 : Rule := ⟨.encourage, "", none, "农村集体经济组织通过注册公司、组建合作社、村民入股、依法收回闲置宅基地房屋等方式整村连片开发民宿"⟩
theorem rule_2b9aee0fd7bf_10 (e : Evidence) (c : Claim) :
    review check_2b9aee0fd7bf_10 e c = .matchesText ↔ applies check_2b9aee0fd7bf_10 e c :=
  matches_iff check_2b9aee0fd7bf_10 e c
example : tests check_2b9aee0fd7bf_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
