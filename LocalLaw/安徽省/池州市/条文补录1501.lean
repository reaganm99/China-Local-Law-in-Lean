import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第二十九条（节选）　鼓励、支持探索原创性、差异化的优化营商环境措施；
鼓励与支持事项
-/
def check_61756dabb70e_29 : Rule := ⟨.both, "", none, "探索原创性、差异化的优化营商环境措施"⟩
theorem rule_61756dabb70e_29 (e : Evidence) (c : Claim) :
    review check_61756dabb70e_29 e c = .matchesText ↔ applies check_61756dabb70e_29 e c :=
  matches_iff check_61756dabb70e_29 e c
example : tests check_61756dabb70e_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第十八条（节选）　鼓励中国共产党党员、具备专业知识的业主参选业主委员会委员。
鼓励事项
-/
def check_d5f2004d02a6_18 : Rule := ⟨.encourage, "", none, "中国共产党党员、具备专业知识的业主参选业主委员会委员"⟩
theorem rule_d5f2004d02a6_18 (e : Evidence) (c : Claim) :
    review check_d5f2004d02a6_18 e c = .matchesText ↔ applies check_d5f2004d02a6_18 e c :=
  matches_iff check_d5f2004d02a6_18 e c
example : tests check_d5f2004d02a6_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第七条（节选）　鼓励相关行业协会、动物保护组织以及其他社会组织开展依法养犬、文明养犬和狂犬病防治知识的宣传教育等工作。
鼓励事项
-/
def check_97f30cab418c_7 : Rule := ⟨.encourage, "", none, "相关行业协会、动物保护组织以及其他社会组织开展依法养犬、文明养犬和狂犬病防治知识的宣传教育等工作"⟩
theorem rule_97f30cab418c_7 (e : Evidence) (c : Claim) :
    review check_97f30cab418c_7 e c = .matchesText ↔ applies check_97f30cab418c_7 e c :=
  matches_iff check_97f30cab418c_7 e c
example : tests check_97f30cab418c_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第二十九条（节选）　支持新建住房采用装配式建筑。
支持事项
-/
def check_ae117bee136b_29 : Rule := ⟨.support, "", none, "新建住房采用装配式建筑"⟩
theorem rule_ae117bee136b_29 (e : Evidence) (c : Claim) :
    review check_ae117bee136b_29 e c = .matchesText ↔ applies check_ae117bee136b_29 e c :=
  matches_iff check_ae117bee136b_29 e c
example : tests check_ae117bee136b_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第二十五条（节选）　鼓励文物收藏单位征集保护古建筑散落构件。
鼓励事项
-/
def check_d8df5b731ae0_25 : Rule := ⟨.encourage, "", none, "文物收藏单位征集保护古建筑散落构件"⟩
theorem rule_d8df5b731ae0_25 (e : Evidence) (c : Claim) :
    review check_d8df5b731ae0_25 e c = .matchesText ↔ applies check_d8df5b731ae0_25 e c :=
  matches_iff check_d8df5b731ae0_25 e c
example : tests check_d8df5b731ae0_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第三十三条（节选）　鼓励通过政策引导、费用减免、资金补助等方式吸引社会资本投入保护利用。
鼓励事项
-/
def check_d8df5b731ae0_33 : Rule := ⟨.encourage, "", none, "通过政策引导、费用减免、资金补助等方式吸引社会资本投入保护利用"⟩
theorem rule_d8df5b731ae0_33 (e : Evidence) (c : Claim) :
    review check_d8df5b731ae0_33 e c = .matchesText ↔ applies check_d8df5b731ae0_33 e c :=
  matches_iff check_d8df5b731ae0_33 e c
example : tests check_d8df5b731ae0_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第十六条（节选）　支持单位和个人利用自有场所、设施设立爱心服务点。
支持事项
-/
def check_13d2d2e04aa2_16 : Rule := ⟨.support, "", none, "单位和个人利用自有场所、设施设立爱心服务点"⟩
theorem rule_13d2d2e04aa2_16 (e : Evidence) (c : Claim) :
    review check_13d2d2e04aa2_16 e c = .matchesText ↔ applies check_13d2d2e04aa2_16 e c :=
  matches_iff check_13d2d2e04aa2_16 e c
example : tests check_13d2d2e04aa2_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第十九条（节选）　鼓励医疗机构、公共服务机构、旅游休闲场所等人员密集场所设置母婴室。
鼓励事项
-/
def check_13d2d2e04aa2_19 : Rule := ⟨.encourage, "", none, "医疗机构、公共服务机构、旅游休闲场所等人员密集场所设置母婴室"⟩
theorem rule_13d2d2e04aa2_19 (e : Evidence) (c : Claim) :
    review check_13d2d2e04aa2_19 e c = .matchesText ↔ applies check_13d2d2e04aa2_19 e c :=
  matches_iff check_13d2d2e04aa2_19 e c
example : tests check_13d2d2e04aa2_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第二十条（节选）　鼓励用人单位在同等条件下优先录用、聘用道德模范、身边好人、最美人物、优秀志愿者等道德先进人物。
鼓励事项
-/
def check_13d2d2e04aa2_20 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先录用、聘用道德模范、身边好人、最美人物、优秀志愿者等道德先进人物"⟩
theorem rule_13d2d2e04aa2_20 (e : Evidence) (c : Claim) :
    review check_13d2d2e04aa2_20 e c = .matchesText ↔ applies check_13d2d2e04aa2_20 e c :=
  matches_iff check_13d2d2e04aa2_20 e c
example : tests check_13d2d2e04aa2_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第九条（节选）　鼓励、支持志愿服务组织和志愿者参与爱国卫生工作。
鼓励与支持事项
-/
def check_1d40e6196a55_9 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与爱国卫生工作"⟩
theorem rule_1d40e6196a55_9 (e : Evidence) (c : Claim) :
    review check_1d40e6196a55_9 e c = .matchesText ↔ applies check_1d40e6196a55_9 e c :=
  matches_iff check_1d40e6196a55_9 e c
example : tests check_1d40e6196a55_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
