import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第九条（节选）　鼓励人民团体、企业事业单位、社会组织和个人参与水系保护工作。
鼓励事项
-/
def check_235a1e614333_9 : Rule := ⟨.encourage, "", none, "人民团体、企业事业单位、社会组织和个人参与水系保护工作"⟩
theorem rule_235a1e614333_9 (e : Evidence) (c : Claim) :
    review check_235a1e614333_9 e c = .matchesText ↔ applies check_235a1e614333_9 e c :=
  matches_iff check_235a1e614333_9 e c
example : tests check_235a1e614333_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第八条（节选）　鼓励、支持志愿者组织和志愿者开展旅游咨询、文明引导、秩序维持、应急救援等志愿服务。
鼓励与支持事项
-/
def check_f15b0f499e32_8 : Rule := ⟨.both, "", none, "志愿者组织和志愿者开展旅游咨询、文明引导、秩序维持、应急救援等志愿服务"⟩
theorem rule_f15b0f499e32_8 (e : Evidence) (c : Claim) :
    review check_f15b0f499e32_8 e c = .matchesText ↔ applies check_f15b0f499e32_8 e c :=
  matches_iff check_f15b0f499e32_8 e c
example : tests check_f15b0f499e32_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第十条（节选）　鼓励相关行业协会、社会团体、志愿者组织参与养犬管理活动。
鼓励事项
-/
def check_d62ee5de5ed7_10 : Rule := ⟨.encourage, "", none, "相关行业协会、社会团体、志愿者组织参与养犬管理活动"⟩
theorem rule_d62ee5de5ed7_10 (e : Evidence) (c : Claim) :
    review check_d62ee5de5ed7_10 e c = .matchesText ↔ applies check_d62ee5de5ed7_10 e c :=
  matches_iff check_d62ee5de5ed7_10 e c
example : tests check_d62ee5de5ed7_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第二十五条（节选）　鼓励企业、事业单位、社会团体和个人采用出资、捐资、捐赠、入股、租赁和设立基金等方式参与古村落保护和利用。
鼓励事项
-/
def check_726544264685_25 : Rule := ⟨.encourage, "", none, "企业、事业单位、社会团体和个人采用出资、捐资、捐赠、入股、租赁和设立基金等方式参与古村落保护和利用"⟩
theorem rule_726544264685_25 (e : Evidence) (c : Claim) :
    review check_726544264685_25 e c = .matchesText ↔ applies check_726544264685_25 e c :=
  matches_iff check_726544264685_25 e c
example : tests check_726544264685_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第十条（节选）　鼓励资源化处置企业采用移动式设备现场处置建筑垃圾。
鼓励事项
-/
def check_d62f32ccbf35_10 : Rule := ⟨.encourage, "", none, "资源化处置企业采用移动式设备现场处置建筑垃圾"⟩
theorem rule_d62f32ccbf35_10 (e : Evidence) (c : Claim) :
    review check_d62f32ccbf35_10 e c = .matchesText ↔ applies check_d62f32ccbf35_10 e c :=
  matches_iff check_d62f32ccbf35_10 e c
example : tests check_d62f32ccbf35_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第二十条（节选）　鼓励和支持弘扬民族团结进步精神的优秀文学、艺术作品、广播影视节目以及出版物的创作生产。
鼓励与支持事项
-/
def check_aab9b8466081_20 : Rule := ⟨.both, "", none, "弘扬民族团结进步精神的优秀文学、艺术作品、广播影视节目以及出版物的创作生产"⟩
theorem rule_aab9b8466081_20 (e : Evidence) (c : Claim) :
    review check_aab9b8466081_20 e c = .matchesText ↔ applies check_aab9b8466081_20 e c :=
  matches_iff check_aab9b8466081_20 e c
example : tests check_aab9b8466081_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第十五条（节选）　鼓励有条件的机关、团体、企业事业单位内部厕所免费向公众开放。
鼓励事项
-/
def check_89b5bd1e1f8d_15 : Rule := ⟨.encourage, "", some "有条件的", "机关、团体、企业事业单位内部厕所免费向公众开放"⟩
theorem rule_89b5bd1e1f8d_15 (e : Evidence) (c : Claim) :
    review check_89b5bd1e1f8d_15 e c = .matchesText ↔ applies check_89b5bd1e1f8d_15 e c :=
  matches_iff check_89b5bd1e1f8d_15 e c
example : tests check_89b5bd1e1f8d_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
