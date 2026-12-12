import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第十一条（节选）　鼓励合法利用城市空闲土地、旧厂房、仓库、老旧商业设施等闲置资源建设全民健身场地设施。
鼓励事项
-/
def check_0bd4a23a317b_11 : Rule := ⟨.encourage, "", none, "合法利用城市空闲土地、旧厂房、仓库、老旧商业设施等闲置资源建设全民健身场地设施"⟩
theorem rule_0bd4a23a317b_11 (e : Evidence) (c : Claim) :
    review check_0bd4a23a317b_11 e c = .matchesText ↔ applies check_0bd4a23a317b_11 e c :=
  matches_iff check_0bd4a23a317b_11 e c
example : tests check_0bd4a23a317b_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第三十条（节选）　鼓励基层社区组织举办灵活多样、便于居民参与的社区运动会等全民健身活动。
鼓励事项
-/
def check_0bd4a23a317b_30 : Rule := ⟨.encourage, "", none, "基层社区组织举办灵活多样、便于居民参与的社区运动会等全民健身活动"⟩
theorem rule_0bd4a23a317b_30 (e : Evidence) (c : Claim) :
    review check_0bd4a23a317b_30 e c = .matchesText ↔ applies check_0bd4a23a317b_30 e c :=
  matches_iff check_0bd4a23a317b_30 e c
example : tests check_0bd4a23a317b_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第四十二条（节选）　鼓励全民健身活动组织者、健身场所管理者购买有关责任保险。
鼓励事项
-/
def check_0bd4a23a317b_42 : Rule := ⟨.encourage, "", none, "全民健身活动组织者、健身场所管理者购买有关责任保险"⟩
theorem rule_0bd4a23a317b_42 (e : Evidence) (c : Claim) :
    review check_0bd4a23a317b_42 e c = .matchesText ↔ applies check_0bd4a23a317b_42 e c :=
  matches_iff check_0bd4a23a317b_42 e c
example : tests check_0bd4a23a317b_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第四十三条（节选）　鼓励、支持社会力量承接公益性全民健身培训指导、公民体质监测、全民健身相关标准规范研究、全民健身公共服务系统建设等公共服务。
鼓励与支持事项
-/
def check_0bd4a23a317b_43 : Rule := ⟨.both, "", none, "社会力量承接公益性全民健身培训指导、公民体质监测、全民健身相关标准规范研究、全民健身公共服务系统建设等公共服务"⟩
theorem rule_0bd4a23a317b_43 (e : Evidence) (c : Claim) :
    review check_0bd4a23a317b_43 e c = .matchesText ↔ applies check_0bd4a23a317b_43 e c :=
  matches_iff check_0bd4a23a317b_43 e c
example : tests check_0bd4a23a317b_43 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第四十六条（节选）　鼓励体质测定与健康体检融合开展。
鼓励事项
-/
def check_0bd4a23a317b_46 : Rule := ⟨.encourage, "", none, "体质测定与健康体检融合开展"⟩
theorem rule_0bd4a23a317b_46 (e : Evidence) (c : Claim) :
    review check_0bd4a23a317b_46 e c = .matchesText ↔ applies check_0bd4a23a317b_46 e c :=
  matches_iff check_0bd4a23a317b_46 e c
example : tests check_0bd4a23a317b_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第三十三条（节选）　鼓励依法设立的民间动物保护组织、社会团体开展犬只的收容救助工作。
鼓励事项
-/
def check_9ef7b94ca5c5_33 : Rule := ⟨.encourage, "", none, "依法设立的民间动物保护组织、社会团体开展犬只的收容救助工作"⟩
theorem rule_9ef7b94ca5c5_33 (e : Evidence) (c : Claim) :
    review check_9ef7b94ca5c5_33 e c = .matchesText ↔ applies check_9ef7b94ca5c5_33 e c :=
  matches_iff check_9ef7b94ca5c5_33 e c
example : tests check_9ef7b94ca5c5_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第三十五条（节选）　鼓励原水、再生水输配管网建设。
鼓励事项
-/
def check_b2664fadfd5f_35 : Rule := ⟨.encourage, "", none, "原水、再生水输配管网建设"⟩
theorem rule_b2664fadfd5f_35 (e : Evidence) (c : Claim) :
    review check_b2664fadfd5f_35 e c = .matchesText ↔ applies check_b2664fadfd5f_35 e c :=
  matches_iff check_b2664fadfd5f_35 e c
example : tests check_b2664fadfd5f_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第八条（节选）　鼓励单位和个人参加城镇容貌和环境卫生志愿活动。
鼓励事项
-/
def check_3d281de1720f_8 : Rule := ⟨.encourage, "", none, "单位和个人参加城镇容貌和环境卫生志愿活动"⟩
theorem rule_3d281de1720f_8 (e : Evidence) (c : Claim) :
    review check_3d281de1720f_8 e c = .matchesText ↔ applies check_3d281de1720f_8 e c :=
  matches_iff check_3d281de1720f_8 e c
