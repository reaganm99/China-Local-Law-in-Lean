import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第八条（节选）　鼓励单位和个人探索研发减少餐饮浪费的新途径、新方法、新业态。
鼓励事项
-/
def check_4bab1cb1801d_8 : Rule := ⟨.encourage, "", none, "单位和个人探索研发减少餐饮浪费的新途径、新方法、新业态"⟩
theorem rule_4bab1cb1801d_8 (e : Evidence) (c : Claim) :
    review check_4bab1cb1801d_8 e c = .matchesText ↔ applies check_4bab1cb1801d_8 e c :=
  matches_iff check_4bab1cb1801d_8 e c
example : tests check_4bab1cb1801d_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第二十二条（节选）　鼓励新媒体传播科学文明健康的饮食文化。
鼓励事项
-/
def check_4bab1cb1801d_22 : Rule := ⟨.encourage, "", none, "新媒体传播科学文明健康的饮食文化"⟩
theorem rule_4bab1cb1801d_22 (e : Evidence) (c : Claim) :
    review check_4bab1cb1801d_22 e c = .matchesText ↔ applies check_4bab1cb1801d_22 e c :=
  matches_iff check_4bab1cb1801d_22 e c
example : tests check_4bab1cb1801d_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第十三条（节选）　鼓励公民参加志愿服务活动。
鼓励事项
-/
def check_b6d9d8eb846f_13 : Rule := ⟨.encourage, "", none, "公民参加志愿服务活动"⟩
theorem rule_b6d9d8eb846f_13 (e : Evidence) (c : Claim) :
    review check_b6d9d8eb846f_13 e c = .matchesText ↔ applies check_b6d9d8eb846f_13 e c :=
  matches_iff check_b6d9d8eb846f_13 e c
example : tests check_b6d9d8eb846f_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
