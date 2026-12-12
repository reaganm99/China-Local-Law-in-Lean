import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第二十五条（节选）　鼓励和支持社会组织和个人参与漳州古城的保护修缮和活化利用。
鼓励与支持事项
-/
def check_ee2e672cd247_25 : Rule := ⟨.both, "", none, "社会组织和个人参与漳州古城的保护修缮和活化利用"⟩
theorem rule_ee2e672cd247_25 (e : Evidence) (c : Claim) :
    review check_ee2e672cd247_25 e c = .matchesText ↔ applies check_ee2e672cd247_25 e c :=
  matches_iff check_ee2e672cd247_25 e c
example : tests check_ee2e672cd247_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第八条（节选）　鼓励社会资本依法参与公共停车设施建设；
鼓励事项
-/
def check_9d8a6119fcd8_8 : Rule := ⟨.encourage, "", none, "社会资本依法参与公共停车设施建设"⟩
theorem rule_9d8a6119fcd8_8 (e : Evidence) (c : Claim) :
    review check_9d8a6119fcd8_8 e c = .matchesText ↔ applies check_9d8a6119fcd8_8 e c :=
  matches_iff check_9d8a6119fcd8_8 e c
example : tests check_9d8a6119fcd8_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第十九条（节选）　鼓励生产、使用低挥发性有机物含量的原辅材料和产品。
鼓励事项
-/
def check_63f46cd41419_19 : Rule := ⟨.encourage, "", none, "生产、使用低挥发性有机物含量的原辅材料和产品"⟩
theorem rule_63f46cd41419_19 (e : Evidence) (c : Claim) :
    review check_63f46cd41419_19 e c = .matchesText ↔ applies check_63f46cd41419_19 e c :=
  matches_iff check_63f46cd41419_19 e c
example : tests check_63f46cd41419_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第二十五条（节选）　鼓励社会资本参与建筑垃圾综合处置利用。
鼓励事项
-/
def check_06ea1a0f2454_25 : Rule := ⟨.encourage, "", none, "社会资本参与建筑垃圾综合处置利用"⟩
theorem rule_06ea1a0f2454_25 (e : Evidence) (c : Claim) :
    review check_06ea1a0f2454_25 e c = .matchesText ↔ applies check_06ea1a0f2454_25 e c :=
  matches_iff check_06ea1a0f2454_25 e c
example : tests check_06ea1a0f2454_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第十二条（节选）　鼓励寄件人使用可降解、可重复利用的环保包装。
鼓励事项
-/
def check_cbaa54626751_12 : Rule := ⟨.encourage, "", none, "寄件人使用可降解、可重复利用的环保包装"⟩
theorem rule_cbaa54626751_12 (e : Evidence) (c : Claim) :
    review check_cbaa54626751_12 e c = .matchesText ↔ applies check_cbaa54626751_12 e c :=
  matches_iff check_cbaa54626751_12 e c
example : tests check_cbaa54626751_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第二十七条（节选）　鼓励再生资源回收企业在公共机构、社区、企业等场所设置专门的分类回收设施。
鼓励事项
-/
def check_cbaa54626751_27 : Rule := ⟨.encourage, "", none, "再生资源回收企业在公共机构、社区、企业等场所设置专门的分类回收设施"⟩
theorem rule_cbaa54626751_27 (e : Evidence) (c : Claim) :
    review check_cbaa54626751_27 e c = .matchesText ↔ applies check_cbaa54626751_27 e c :=
  matches_iff check_cbaa54626751_27 e c
example : tests check_cbaa54626751_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
原文节选
第七条（节选）　鼓励和支持漳州水仙花生产经营者组建、参加漳州水仙花专业合作社、行业协会。
鼓励与支持事项
-/
def check_711183634ab7_7 : Rule := ⟨.both, "", none, "漳州水仙花生产经营者组建、参加漳州水仙花专业合作社、行业协会"⟩
theorem rule_711183634ab7_7 (e : Evidence) (c : Claim) :
    review check_711183634ab7_7 e c = .matchesText ↔ applies check_711183634ab7_7 e c :=
  matches_iff check_711183634ab7_7 e c
example : tests check_711183634ab7_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
原文节选
第十三条（节选）　鼓励开展漳州水仙花历史文化、文献典故和民间传说的挖掘、整理、保护和宣传活动。
鼓励事项
-/
def check_711183634ab7_13 : Rule := ⟨.encourage, "", none, "开展漳州水仙花历史文化、文献典故和民间传说的挖掘、整理、保护和宣传活动"⟩
theorem rule_711183634ab7_13 (e : Evidence) (c : Claim) :
    review check_711183634ab7_13 e c = .matchesText ↔ applies check_711183634ab7_13 e c :=
  matches_iff check_711183634ab7_13 e c
example : tests check_711183634ab7_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
原文节选
第十四条（节选）　鼓励和支持教育部门将漳州水仙花文化编入校本课程教材。
鼓励与支持事项
-/
def check_711183634ab7_14 : Rule := ⟨.both, "", none, "教育部门将漳州水仙花文化编入校本课程教材"⟩
theorem rule_711183634ab7_14 (e : Evidence) (c : Claim) :
    review check_711183634ab7_14 e c = .matchesText ↔ applies check_711183634ab7_14 e c :=
  matches_iff check_711183634ab7_14 e c
example : tests check_711183634ab7_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
