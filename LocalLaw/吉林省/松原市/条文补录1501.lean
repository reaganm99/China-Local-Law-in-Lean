import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第三十九条（节选）　鼓励使用环保农用薄膜等环保产品。
鼓励事项
-/
def check_9ba7285563b9_39 : Rule := ⟨.encourage, "", none, "使用环保农用薄膜等环保产品"⟩
theorem rule_9ba7285563b9_39 (e : Evidence) (c : Claim) :
    review check_9ba7285563b9_39 e c = .matchesText ↔ applies check_9ba7285563b9_39 e c :=
  matches_iff check_9ba7285563b9_39 e c
example : tests check_9ba7285563b9_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第十三条（节选）　鼓励成立志愿者车队和支农服务队。
鼓励事项
-/
def check_76077ec60450_13 : Rule := ⟨.encourage, "", none, "成立志愿者车队和支农服务队"⟩
theorem rule_76077ec60450_13 (e : Evidence) (c : Claim) :
    review check_76077ec60450_13 e c = .matchesText ↔ applies check_76077ec60450_13 e c :=
  matches_iff check_76077ec60450_13 e c
example : tests check_76077ec60450_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第三十条（节选）　鼓励相关行业协会、动物保护组织以及其他社会团体参与养犬管理活动。
鼓励事项
-/
def check_3a41ff4b21d5_30 : Rule := ⟨.encourage, "", none, "相关行业协会、动物保护组织以及其他社会团体参与养犬管理活动"⟩
theorem rule_3a41ff4b21d5_30 (e : Evidence) (c : Claim) :
    review check_3a41ff4b21d5_30 e c = .matchesText ↔ applies check_3a41ff4b21d5_30 e c :=
  matches_iff check_3a41ff4b21d5_30 e c
example : tests check_3a41ff4b21d5_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第八条（节选）　鼓励公民、法人和其他组织通过认种认养、捐资捐物、志愿服务等方式依法参与公园和广场的建设、保护和管理。
鼓励事项
-/
def check_eabaa9c45c24_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过认种认养、捐资捐物、志愿服务等方式依法参与公园和广场的建设、保护和管理"⟩
theorem rule_eabaa9c45c24_8 (e : Evidence) (c : Claim) :
    review check_eabaa9c45c24_8 e c = .matchesText ↔ applies check_eabaa9c45c24_8 e c :=
  matches_iff check_eabaa9c45c24_8 e c
example : tests check_eabaa9c45c24_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第十七条（节选）　鼓励取得建筑垃圾处置核准文件的运输单位规模化、集约化经营。
鼓励事项
-/
def check_3ab3ac688d78_17 : Rule := ⟨.encourage, "", none, "取得建筑垃圾处置核准文件的运输单位规模化、集约化经营"⟩
theorem rule_3ab3ac688d78_17 (e : Evidence) (c : Claim) :
    review check_3ab3ac688d78_17 e c = .matchesText ↔ applies check_3ab3ac688d78_17 e c :=
  matches_iff check_3ab3ac688d78_17 e c
example : tests check_3ab3ac688d78_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第十九条（节选）　鼓励单位和个人参加扶老、助残、济困、助学、赈灾、医疗救助等慈善公益活动。
鼓励事项
-/
def check_6158e2e1cca6_19 : Rule := ⟨.encourage, "", none, "单位和个人参加扶老、助残、济困、助学、赈灾、医疗救助等慈善公益活动"⟩
theorem rule_6158e2e1cca6_19 (e : Evidence) (c : Claim) :
    review check_6158e2e1cca6_19 e c = .matchesText ↔ applies check_6158e2e1cca6_19 e c :=
  matches_iff check_6158e2e1cca6_19 e c
example : tests check_6158e2e1cca6_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
