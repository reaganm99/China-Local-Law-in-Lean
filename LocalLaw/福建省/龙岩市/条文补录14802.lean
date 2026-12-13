import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第二十六条（节选）　互联网租赁电动自行车实行总量控制制度。
制度运行与推行核对
-/
def check_0d4b833aeb67_26 : Rule :=
  ⟨"互联网租赁电动自行车", .stated, "", .operate, none, "总量控制制度"⟩
theorem rule_0d4b833aeb67_26 (e : Evidence) :
    review check_0d4b833aeb67_26 e = .matched ↔ confirmed check_0d4b833aeb67_26 e :=
  matched_iff check_0d4b833aeb67_26 e
example : tests check_0d4b833aeb67_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
