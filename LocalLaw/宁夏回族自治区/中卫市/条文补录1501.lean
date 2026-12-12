import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第七条（节选）　鼓励支持社会资本投资建设公共停车场。
鼓励与支持事项
-/
def check_be880f346a46_7 : Rule := ⟨.both, "", none, "社会资本投资建设公共停车场"⟩
theorem rule_be880f346a46_7 (e : Evidence) (c : Claim) :
    review check_be880f346a46_7 e c = .matchesText ↔ applies check_be880f346a46_7 e c :=
  matches_iff check_be880f346a46_7 e c
example : tests check_be880f346a46_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第二十八条（节选）　鼓励各类停车场在法定节日期间对外免费开放。
鼓励事项
-/
def check_be880f346a46_28 : Rule := ⟨.encourage, "", none, "各类停车场在法定节日期间对外免费开放"⟩
theorem rule_be880f346a46_28 (e : Evidence) (c : Claim) :
    review check_be880f346a46_28 e c = .matchesText ↔ applies check_be880f346a46_28 e c :=
  matches_iff check_be880f346a46_28 e c
example : tests check_be880f346a46_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第十九条（节选）　鼓励养犬人对饲养的犬只实施绝育措施。
鼓励事项
-/
def check_b8e19ce71264_19 : Rule := ⟨.encourage, "", none, "养犬人对饲养的犬只实施绝育措施"⟩
theorem rule_b8e19ce71264_19 (e : Evidence) (c : Claim) :
    review check_b8e19ce71264_19 e c = .matchesText ↔ applies check_b8e19ce71264_19 e c :=
  matches_iff check_b8e19ce71264_19 e c
example : tests check_b8e19ce71264_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第二十五条（节选）　鼓励具备条件的行业协会、动物保护组织、社会团体等开展犬只救助工作。
鼓励事项
-/
def check_b8e19ce71264_25 : Rule := ⟨.encourage, "", some "具备条件的", "行业协会、动物保护组织、社会团体等开展犬只救助工作"⟩
theorem rule_b8e19ce71264_25 (e : Evidence) (c : Claim) :
    review check_b8e19ce71264_25 e c = .matchesText ↔ applies check_b8e19ce71264_25 e c :=
  matches_iff check_b8e19ce71264_25 e c
example : tests check_b8e19ce71264_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第十六条（节选）　鼓励社会投资建设城乡供水设施。
鼓励事项
-/
def check_c4b1c1c3b9c8_16 : Rule := ⟨.encourage, "", none, "社会投资建设城乡供水设施"⟩
theorem rule_c4b1c1c3b9c8_16 (e : Evidence) (c : Claim) :
    review check_c4b1c1c3b9c8_16 e c = .matchesText ↔ applies check_c4b1c1c3b9c8_16 e c :=
  matches_iff check_c4b1c1c3b9c8_16 e c
example : tests check_c4b1c1c3b9c8_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第九条（节选）　鼓励和支持公民、法人和非法人组织以捐赠、资助、志愿服务等方式依法参与湿地保护。
鼓励与支持事项
-/
def check_cbccb66906a4_9 : Rule := ⟨.both, "", none, "公民、法人和非法人组织以捐赠、资助、志愿服务等方式依法参与湿地保护"⟩
theorem rule_cbccb66906a4_9 (e : Evidence) (c : Claim) :
    review check_cbccb66906a4_9 e c = .matchesText ↔ applies check_cbccb66906a4_9 e c :=
  matches_iff check_cbccb66906a4_9 e c
example : tests check_cbccb66906a4_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
