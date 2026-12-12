import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第八条（节选）　鼓励将垃圾收集、水面保洁、环境绿化等事项纳入村规民约。
鼓励事项
-/
def check_ab2bef1e2114_8 : Rule := ⟨.encourage, "", none, "将垃圾收集、水面保洁、环境绿化等事项纳入村规民约"⟩
theorem rule_ab2bef1e2114_8 (e : Evidence) (c : Claim) :
    review check_ab2bef1e2114_8 e c = .matchesText ↔ applies check_ab2bef1e2114_8 e c :=
  matches_iff check_ab2bef1e2114_8 e c
example : tests check_ab2bef1e2114_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第二十四条（节选）　鼓励推行万峰湖保护范围内农村生活污水处理设施市场化运行维护。
鼓励事项
-/
def check_ab2bef1e2114_24 : Rule := ⟨.encourage, "", none, "推行万峰湖保护范围内农村生活污水处理设施市场化运行维护"⟩
theorem rule_ab2bef1e2114_24 (e : Evidence) (c : Claim) :
    review check_ab2bef1e2114_24 e c = .matchesText ↔ applies check_ab2bef1e2114_24 e c :=
  matches_iff check_ab2bef1e2114_24 e c
example : tests check_ab2bef1e2114_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第九条（节选）　鼓励企业、社会团体以及其他组织和个人投资、捐资或者以其他方式参与右江流域水环境保护工作。
鼓励事项
-/
def check_61ffad8d2e7d_9 : Rule := ⟨.encourage, "", none, "企业、社会团体以及其他组织和个人投资、捐资或者以其他方式参与右江流域水环境保护工作"⟩
theorem rule_61ffad8d2e7d_9 (e : Evidence) (c : Claim) :
    review check_61ffad8d2e7d_9 e c = .matchesText ↔ applies check_61ffad8d2e7d_9 e c :=
  matches_iff check_61ffad8d2e7d_9 e c
example : tests check_61ffad8d2e7d_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
原文节选
第十条（节选）　鼓励德保矮马保种场向德保矮马养殖企业、养殖合作社、养殖户等养殖主体提供优质种马配种服务。
鼓励事项
-/
def check_08596994b7e2_10 : Rule := ⟨.encourage, "", none, "德保矮马保种场向德保矮马养殖企业、养殖合作社、养殖户等养殖主体提供优质种马配种服务"⟩
theorem rule_08596994b7e2_10 (e : Evidence) (c : Claim) :
    review check_08596994b7e2_10 e c = .matchesText ↔ applies check_08596994b7e2_10 e c :=
  matches_iff check_08596994b7e2_10 e c
example : tests check_08596994b7e2_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
原文节选
第十五条（节选）　鼓励社会资本参与德保矮马遗传资源保护与利用。
鼓励事项
-/
def check_08596994b7e2_15 : Rule := ⟨.encourage, "", none, "社会资本参与德保矮马遗传资源保护与利用"⟩
theorem rule_08596994b7e2_15 (e : Evidence) (c : Claim) :
    review check_08596994b7e2_15 e c = .matchesText ↔ applies check_08596994b7e2_15 e c :=
  matches_iff check_08596994b7e2_15 e c
example : tests check_08596994b7e2_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第二十四条（节选）　鼓励社会力量依法参与遗址保护和开发利用。
鼓励事项
-/
def check_751e73347d25_24 : Rule := ⟨.encourage, "", none, "社会力量依法参与遗址保护和开发利用"⟩
theorem rule_751e73347d25_24 (e : Evidence) (c : Claim) :
    review check_751e73347d25_24 e c = .matchesText ↔ applies check_751e73347d25_24 e c :=
  matches_iff check_751e73347d25_24 e c
example : tests check_751e73347d25_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第十七条（节选）　鼓励芒果生产经营者对芒果进行分级、包装销售。
鼓励事项
-/
def check_ce0ed6dd129c_17 : Rule := ⟨.encourage, "", none, "芒果生产经营者对芒果进行分级、包装销售"⟩
theorem rule_ce0ed6dd129c_17 (e : Evidence) (c : Claim) :
    review check_ce0ed6dd129c_17 e c = .matchesText ↔ applies check_ce0ed6dd129c_17 e c :=
  matches_iff check_ce0ed6dd129c_17 e c
example : tests check_ce0ed6dd129c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第二十一条（节选）　鼓励和支持高等学校、科研院所等事业单位、社会团体以及芒果生产经营者参与制定芒果产业有关国家标准、行业标准、地方标准。
鼓励与支持事项
-/
def check_ce0ed6dd129c_21 : Rule := ⟨.both, "", none, "高等学校、科研院所等事业单位、社会团体以及芒果生产经营者参与制定芒果产业有关国家标准、行业标准、地方标准"⟩
theorem rule_ce0ed6dd129c_21 (e : Evidence) (c : Claim) :
    review check_ce0ed6dd129c_21 e c = .matchesText ↔ applies check_ce0ed6dd129c_21 e c :=
  matches_iff check_ce0ed6dd129c_21 e c
example : tests check_ce0ed6dd129c_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第二十八条（节选）　鼓励和支持芒果产业有关行业协会、农民专业合作社引导其会（社）员按照开采上市日期采摘、销售芒果。
鼓励与支持事项
-/
def check_ce0ed6dd129c_28 : Rule := ⟨.both, "", none, "芒果产业有关行业协会、农民专业合作社引导其会（社）员按照开采上市日期采摘、销售芒果"⟩
theorem rule_ce0ed6dd129c_28 (e : Evidence) (c : Claim) :
    review check_ce0ed6dd129c_28 e c = .matchesText ↔ applies check_ce0ed6dd129c_28 e c :=
  matches_iff check_ce0ed6dd129c_28 e c
example : tests check_ce0ed6dd129c_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第七条（节选）　鼓励和支持公民、法人和非法人组织通过捐赠、资助、合作、展示、传承、志愿服务等方式参与非物质文化遗产保护工作。
鼓励与支持事项
-/
def check_7c6bd195432b_7 : Rule := ⟨.both, "", none, "公民、法人和非法人组织通过捐赠、资助、合作、展示、传承、志愿服务等方式参与非物质文化遗产保护工作"⟩
theorem rule_7c6bd195432b_7 (e : Evidence) (c : Claim) :
    review check_7c6bd195432b_7 e c = .matchesText ↔ applies check_7c6bd195432b_7 e c :=
  matches_iff check_7c6bd195432b_7 e c
example : tests check_7c6bd195432b_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第二十五条（节选）　鼓励有条件的文化生态保护区、非物质文化遗产传承基地、代表性项目的保护单位、代表性传承人开发特色文化旅游、乡村旅游品牌项目。
鼓励事项
-/
def check_7c6bd195432b_25 : Rule := ⟨.encourage, "", some "有条件的", "文化生态保护区、非物质文化遗产传承基地、代表性项目的保护单位、代表性传承人开发特色文化旅游、乡村旅游品牌项目"⟩
theorem rule_7c6bd195432b_25 (e : Evidence) (c : Claim) :
    review check_7c6bd195432b_25 e c = .matchesText ↔ applies check_7c6bd195432b_25 e c :=
  matches_iff check_7c6bd195432b_25 e c
example : tests check_7c6bd195432b_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
