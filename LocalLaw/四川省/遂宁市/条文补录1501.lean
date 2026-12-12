import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文节选
第十二条（节选）　鼓励建设停车楼、机械式立体停车库等集约化停车设施。
鼓励事项
-/
def check_fe72df39421f_12 : Rule := ⟨.encourage, "", none, "建设停车楼、机械式立体停车库等集约化停车设施"⟩
theorem rule_fe72df39421f_12 (e : Evidence) (c : Claim) :
    review check_fe72df39421f_12 e c = .matchesText ↔ applies check_fe72df39421f_12 e c :=
  matches_iff check_fe72df39421f_12 e c
example : tests check_fe72df39421f_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第十二条（节选）　鼓励机关和企事业单位对外开放卫生设施。
鼓励事项
-/
def check_7a4e2b8569ae_12 : Rule := ⟨.encourage, "", none, "机关和企事业单位对外开放卫生设施"⟩
theorem rule_7a4e2b8569ae_12 (e : Evidence) (c : Claim) :
    review check_7a4e2b8569ae_12 e c = .matchesText ↔ applies check_7a4e2b8569ae_12 e c :=
  matches_iff check_7a4e2b8569ae_12 e c
example : tests check_7a4e2b8569ae_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
