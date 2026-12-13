import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第五条（节选）　市、县（区）建立红色资源保护和传承联席会议制度，
制度建设动作核对
-/
def check_1358dffe842e_5 : Rule :=
  ⟨"市、县（区）", .stated, "", .establish, none, "红色资源保护和传承联席会议制度"⟩
theorem rule_1358dffe842e_5 (e : Evidence) :
    review check_1358dffe842e_5 e = .matched ↔ confirmed check_1358dffe842e_5 e :=
  matched_iff check_1358dffe842e_5 e
example : tests check_1358dffe842e_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
