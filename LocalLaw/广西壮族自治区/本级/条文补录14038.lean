import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第五十一条（节选）　鼓励和支持生产经营单位从业人员对本单位安全生产违法行为进行举报。
鼓励与支持事项
-/
def check_5a84430c13b4_51 : Rule := ⟨.both, "", none, "生产经营单位从业人员对本单位安全生产违法行为进行举报"⟩
theorem rule_5a84430c13b4_51 (e : Evidence) (c : Claim) :
    review check_5a84430c13b4_51 e c = .matchesText ↔ applies check_5a84430c13b4_51 e c :=
  matches_iff check_5a84430c13b4_51 e c
example : tests check_5a84430c13b4_51 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第六条（节选）　鼓励和支持志愿服务组织和志愿者参与爱国卫生工作。
鼓励与支持事项
-/
def check_ffdad61ffdf1_6 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与爱国卫生工作"⟩
theorem rule_ffdad61ffdf1_6 (e : Evidence) (c : Claim) :
    review check_ffdad61ffdf1_6 e c = .matchesText ↔ applies check_ffdad61ffdf1_6 e c :=
  matches_iff check_ffdad61ffdf1_6 e c
example : tests check_ffdad61ffdf1_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第二十三条（节选）　鼓励单位和个人对计量违法行为举报、投诉。
鼓励事项
-/
def check_0e9ac936dafa_23 : Rule := ⟨.encourage, "", none, "单位和个人对计量违法行为举报、投诉"⟩
theorem rule_0e9ac936dafa_23 (e : Evidence) (c : Claim) :
    review check_0e9ac936dafa_23 e c = .matchesText ↔ applies check_0e9ac936dafa_23 e c :=
  matches_iff check_0e9ac936dafa_23 e c
example : tests check_0e9ac936dafa_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
