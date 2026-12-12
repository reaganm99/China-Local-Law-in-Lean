import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第二十七条（节选）　鼓励国家机关、企业事业单位和其他组织开展文明行为促进工作的年度自评活动。
鼓励事项
-/
def check_a7368e6db50d_27 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他组织开展文明行为促进工作的年度自评活动"⟩
theorem rule_a7368e6db50d_27 (e : Evidence) (c : Claim) :
    review check_a7368e6db50d_27 e c = .matchesText ↔ applies check_a7368e6db50d_27 e c :=
  matches_iff check_a7368e6db50d_27 e c
example : tests check_a7368e6db50d_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第二十八条（节选）　鼓励企业和其他组织在同等条件下优先招录道德模范、优秀志愿者等文明行为先进人物。
鼓励事项
-/
def check_a7368e6db50d_28 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招录道德模范、优秀志愿者等文明行为先进人物"⟩
theorem rule_a7368e6db50d_28 (e : Evidence) (c : Claim) :
    review check_a7368e6db50d_28 e c = .matchesText ↔ applies check_a7368e6db50d_28 e c :=
  matches_iff check_a7368e6db50d_28 e c
example : tests check_a7368e6db50d_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第八条（节选）　鼓励公民、法人和其他组织向档案馆捐赠、寄存档案。
鼓励事项
-/
def check_fe9a5c343e04_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向档案馆捐赠、寄存档案"⟩
theorem rule_fe9a5c343e04_8 (e : Evidence) (c : Claim) :
    review check_fe9a5c343e04_8 e c = .matchesText ↔ applies check_fe9a5c343e04_8 e c :=
  matches_iff check_fe9a5c343e04_8 e c
example : tests check_fe9a5c343e04_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第十一条（节选）　鼓励国内外经济组织、个人投资建设港口公用性基础设施。
鼓励事项
-/
def check_4ad8bd349c7e_11 : Rule := ⟨.encourage, "", none, "国内外经济组织、个人投资建设港口公用性基础设施"⟩
theorem rule_4ad8bd349c7e_11 (e : Evidence) (c : Claim) :
    review check_4ad8bd349c7e_11 e c = .matchesText ↔ applies check_4ad8bd349c7e_11 e c :=
  matches_iff check_4ad8bd349c7e_11 e c
example : tests check_4ad8bd349c7e_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第八条（节选）　鼓励和支持社会各方面参与社会保险基金的监督。
鼓励与支持事项
-/
def check_dca747e4086d_8 : Rule := ⟨.both, "", none, "社会各方面参与社会保险基金的监督"⟩
theorem rule_dca747e4086d_8 (e : Evidence) (c : Claim) :
    review check_dca747e4086d_8 e c = .matchesText ↔ applies check_dca747e4086d_8 e c :=
  matches_iff check_dca747e4086d_8 e c
example : tests check_dca747e4086d_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
