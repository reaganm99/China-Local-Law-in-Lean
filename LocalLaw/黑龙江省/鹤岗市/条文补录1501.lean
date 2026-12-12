import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第四条（节选）　鼓励和支持自然人、法人和非法人组织以投资、资助、捐赠、参加志愿服务活动等方式参与公园广场建设、保护和管理。
鼓励与支持事项
-/
def check_2908e4d3bf54_4 : Rule := ⟨.both, "", none, "自然人、法人和非法人组织以投资、资助、捐赠、参加志愿服务活动等方式参与公园广场建设、保护和管理"⟩
theorem rule_2908e4d3bf54_4 (e : Evidence) (c : Claim) :
    review check_2908e4d3bf54_4 e c = .matchesText ↔ applies check_2908e4d3bf54_4 e c :=
  matches_iff check_2908e4d3bf54_4 e c
example : tests check_2908e4d3bf54_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第十九条（节选）　鼓励非政府管理的公园向社会免费开放。
鼓励事项
-/
def check_2908e4d3bf54_19 : Rule := ⟨.encourage, "", none, "非政府管理的公园向社会免费开放"⟩
theorem rule_2908e4d3bf54_19 (e : Evidence) (c : Claim) :
    review check_2908e4d3bf54_19 e c = .matchesText ↔ applies check_2908e4d3bf54_19 e c :=
  matches_iff check_2908e4d3bf54_19 e c
example : tests check_2908e4d3bf54_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第十一条（节选）　鼓励社会资本参与城市公厕的建设。
鼓励事项
-/
def check_1f9db7944e8a_11 : Rule := ⟨.encourage, "", none, "社会资本参与城市公厕的建设"⟩
theorem rule_1f9db7944e8a_11 (e : Evidence) (c : Claim) :
    review check_1f9db7944e8a_11 e c = .matchesText ↔ applies check_1f9db7944e8a_11 e c :=
  matches_iff check_1f9db7944e8a_11 e c
example : tests check_1f9db7944e8a_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第十八条（节选）　鼓励使用财政资金的工程建设项目和国有资金占控股或主导地位的工程建设项目使用建筑垃圾资源化利用产品。
鼓励事项
-/
def check_2c926536c027_18 : Rule := ⟨.encourage, "", none, "使用财政资金的工程建设项目和国有资金占控股或主导地位的工程建设项目使用建筑垃圾资源化利用产品"⟩
theorem rule_2c926536c027_18 (e : Evidence) (c : Claim) :
    review check_2c926536c027_18 e c = .matchesText ↔ applies check_2c926536c027_18 e c :=
  matches_iff check_2c926536c027_18 e c
example : tests check_2c926536c027_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第八条（节选）　鼓励、支持社会力量以出资、捐资、科学研究、志愿服务等形式参与河道治理、保护和利用。
鼓励与支持事项
-/
def check_b1c99735ff53_8 : Rule := ⟨.both, "", none, "社会力量以出资、捐资、科学研究、志愿服务等形式参与河道治理、保护和利用"⟩
theorem rule_b1c99735ff53_8 (e : Evidence) (c : Claim) :
    review check_b1c99735ff53_8 e c = .matchesText ↔ applies check_b1c99735ff53_8 e c :=
  matches_iff check_b1c99735ff53_8 e c
example : tests check_b1c99735ff53_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
