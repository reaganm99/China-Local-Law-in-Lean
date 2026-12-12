import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第十条（节选）　鼓励自然人、法人和非法人组织对南汀河流域保护管理进行投资和捐赠。
鼓励事项
-/
def check_48c4a5102875_10 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织对南汀河流域保护管理进行投资和捐赠"⟩
theorem rule_48c4a5102875_10 (e : Evidence) (c : Claim) :
    review check_48c4a5102875_10 e c = .matchesText ↔ applies check_48c4a5102875_10 e c :=
  matches_iff check_48c4a5102875_10 e c
example : tests check_48c4a5102875_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第二十八条（节选）　鼓励和支持国家机关、社会团体、企业事业单位和其他组织结合实际向社会开放本单位卫生间、停车场、体育运动场馆等设施。
鼓励与支持事项
-/
def check_3a5fdf284e94_28 : Rule := ⟨.both, "", none, "国家机关、社会团体、企业事业单位和其他组织结合实际向社会开放本单位卫生间、停车场、体育运动场馆等设施"⟩
theorem rule_3a5fdf284e94_28 (e : Evidence) (c : Claim) :
    review check_3a5fdf284e94_28 e c = .matchesText ↔ applies check_3a5fdf284e94_28 e c :=
  matches_iff check_3a5fdf284e94_28 e c
example : tests check_3a5fdf284e94_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
