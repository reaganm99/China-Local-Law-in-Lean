import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第二十八条（节选）　生活垃圾分类投放实行管理责任人制度。
制度运行与推行核对
-/
def check_df16c6745c49_28 : Rule :=
  ⟨"生活垃圾分类投放", .stated, "", .operate, none, "管理责任人制度"⟩
theorem rule_df16c6745c49_28 (e : Evidence) :
    review check_df16c6745c49_28 e = .matched ↔ confirmed check_df16c6745c49_28 e :=
  matched_iff check_df16c6745c49_28 e
example : tests check_df16c6745c49_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第二十四条（节选）　水城河流域实行重点水污染物排放总量控制制度。
制度运行与推行核对
-/
def check_39885dfe01e3_24 : Rule :=
  ⟨"水城河流域", .stated, "", .operate, none, "重点水污染物排放总量控制制度"⟩
theorem rule_39885dfe01e3_24 (e : Evidence) :
    review check_39885dfe01e3_24 e = .matched ↔ confirmed check_39885dfe01e3_24 e :=
  matched_iff check_39885dfe01e3_24 e
example : tests check_39885dfe01e3_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
