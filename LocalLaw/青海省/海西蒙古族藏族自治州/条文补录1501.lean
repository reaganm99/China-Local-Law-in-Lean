import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第十八条（节选）　鼓励城乡居民使用节水型生活用水设备和器具。
鼓励事项
-/
def check_0c97cf09bbbb_18 : Rule := ⟨.encourage, "", none, "城乡居民使用节水型生活用水设备和器具"⟩
theorem rule_0c97cf09bbbb_18 (e : Evidence) (c : Claim) :
    review check_0c97cf09bbbb_18 e c = .matchesText ↔ applies check_0c97cf09bbbb_18 e c :=
  matches_iff check_0c97cf09bbbb_18 e c
example : tests check_0c97cf09bbbb_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第三条（节选）　鼓励村、社区建设微型消防站。
鼓励事项
-/
def check_edf68f6de4a6_3 : Rule := ⟨.encourage, "", none, "村、社区建设微型消防站"⟩
theorem rule_edf68f6de4a6_3 (e : Evidence) (c : Claim) :
    review check_edf68f6de4a6_3 e c = .matchesText ↔ applies check_edf68f6de4a6_3 e c :=
  matches_iff check_edf68f6de4a6_3 e c
example : tests check_edf68f6de4a6_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第三十九条（节选）　鼓励和支持志愿者在宣传推介、信息咨询、翻译接待、秩序维护、应急救援、文明督导、向导指引等方面提供志愿服务。
鼓励与支持事项
-/
def check_4c63a627c2ee_39 : Rule := ⟨.both, "", none, "志愿者在宣传推介、信息咨询、翻译接待、秩序维护、应急救援、文明督导、向导指引等方面提供志愿服务"⟩
theorem rule_4c63a627c2ee_39 (e : Evidence) (c : Claim) :
    review check_4c63a627c2ee_39 e c = .matchesText ↔ applies check_4c63a627c2ee_39 e c :=
  matches_iff check_4c63a627c2ee_39 e c
example : tests check_4c63a627c2ee_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
