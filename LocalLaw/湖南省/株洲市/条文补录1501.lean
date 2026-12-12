import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第十五条（节选）　鼓励使用青、灰、白等色调。
鼓励事项
-/
def check_ae0edef0af31_15 : Rule := ⟨.encourage, "", none, "使用青、灰、白等色调"⟩
theorem rule_ae0edef0af31_15 (e : Evidence) (c : Claim) :
    review check_ae0edef0af31_15 e c = .matchesText ↔ applies check_ae0edef0af31_15 e c :=
  matches_iff check_ae0edef0af31_15 e c
example : tests check_ae0edef0af31_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第十九条（节选）　鼓励村、村民小组实行物业管理。
鼓励事项
-/
def check_ae0edef0af31_19 : Rule := ⟨.encourage, "", none, "村、村民小组实行物业管理"⟩
theorem rule_ae0edef0af31_19 (e : Evidence) (c : Claim) :
    review check_ae0edef0af31_19 e c = .matchesText ↔ applies check_ae0edef0af31_19 e c :=
  matches_iff check_ae0edef0af31_19 e c
example : tests check_ae0edef0af31_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第五条（节选）　鼓励业主、志愿者等参与整治。
鼓励事项
-/
def check_e46247ea50f9_5 : Rule := ⟨.encourage, "", none, "业主、志愿者等参与整治"⟩
theorem rule_e46247ea50f9_5 (e : Evidence) (c : Claim) :
    review check_e46247ea50f9_5 e c = .matchesText ↔ applies check_e46247ea50f9_5 e c :=
  matches_iff check_e46247ea50f9_5 e c
example : tests check_e46247ea50f9_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第十九条（节选）　鼓励建设林荫道路、林荫广场、林荫停车场；
鼓励事项
-/
def check_28ac0bec9152_19 : Rule := ⟨.encourage, "", none, "建设林荫道路、林荫广场、林荫停车场"⟩
theorem rule_28ac0bec9152_19 (e : Evidence) (c : Claim) :
    review check_28ac0bec9152_19 e c = .matchesText ↔ applies check_28ac0bec9152_19 e c :=
  matches_iff check_28ac0bec9152_19 e c
example : tests check_28ac0bec9152_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第七条（节选）　鼓励自媒体创作、传播积极健康、崇德向善的文化产品。
鼓励事项
-/
def check_f4e8343e0238_7 : Rule := ⟨.encourage, "", none, "自媒体创作、传播积极健康、崇德向善的文化产品"⟩
theorem rule_f4e8343e0238_7 (e : Evidence) (c : Claim) :
    review check_f4e8343e0238_7 e c = .matchesText ↔ applies check_f4e8343e0238_7 e c :=
  matches_iff check_f4e8343e0238_7 e c
example : tests check_f4e8343e0238_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
