import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第二十三条（节选）　鼓励机关、企业事业单位在夜间、休息日、节假日开放停车场所。
鼓励事项
-/
def check_1ad5a704dfeb_23 : Rule := ⟨.encourage, "", none, "机关、企业事业单位在夜间、休息日、节假日开放停车场所"⟩
theorem rule_1ad5a704dfeb_23 (e : Evidence) (c : Claim) :
    review check_1ad5a704dfeb_23 e c = .matchesText ↔ applies check_1ad5a704dfeb_23 e c :=
  matches_iff check_1ad5a704dfeb_23 e c
example : tests check_1ad5a704dfeb_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第十条（节选）　鼓励和支持个人参加市容和环境卫生志愿服务、公益活动。
鼓励与支持事项
-/
def check_54cd20e80166_10 : Rule := ⟨.both, "", none, "个人参加市容和环境卫生志愿服务、公益活动"⟩
theorem rule_54cd20e80166_10 (e : Evidence) (c : Claim) :
    review check_54cd20e80166_10 e c = .matchesText ↔ applies check_54cd20e80166_10 e c :=
  matches_iff check_54cd20e80166_10 e c
example : tests check_54cd20e80166_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
