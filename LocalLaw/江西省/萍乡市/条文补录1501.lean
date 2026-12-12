import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第十七条（节选）　支持金融机构开展知识产权质押融资、信用贷款等融资服务；
支持事项
-/
def check_4d6c492a59f3_17 : Rule := ⟨.support, "", none, "金融机构开展知识产权质押融资、信用贷款等融资服务"⟩
theorem rule_4d6c492a59f3_17 (e : Evidence) (c : Claim) :
    review check_4d6c492a59f3_17 e c = .matchesText ↔ applies check_4d6c492a59f3_17 e c :=
  matches_iff check_4d6c492a59f3_17 e c
example : tests check_4d6c492a59f3_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第十一条（节选）　鼓励和支持个人、社会组织参加维护市容和环境卫生的志愿服务、公益活动。
鼓励与支持事项
-/
def check_8af785fc3947_11 : Rule := ⟨.both, "", none, "个人、社会组织参加维护市容和环境卫生的志愿服务、公益活动"⟩
theorem rule_8af785fc3947_11 (e : Evidence) (c : Claim) :
    review check_8af785fc3947_11 e c = .matchesText ↔ applies check_8af785fc3947_11 e c :=
  matches_iff check_8af785fc3947_11 e c
example : tests check_8af785fc3947_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第二十四条（节选）　鼓励用人单位在同等条件下优先录用或者聘用道德模范、见义勇为人员、身边好人、文明市民、优秀志愿者、无偿献血奉献奖获得者等先进人物。
鼓励事项
-/
def check_2555d66fe92e_24 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先录用或者聘用道德模范、见义勇为人员、身边好人、文明市民、优秀志愿者、无偿献血奉献奖获得者等先进人物"⟩
theorem rule_2555d66fe92e_24 (e : Evidence) (c : Claim) :
    review check_2555d66fe92e_24 e c = .matchesText ↔ applies check_2555d66fe92e_24 e c :=
  matches_iff check_2555d66fe92e_24 e c
example : tests check_2555d66fe92e_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
