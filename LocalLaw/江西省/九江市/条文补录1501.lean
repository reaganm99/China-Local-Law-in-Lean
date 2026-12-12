import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第六条（节选）　鼓励单位和个人选用综合利用产品和可重复使用产品。
鼓励事项
-/
def check_d6def982a399_6 : Rule := ⟨.encourage, "", none, "单位和个人选用综合利用产品和可重复使用产品"⟩
theorem rule_d6def982a399_6 (e : Evidence) (c : Claim) :
    review check_d6def982a399_6 e c = .matchesText ↔ applies check_d6def982a399_6 e c :=
  matches_iff check_d6def982a399_6 e c
example : tests check_d6def982a399_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第十条（节选）　鼓励产生工业固体废物的单位自行利用、处置所产生的工业固体废物。
鼓励事项
-/
def check_d6def982a399_10 : Rule := ⟨.encourage, "", none, "产生工业固体废物的单位自行利用、处置所产生的工业固体废物"⟩
theorem rule_d6def982a399_10 (e : Evidence) (c : Claim) :
    review check_d6def982a399_10 e c = .matchesText ↔ applies check_d6def982a399_10 e c :=
  matches_iff check_d6def982a399_10 e c
example : tests check_d6def982a399_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第十七条（节选）　鼓励危险废物产生单位投保环境污染责任保险。
鼓励事项
-/
def check_d6def982a399_17 : Rule := ⟨.encourage, "", none, "危险废物产生单位投保环境污染责任保险"⟩
theorem rule_d6def982a399_17 (e : Evidence) (c : Claim) :
    review check_d6def982a399_17 e c = .matchesText ↔ applies check_d6def982a399_17 e c :=
  matches_iff check_d6def982a399_17 e c
example : tests check_d6def982a399_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第十六条（节选）　鼓励符合条件的党员、退休人员和居（村）民委员会成员通过法定程序担任业主委员会成员。
鼓励事项
-/
def check_5bcb7bb5ae93_16 : Rule := ⟨.encourage, "", some "符合条件的", "党员、退休人员和居（村）民委员会成员通过法定程序担任业主委员会成员"⟩
theorem rule_5bcb7bb5ae93_16 (e : Evidence) (c : Claim) :
    review check_5bcb7bb5ae93_16 e c = .matchesText ↔ applies check_5bcb7bb5ae93_16 e c :=
  matches_iff check_5bcb7bb5ae93_16 e c
example : tests check_5bcb7bb5ae93_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
