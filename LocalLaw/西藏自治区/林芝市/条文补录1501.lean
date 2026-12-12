import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第八条（节选）　鼓励村（居）民委员会、业主委员会将出租房安全管理要求纳入村规民约、居民公约、物业管理规约。
鼓励事项
-/
def check_f4fe4f2bf951_8 : Rule := ⟨.encourage, "", none, "村（居）民委员会、业主委员会将出租房安全管理要求纳入村规民约、居民公约、物业管理规约"⟩
theorem rule_f4fe4f2bf951_8 (e : Evidence) (c : Claim) :
    review check_f4fe4f2bf951_8 e c = .matchesText ↔ applies check_f4fe4f2bf951_8 e c :=
  matches_iff check_f4fe4f2bf951_8 e c
example : tests check_f4fe4f2bf951_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第十五条（节选）　鼓励发展规模化、专业化和对出租房实行统一管理的住房租赁企业。
鼓励事项
-/
def check_f4fe4f2bf951_15 : Rule := ⟨.encourage, "", none, "发展规模化、专业化和对出租房实行统一管理的住房租赁企业"⟩
theorem rule_f4fe4f2bf951_15 (e : Evidence) (c : Claim) :
    review check_f4fe4f2bf951_15 e c = .matchesText ↔ applies check_f4fe4f2bf951_15 e c :=
  matches_iff check_f4fe4f2bf951_15 e c
example : tests check_f4fe4f2bf951_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第六条（节选）　鼓励、支持单位和个人开展维护市容和环境卫生的志愿服务、公益活动。
鼓励与支持事项
-/
def check_c6fdfacb15a4_6 : Rule := ⟨.both, "", none, "单位和个人开展维护市容和环境卫生的志愿服务、公益活动"⟩
theorem rule_c6fdfacb15a4_6 (e : Evidence) (c : Claim) :
    review check_c6fdfacb15a4_6 e c = .matchesText ↔ applies check_c6fdfacb15a4_6 e c :=
  matches_iff check_c6fdfacb15a4_6 e c
example : tests check_c6fdfacb15a4_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第九条（节选）　鼓励农村集体经济组织对闲置住宅进行统一盘活利用。
鼓励事项
-/
def check_1a0c1522651b_9 : Rule := ⟨.encourage, "", none, "农村集体经济组织对闲置住宅进行统一盘活利用"⟩
theorem rule_1a0c1522651b_9 (e : Evidence) (c : Claim) :
    review check_1a0c1522651b_9 e c = .matchesText ↔ applies check_1a0c1522651b_9 e c :=
  matches_iff check_1a0c1522651b_9 e c
example : tests check_1a0c1522651b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第二十四条（节选）　鼓励成立民宿行业协会。
鼓励事项
-/
def check_1a0c1522651b_24 : Rule := ⟨.encourage, "", none, "成立民宿行业协会"⟩
theorem rule_1a0c1522651b_24 (e : Evidence) (c : Claim) :
    review check_1a0c1522651b_24 e c = .matchesText ↔ applies check_1a0c1522651b_24 e c :=
  matches_iff check_1a0c1522651b_24 e c
example : tests check_1a0c1522651b_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第三十四条（节选）　鼓励单位和个人将文献资料、纪念物品等红色文化资源捐赠或者出借给收藏研究机构。
鼓励事项
-/
def check_baf2b0814e43_34 : Rule := ⟨.encourage, "", none, "单位和个人将文献资料、纪念物品等红色文化资源捐赠或者出借给收藏研究机构"⟩
theorem rule_baf2b0814e43_34 (e : Evidence) (c : Claim) :
    review check_baf2b0814e43_34 e c = .matchesText ↔ applies check_baf2b0814e43_34 e c :=
  matches_iff check_baf2b0814e43_34 e c
example : tests check_baf2b0814e43_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
