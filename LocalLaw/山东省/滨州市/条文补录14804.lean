import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第十一条（节选）　生活垃圾分类投放实行管理责任人制度。
制度运行与推行核对
-/
def check_d22a4a909097_11 : Rule :=
  ⟨"生活垃圾分类投放", .stated, "", .operate, none, "管理责任人制度"⟩
theorem rule_d22a4a909097_11 (e : Evidence) :
    review check_d22a4a909097_11 e = .matched ↔ confirmed check_d22a4a909097_11 e :=
  matched_iff check_d22a4a909097_11 e
example : tests check_d22a4a909097_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
