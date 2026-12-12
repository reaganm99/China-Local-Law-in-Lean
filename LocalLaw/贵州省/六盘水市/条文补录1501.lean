import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第八条（节选）　鼓励社会资本参与管廊的投资建设和运营维护。
鼓励事项
-/
def check_370a73ff2613_8 : Rule := ⟨.encourage, "", none, "社会资本参与管廊的投资建设和运营维护"⟩
theorem rule_370a73ff2613_8 (e : Evidence) (c : Claim) :
    review check_370a73ff2613_8 e c = .matchesText ↔ applies check_370a73ff2613_8 e c :=
  matches_iff check_370a73ff2613_8 e c
example : tests check_370a73ff2613_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第十四条（节选）　鼓励建设城市山体公园。
鼓励事项
-/
def check_32e302150251_14 : Rule := ⟨.encourage, "", none, "建设城市山体公园"⟩
theorem rule_32e302150251_14 (e : Evidence) (c : Claim) :
    review check_32e302150251_14 e c = .matchesText ↔ applies check_32e302150251_14 e c :=
  matches_iff check_32e302150251_14 e c
example : tests check_32e302150251_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第二十五条（节选）　鼓励再生资源回收经营者采用电话、互联网等方式提高可回收物投放、售卖的便捷性。
鼓励事项
-/
def check_df16c6745c49_25 : Rule := ⟨.encourage, "", none, "再生资源回收经营者采用电话、互联网等方式提高可回收物投放、售卖的便捷性"⟩
theorem rule_df16c6745c49_25 (e : Evidence) (c : Claim) :
    review check_df16c6745c49_25 e c = .matchesText ↔ applies check_df16c6745c49_25 e c :=
  matches_iff check_df16c6745c49_25 e c
example : tests check_df16c6745c49_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第三十二条（节选）　鼓励农村自建房使用装配式等绿色环保节能的新材料、新技术、新工艺。
鼓励事项
-/
def check_772b33a82ed0_32 : Rule := ⟨.encourage, "", none, "农村自建房使用装配式等绿色环保节能的新材料、新技术、新工艺"⟩
theorem rule_772b33a82ed0_32 (e : Evidence) (c : Claim) :
    review check_772b33a82ed0_32 e c = .matchesText ↔ applies check_772b33a82ed0_32 e c :=
  matches_iff check_772b33a82ed0_32 e c
example : tests check_772b33a82ed0_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第七条（节选）　鼓励社会各界、个人捐资或者投资参与水城河的治理、保护和开发利用。
鼓励事项
-/
def check_39885dfe01e3_7 : Rule := ⟨.encourage, "", none, "社会各界、个人捐资或者投资参与水城河的治理、保护和开发利用"⟩
theorem rule_39885dfe01e3_7 (e : Evidence) (c : Claim) :
    review check_39885dfe01e3_7 e c = .matchesText ↔ applies check_39885dfe01e3_7 e c :=
  matches_iff check_39885dfe01e3_7 e c
example : tests check_39885dfe01e3_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
