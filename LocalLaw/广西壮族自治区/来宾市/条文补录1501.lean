import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第五条（节选）　鼓励社会力量参与公共文化体育设施的运营。
鼓励事项
-/
def check_95eacf9f6f5d_5 : Rule := ⟨.encourage, "", none, "社会力量参与公共文化体育设施的运营"⟩
theorem rule_95eacf9f6f5d_5 (e : Evidence) (c : Claim) :
    review check_95eacf9f6f5d_5 e c = .matchesText ↔ applies check_95eacf9f6f5d_5 e c :=
  matches_iff check_95eacf9f6f5d_5 e c
example : tests check_95eacf9f6f5d_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第二十一条（节选）　鼓励经营性文化体育设施向社会公益性开放。
鼓励事项
-/
def check_95eacf9f6f5d_21 : Rule := ⟨.encourage, "", none, "经营性文化体育设施向社会公益性开放"⟩
theorem rule_95eacf9f6f5d_21 (e : Evidence) (c : Claim) :
    review check_95eacf9f6f5d_21 e c = .matchesText ↔ applies check_95eacf9f6f5d_21 e c :=
  matches_iff check_95eacf9f6f5d_21 e c
example : tests check_95eacf9f6f5d_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第三十条（节选）　鼓励在北之江流域地区发展生态、有机农业。
鼓励事项
-/
def check_657404751534_30 : Rule := ⟨.encourage, "", none, "在北之江流域地区发展生态、有机农业"⟩
theorem rule_657404751534_30 (e : Evidence) (c : Claim) :
    review check_657404751534_30 e c = .matchesText ↔ applies check_657404751534_30 e c :=
  matches_iff check_657404751534_30 e c
example : tests check_657404751534_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第八条（节选）　支持、鼓励社会资本加大对秸秆露天禁烧和综合利用的投入。
鼓励与支持事项
-/
def check_cc5b01ca839c_8 : Rule := ⟨.both, "", none, "社会资本加大对秸秆露天禁烧和综合利用的投入"⟩
theorem rule_cc5b01ca839c_8 (e : Evidence) (c : Claim) :
    review check_cc5b01ca839c_8 e c = .matchesText ↔ applies check_cc5b01ca839c_8 e c :=
  matches_iff check_cc5b01ca839c_8 e c
example : tests check_cc5b01ca839c_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第十条（节选）　鼓励创建秸秆露天禁烧和综合利用模范村（屯）。
鼓励事项
-/
def check_cc5b01ca839c_10 : Rule := ⟨.encourage, "", none, "创建秸秆露天禁烧和综合利用模范村（屯）"⟩
theorem rule_cc5b01ca839c_10 (e : Evidence) (c : Claim) :
    review check_cc5b01ca839c_10 e c = .matchesText ↔ applies check_cc5b01ca839c_10 e c :=
  matches_iff check_cc5b01ca839c_10 e c
example : tests check_cc5b01ca839c_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第二十一条（节选）　鼓励高层建筑物业服务企业或者其他管理人定期组织业主、使用人参加有针对性的消防演练；
鼓励事项
-/
def check_414f7201db68_21 : Rule := ⟨.encourage, "", none, "高层建筑物业服务企业或者其他管理人定期组织业主、使用人参加有针对性的消防演练"⟩
theorem rule_414f7201db68_21 (e : Evidence) (c : Claim) :
    review check_414f7201db68_21 e c = .matchesText ↔ applies check_414f7201db68_21 e c :=
  matches_iff check_414f7201db68_21 e c
example : tests check_414f7201db68_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
