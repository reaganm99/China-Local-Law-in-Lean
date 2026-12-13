import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第十条（节选）　用水实行总量控制和定额管理相结合的制度。
制度运行与推行核对
-/
def check_4e54edfe860c_10 : Rule :=
  ⟨"用水", .stated, "", .operate, none, "总量控制和定额管理相结合的制度"⟩
theorem rule_4e54edfe860c_10 (e : Evidence) :
    review check_4e54edfe860c_10 e = .matched ↔ confirmed check_4e54edfe860c_10 e :=
  matched_iff check_4e54edfe860c_10 e
example : tests check_4e54edfe860c_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
