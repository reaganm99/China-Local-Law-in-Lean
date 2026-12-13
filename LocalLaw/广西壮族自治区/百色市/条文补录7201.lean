import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第九条（节选）　停车场建设管理实行市、县（市、区）分级建设、分级管理。
制度运行与推行核对
-/
def check_d8bfaac483b1_9 : Rule :=
  ⟨"停车场建设管理", .stated, "", .operate, none, "市、县（市、区）分级建设、分级管理"⟩
theorem rule_d8bfaac483b1_9 (e : Evidence) :
    review check_d8bfaac483b1_9 e = .matched ↔ confirmed check_d8bfaac483b1_9 e :=
  matched_iff check_d8bfaac483b1_9 e
example : tests check_d8bfaac483b1_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第十四条（节选）　右江流域实行重点水污染物排放总量控制制度，
制度运行与推行核对
-/
def check_61ffad8d2e7d_14 : Rule :=
  ⟨"右江流域", .stated, "", .operate, none, "重点水污染物排放总量控制制度"⟩
theorem rule_61ffad8d2e7d_14 (e : Evidence) :
    review check_61ffad8d2e7d_14 e = .matched ↔ confirmed check_61ffad8d2e7d_14 e :=
  matched_iff check_61ffad8d2e7d_14 e
example : tests check_61ffad8d2e7d_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
