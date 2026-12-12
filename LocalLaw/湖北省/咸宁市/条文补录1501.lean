import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第二十八条（节选）　鼓励在沐浴养生、旅游休闲、医疗保健、地热采暖、种植养殖等方面梯级开发和综合利用地热资源。
鼓励事项
-/
def check_78057e6cea68_28 : Rule := ⟨.encourage, "", none, "在沐浴养生、旅游休闲、医疗保健、地热采暖、种植养殖等方面梯级开发和综合利用地热资源"⟩
theorem rule_78057e6cea68_28 (e : Evidence) (c : Claim) :
    review check_78057e6cea68_28 e c = .matchesText ↔ applies check_78057e6cea68_28 e c :=
  matches_iff check_78057e6cea68_28 e c
example : tests check_78057e6cea68_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第二十九条（节选）　鼓励和支持国家机关、社会团体、企业事业单位的停车场免费向社会开放。
鼓励与支持事项
-/
def check_750efd66a66d_29 : Rule := ⟨.both, "", none, "国家机关、社会团体、企业事业单位的停车场免费向社会开放"⟩
theorem rule_750efd66a66d_29 (e : Evidence) (c : Claim) :
    review check_750efd66a66d_29 e c = .matchesText ↔ applies check_750efd66a66d_29 e c :=
  matches_iff check_750efd66a66d_29 e c
example : tests check_750efd66a66d_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第二十八条（节选）　鼓励单位和个人为他人提供力所能及的帮助。
鼓励事项
-/
def check_fadb820f5d6d_28 : Rule := ⟨.encourage, "", none, "单位和个人为他人提供力所能及的帮助"⟩
theorem rule_fadb820f5d6d_28 (e : Evidence) (c : Claim) :
    review check_fadb820f5d6d_28 e c = .matchesText ↔ applies check_fadb820f5d6d_28 e c :=
  matches_iff check_fadb820f5d6d_28 e c
example : tests check_fadb820f5d6d_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第三十条（节选）　鼓励单位和个人开展中华优秀传统文化、革命文化、社会主义先进文化传播以及科学、艺术普及活动。
鼓励事项
-/
def check_fadb820f5d6d_30 : Rule := ⟨.encourage, "", none, "单位和个人开展中华优秀传统文化、革命文化、社会主义先进文化传播以及科学、艺术普及活动"⟩
theorem rule_fadb820f5d6d_30 (e : Evidence) (c : Claim) :
    review check_fadb820f5d6d_30 e c = .matchesText ↔ applies check_fadb820f5d6d_30 e c :=
  matches_iff check_fadb820f5d6d_30 e c
example : tests check_fadb820f5d6d_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第三十一条（节选）　鼓励用人单位在招聘录用、职位晋升、待遇激励等方面对道德模范、见义勇为人员、优秀志愿者等先进人物予以优待。
鼓励事项
-/
def check_fadb820f5d6d_31 : Rule := ⟨.encourage, "", none, "用人单位在招聘录用、职位晋升、待遇激励等方面对道德模范、见义勇为人员、优秀志愿者等先进人物予以优待"⟩
theorem rule_fadb820f5d6d_31 (e : Evidence) (c : Claim) :
    review check_fadb820f5d6d_31 e c = .matchesText ↔ applies check_fadb820f5d6d_31 e c :=
  matches_iff check_fadb820f5d6d_31 e c
example : tests check_fadb820f5d6d_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第九条（节选）　鼓励有条件的住宅单元采用平层入户方式加装电梯。
鼓励事项
-/
def check_d9457914818a_9 : Rule := ⟨.encourage, "", some "有条件的", "住宅单元采用平层入户方式加装电梯"⟩
theorem rule_d9457914818a_9 (e : Evidence) (c : Claim) :
    review check_d9457914818a_9 e c = .matchesText ↔ applies check_d9457914818a_9 e c :=
  matches_iff check_d9457914818a_9 e c
example : tests check_d9457914818a_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第十六条（节选）　鼓励相关管线单位减免或者以成本价收取加装电梯管线迁改、电力扩容等费用。
鼓励事项
-/
def check_d9457914818a_16 : Rule := ⟨.encourage, "", none, "相关管线单位减免或者以成本价收取加装电梯管线迁改、电力扩容等费用"⟩
theorem rule_d9457914818a_16 (e : Evidence) (c : Claim) :
    review check_d9457914818a_16 e c = .matchesText ↔ applies check_d9457914818a_16 e c :=
  matches_iff check_d9457914818a_16 e c
example : tests check_d9457914818a_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第十七条（节选）　鼓励以全过程工程咨询服务、工程总承包和装配式建造等方式为既有住宅加装电梯。
鼓励事项
-/
def check_d9457914818a_17 : Rule := ⟨.encourage, "", none, "以全过程工程咨询服务、工程总承包和装配式建造等方式为既有住宅加装电梯"⟩
theorem rule_d9457914818a_17 (e : Evidence) (c : Claim) :
    review check_d9457914818a_17 e c = .matchesText ↔ applies check_d9457914818a_17 e c :=
  matches_iff check_d9457914818a_17 e c
example : tests check_d9457914818a_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第二十六条（节选）　鼓励保险机构开发推广电梯安全责任险种。
鼓励事项
-/
def check_d9457914818a_26 : Rule := ⟨.encourage, "", none, "保险机构开发推广电梯安全责任险种"⟩
theorem rule_d9457914818a_26 (e : Evidence) (c : Claim) :
    review check_d9457914818a_26 e c = .matchesText ↔ applies check_d9457914818a_26 e c :=
  matches_iff check_d9457914818a_26 e c
example : tests check_d9457914818a_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第七条（节选）　鼓励和支持公民、法人以及其他组织以捐赠、志愿服务等方式参与陆水流域保护公益活动。
鼓励与支持事项
-/
def check_4f9ed77475b2_7 : Rule := ⟨.both, "", none, "公民、法人以及其他组织以捐赠、志愿服务等方式参与陆水流域保护公益活动"⟩
theorem rule_4f9ed77475b2_7 (e : Evidence) (c : Claim) :
    review check_4f9ed77475b2_7 e c = .matchesText ↔ applies check_4f9ed77475b2_7 e c :=
  matches_iff check_4f9ed77475b2_7 e c
example : tests check_4f9ed77475b2_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
