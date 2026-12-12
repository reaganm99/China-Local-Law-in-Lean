import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第十六条（节选）　鼓励推广绿色建筑。
鼓励事项
-/
def check_60a7b5b6846c_16 : Rule := ⟨.encourage, "", none, "推广绿色建筑"⟩
theorem rule_60a7b5b6846c_16 (e : Evidence) (c : Claim) :
    review check_60a7b5b6846c_16 e c = .matchesText ↔ applies check_60a7b5b6846c_16 e c :=
  matches_iff check_60a7b5b6846c_16 e c
example : tests check_60a7b5b6846c_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第三十条（节选）　鼓励机关、企事业和商业服务窗口单位的公用厕所在工作（营业）时间免费对外开放。
鼓励事项
-/
def check_4d364b380e72_30 : Rule := ⟨.encourage, "", none, "机关、企事业和商业服务窗口单位的公用厕所在工作（营业）时间免费对外开放"⟩
theorem rule_4d364b380e72_30 (e : Evidence) (c : Claim) :
    review check_4d364b380e72_30 e c = .matchesText ↔ applies check_4d364b380e72_30 e c :=
  matches_iff check_4d364b380e72_30 e c
example : tests check_4d364b380e72_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第十四条（节选）　鼓励支持引导民间开展祭舜活动。
鼓励与支持事项
-/
def check_cf17ff6df55b_14 : Rule := ⟨.both, "", none, "引导民间开展祭舜活动"⟩
theorem rule_cf17ff6df55b_14 (e : Evidence) (c : Claim) :
    review check_cf17ff6df55b_14 e c = .matchesText ↔ applies check_cf17ff6df55b_14 e c :=
  matches_iff check_cf17ff6df55b_14 e c
example : tests check_cf17ff6df55b_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
