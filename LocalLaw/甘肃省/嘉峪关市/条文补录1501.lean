import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第十条（节选）　鼓励单位和个人为环境卫生作业人员免费提供临时休息、餐饮、降温避暑、取暖御寒等便利服务。
鼓励事项
-/
def check_67478a49b90c_10 : Rule := ⟨.encourage, "", none, "单位和个人为环境卫生作业人员免费提供临时休息、餐饮、降温避暑、取暖御寒等便利服务"⟩
theorem rule_67478a49b90c_10 (e : Evidence) (c : Claim) :
    review check_67478a49b90c_10 e c = .matchesText ↔ applies check_67478a49b90c_10 e c :=
  matches_iff check_67478a49b90c_10 e c
example : tests check_67478a49b90c_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第二十八条（节选）　鼓励村民委员会将绿化工作纳入村规民约。
鼓励事项
-/
def check_8abb29f24d27_28 : Rule := ⟨.encourage, "", none, "村民委员会将绿化工作纳入村规民约"⟩
theorem rule_8abb29f24d27_28 (e : Evidence) (c : Claim) :
    review check_8abb29f24d27_28 e c = .matchesText ↔ applies check_8abb29f24d27_28 e c :=
  matches_iff check_8abb29f24d27_28 e c
example : tests check_8abb29f24d27_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
