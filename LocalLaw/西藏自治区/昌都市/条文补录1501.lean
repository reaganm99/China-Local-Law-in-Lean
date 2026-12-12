import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第十七条（节选）　鼓励发展屋顶绿化、立体绿化等多种形式的开放式绿化。
鼓励事项
-/
def check_31bf17b1427c_17 : Rule := ⟨.encourage, "", none, "发展屋顶绿化、立体绿化等多种形式的开放式绿化"⟩
theorem rule_31bf17b1427c_17 (e : Evidence) (c : Claim) :
    review check_31bf17b1427c_17 e c = .matchesText ↔ applies check_31bf17b1427c_17 e c :=
  matches_iff check_31bf17b1427c_17 e c
example : tests check_31bf17b1427c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第二十六条（节选）　鼓励和支持用人单位在同等条件下优先录用（聘用）时代楷模、道德模范、身边好人、见义勇为人员和优秀志愿者等文明行为先进模范。
鼓励与支持事项
-/
def check_e4ea37d0610d_26 : Rule := ⟨.both, "", none, "用人单位在同等条件下优先录用（聘用）时代楷模、道德模范、身边好人、见义勇为人员和优秀志愿者等文明行为先进模范"⟩
theorem rule_e4ea37d0610d_26 (e : Evidence) (c : Claim) :
    review check_e4ea37d0610d_26 e c = .matchesText ↔ applies check_e4ea37d0610d_26 e c :=
  matches_iff check_e4ea37d0610d_26 e c
example : tests check_e4ea37d0610d_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第二十七条（节选）　鼓励公民、法人和其他组织以捐赠资金、物资或者提供其他服务等方式参与文明行为激励制度的相关工作。
鼓励事项
-/
def check_e4ea37d0610d_27 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以捐赠资金、物资或者提供其他服务等方式参与文明行为激励制度的相关工作"⟩
theorem rule_e4ea37d0610d_27 (e : Evidence) (c : Claim) :
    review check_e4ea37d0610d_27 e c = .matchesText ↔ applies check_e4ea37d0610d_27 e c :=
  matches_iff check_e4ea37d0610d_27 e c
example : tests check_e4ea37d0610d_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第十条（节选）　鼓励单位和个人向有关部门和单位提供红色资源相关线索。
鼓励事项
-/
def check_4524668c2df9_10 : Rule := ⟨.encourage, "", none, "单位和个人向有关部门和单位提供红色资源相关线索"⟩
theorem rule_4524668c2df9_10 (e : Evidence) (c : Claim) :
    review check_4524668c2df9_10 e c = .matchesText ↔ applies check_4524668c2df9_10 e c :=
  matches_iff check_4524668c2df9_10 e c
example : tests check_4524668c2df9_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第二十四条（节选）　鼓励单位和个人将文献资料、纪念物品等红色资源捐赠或者出借给收藏研究单位。
鼓励事项
-/
def check_4524668c2df9_24 : Rule := ⟨.encourage, "", none, "单位和个人将文献资料、纪念物品等红色资源捐赠或者出借给收藏研究单位"⟩
theorem rule_4524668c2df9_24 (e : Evidence) (c : Claim) :
    review check_4524668c2df9_24 e c = .matchesText ↔ applies check_4524668c2df9_24 e c :=
  matches_iff check_4524668c2df9_24 e c
example : tests check_4524668c2df9_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
