import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第三十二条（节选）　鼓励相关行业协会和动物保护、志愿服务及其他社会组织参与犬只收容、领养等活动。
鼓励事项
-/
def check_5e5821c84c33_32 : Rule := ⟨.encourage, "", none, "相关行业协会和动物保护、志愿服务及其他社会组织参与犬只收容、领养等活动"⟩
theorem rule_5e5821c84c33_32 (e : Evidence) (c : Claim) :
    review check_5e5821c84c33_32 e c = .matchesText ↔ applies check_5e5821c84c33_32 e c :=
  matches_iff check_5e5821c84c33_32 e c
example : tests check_5e5821c84c33_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第二十六条（节选）　鼓励使用风能、太阳能等清洁能源；
鼓励事项
-/
def check_c28a15f0abe8_26 : Rule := ⟨.encourage, "", none, "使用风能、太阳能等清洁能源"⟩
theorem rule_c28a15f0abe8_26 (e : Evidence) (c : Claim) :
    review check_c28a15f0abe8_26 e c = .matchesText ↔ applies check_c28a15f0abe8_26 e c :=
  matches_iff check_c28a15f0abe8_26 e c
example : tests check_c28a15f0abe8_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第十四条（节选）　鼓励企业采用高效冷却、洗涤、循环用水、废污水再生利用、高耗水生产工艺替代等节水工艺和技术。
鼓励事项
-/
def check_8e3948ef8961_14 : Rule := ⟨.encourage, "", none, "企业采用高效冷却、洗涤、循环用水、废污水再生利用、高耗水生产工艺替代等节水工艺和技术"⟩
theorem rule_8e3948ef8961_14 (e : Evidence) (c : Claim) :
    review check_8e3948ef8961_14 e c = .matchesText ↔ applies check_8e3948ef8961_14 e c :=
  matches_iff check_8e3948ef8961_14 e c
example : tests check_8e3948ef8961_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
