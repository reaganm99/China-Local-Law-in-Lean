import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第七条（节选）　本市公共资源交易实行目录管理，
制度运行与推行核对
-/
def check_ce3e65f7da7d_7 : Rule :=
  ⟨"本市公共资源交易", .stated, "", .operate, none, "目录管理"⟩
theorem rule_ce3e65f7da7d_7 (e : Evidence) :
    review check_ce3e65f7da7d_7 e = .matched ↔ confirmed check_ce3e65f7da7d_7 e :=
  matched_iff check_ce3e65f7da7d_7 e
example : tests check_ce3e65f7da7d_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第四十条（节选）　市容行政主管部门对城市生活、生产、经营、施工中产生的垃圾实行统一管理，
制度运行与推行核对
-/
def check_8c9f6a70c9f2_40 : Rule :=
  ⟨"市容行政主管部门对城市生活、生产、经营、施工中产生的垃圾", .stated, "", .operate, none, "统一管理"⟩
theorem rule_8c9f6a70c9f2_40 (e : Evidence) :
    review check_8c9f6a70c9f2_40 e = .matched ↔ confirmed check_8c9f6a70c9f2_40 e :=
  matched_iff check_8c9f6a70c9f2_40 e
example : tests check_8c9f6a70c9f2_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第三十二条（节选）　学前教育机构实行等级评估制度，
制度运行与推行核对
-/
def check_ce006ee71984_32 : Rule :=
  ⟨"学前教育机构", .stated, "", .operate, none, "等级评估制度"⟩
theorem rule_ce006ee71984_32 (e : Evidence) :
    review check_ce006ee71984_32 e = .matched ↔ confirmed check_ce006ee71984_32 e :=
  matched_iff check_ce006ee71984_32 e
example : tests check_ce006ee71984_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第十六条（节选）　行政执法部门实行行政执法信息公示制度，
制度运行与推行核对
-/
def check_ab71613475ed_16 : Rule :=
  ⟨"行政执法部门", .stated, "", .operate, none, "行政执法信息公示制度"⟩
theorem rule_ab71613475ed_16 (e : Evidence) :
    review check_ab71613475ed_16 e = .matched ↔ confirmed check_ab71613475ed_16 e :=
  matched_iff check_ab71613475ed_16 e
example : tests check_ab71613475ed_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
