import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第三十八条（节选）　本市人民政府与安康市人民政府共同建立汉江流域跨行政区域协调联动机制，
制度建设动作核对
-/
def check_119ab8d99c60_38 : Rule :=
  ⟨"本市人民政府与安康市人民政府", .stated, "共同", .establish, none, "汉江流域跨行政区域协调联动机制"⟩
theorem rule_119ab8d99c60_38 (e : Evidence) :
    review check_119ab8d99c60_38 e = .matched ↔ confirmed check_119ab8d99c60_38 e :=
  matched_iff check_119ab8d99c60_38 e
example : tests check_119ab8d99c60_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