example : tests check_3d281de1720f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第三十六条（节选）　鼓励有条件的单位向公众开放厕所。
鼓励事项
-/
def check_3d281de1720f_36 : Rule := ⟨.encourage, "", some "有条件的", "单位向公众开放厕所"⟩
theorem rule_3d281de1720f_36 (e : Evidence) (c : Claim) :
    review check_3d281de1720f_36 e c = .matchesText ↔ applies check_3d281de1720f_36 e c :=
  matches_iff check_3d281de1720f_36 e c
example : tests check_3d281de1720f_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第三十一条（节选）　鼓励和支持高排放机动车船、非道路移动机械等提前报废。
鼓励与支持事项
-/
def check_68710c08cc61_31 : Rule := ⟨.both, "", none, "高排放机动车船、非道路移动机械等提前报废"⟩
theorem rule_68710c08cc61_31 (e : Evidence) (c : Claim) :
    review check_68710c08cc61_31 e c = .matchesText ↔ applies check_68710c08cc61_31 e c :=
  matches_iff check_68710c08cc61_31 e c
example : tests check_68710c08cc61_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第三十八条（节选）　鼓励和支持对畜禽粪便、污水等养殖废弃物进行综合利用。
鼓励与支持事项
-/
def check_68710c08cc61_38 : Rule := ⟨.both, "", none, "对畜禽粪便、污水等养殖废弃物进行综合利用"⟩
theorem rule_68710c08cc61_38 (e : Evidence) (c : Claim) :
    review check_68710c08cc61_38 e c = .matchesText ↔ applies check_68710c08cc61_38 e c :=
  matches_iff check_68710c08cc61_38 e c
example : tests check_68710c08cc61_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第二十一条（节选）　鼓励单位和个人主动开展扶贫、助残、救孤、济困、赈灾捐赠以及助老、助学、助医等慈善公益活动。
鼓励事项
-/
def check_e77ecc27275b_21 : Rule := ⟨.encourage, "", none, "单位和个人主动开展扶贫、助残、救孤、济困、赈灾捐赠以及助老、助学、助医等慈善公益活动"⟩
theorem rule_e77ecc27275b_21 (e : Evidence) (c : Claim) :
    review check_e77ecc27275b_21 e c = .matchesText ↔ applies check_e77ecc27275b_21 e c :=
  matches_iff check_e77ecc27275b_21 e c
example : tests check_e77ecc27275b_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第二十二条（节选）　鼓励和支持志愿服务活动。
鼓励与支持事项
-/
def check_e77ecc27275b_22 : Rule := ⟨.both, "", none, "志愿服务活动"⟩
theorem rule_e77ecc27275b_22 (e : Evidence) (c : Claim) :
    review check_e77ecc27275b_22 e c = .matchesText ↔ applies check_e77ecc27275b_22 e c :=
  matches_iff check_e77ecc27275b_22 e c
example : tests check_e77ecc27275b_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第二十三条（节选）　鼓励社会资本参与湿地保护。
鼓励事项
-/
def check_68bcc2768834_23 : Rule := ⟨.encourage, "", none, "社会资本参与湿地保护"⟩
theorem rule_68bcc2768834_23 (e : Evidence) (c : Claim) :
    review check_68bcc2768834_23 e c = .matchesText ↔ applies check_68bcc2768834_23 e c :=
  matches_iff check_68bcc2768834_23 e c
example : tests check_68bcc2768834_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第七条（节选）　鼓励和支持志愿服务组织和志愿者参与爱国卫生工作。
鼓励与支持事项
-/
def check_43baf589ed49_7 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与爱国卫生工作"⟩
theorem rule_43baf589ed49_7 (e : Evidence) (c : Claim) :
    review check_43baf589ed49_7 e c = .matchesText ↔ applies check_43baf589ed49_7 e c :=
  matches_iff check_43baf589ed49_7 e c
example : tests check_43baf589ed49_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第三十条（节选）　鼓励环保组织、志愿者组织等社会组织开展生活垃圾分类示范、引导和服务等实践活动。
鼓励事项
-/
def check_6c99f1471f73_30 : Rule := ⟨.encourage, "", none, "环保组织、志愿者组织等社会组织开展生活垃圾分类示范、引导和服务等实践活动"⟩
theorem rule_6c99f1471f73_30 (e : Evidence) (c : Claim) :
    review check_6c99f1471f73_30 e c = .matchesText ↔ applies check_6c99f1471f73_30 e c :=
  matches_iff check_6c99f1471f73_30 e c
example : tests check_6c99f1471f73_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
