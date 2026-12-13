import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第八条（节选）　省、设区的市、县（市、区）建立红色资源保护传承工作协调机制，
制度建设动作核对
-/
def check_a0a93f3d2fce_8 : Rule :=
  ⟨"省、设区的市、县（市、区）", .stated, "", .establish, none, "红色资源保护传承工作协调机制"⟩
theorem rule_a0a93f3d2fce_8 (e : Evidence) :
    review check_a0a93f3d2fce_8 e = .matched ↔ confirmed check_a0a93f3d2fce_8 e :=
  matched_iff check_a0a93f3d2fce_8 e
example : tests check_a0a93f3d2fce_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
