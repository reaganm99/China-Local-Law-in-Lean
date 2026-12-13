import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第四条（节选）　清水河流域建立协同保护工作机制。
制度建设动作核对
-/
def check_0c516cd0c8c6_4 : Rule :=
  ⟨"清水河流域", .stated, "", .establish, none, "协同保护工作机制"⟩
theorem rule_0c516cd0c8c6_4 (e : Evidence) :
    review check_0c516cd0c8c6_4 e = .matched ↔ confirmed check_0c516cd0c8c6_4 e :=
  matched_iff check_0c516cd0c8c6_4 e
example : tests check_0c516cd0c8c6_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
