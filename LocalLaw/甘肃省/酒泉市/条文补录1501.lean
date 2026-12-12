import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第七条（节选）　鼓励应用绿色施工、装配式建筑等新技术应用。
鼓励事项
-/
def check_331d1c6e4aec_7 : Rule := ⟨.encourage, "", none, "应用绿色施工、装配式建筑等新技术应用"⟩
theorem rule_331d1c6e4aec_7 (e : Evidence) (c : Claim) :
    review check_331d1c6e4aec_7 e c = .matchesText ↔ applies check_331d1c6e4aec_7 e c :=
  matches_iff check_331d1c6e4aec_7 e c
example : tests check_331d1c6e4aec_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第五条（节选）　鼓励、支持企事业单位和其他生产经营者研发、推广先进适用的扬尘污染防治新技术、新工艺、新装备、新材料。
鼓励与支持事项
-/
def check_7b82deb6ddfb_5 : Rule := ⟨.both, "", none, "企事业单位和其他生产经营者研发、推广先进适用的扬尘污染防治新技术、新工艺、新装备、新材料"⟩
theorem rule_7b82deb6ddfb_5 (e : Evidence) (c : Claim) :
    review check_7b82deb6ddfb_5 e c = .matchesText ↔ applies check_7b82deb6ddfb_5 e c :=
  matches_iff check_7b82deb6ddfb_5 e c
example : tests check_7b82deb6ddfb_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第三十五条（节选）　鼓励电动车所有人购买车辆第三者责任险、人身意外伤害险和财产损失险等保险；
鼓励事项
-/
def check_dd769864939c_35 : Rule := ⟨.encourage, "", none, "电动车所有人购买车辆第三者责任险、人身意外伤害险和财产损失险等保险"⟩
theorem rule_dd769864939c_35 (e : Evidence) (c : Claim) :
    review check_dd769864939c_35 e c = .matchesText ↔ applies check_dd769864939c_35 e c :=
  matches_iff check_dd769864939c_35 e c
example : tests check_dd769864939c_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
