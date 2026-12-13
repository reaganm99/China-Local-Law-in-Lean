import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第三十六条（节选）　本市完善农业机械安全监督管理体系，
制度建设动作核对
-/
def check_7a1870422274_36 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "农业机械安全监督管理体系"⟩
theorem rule_7a1870422274_36 (e : Evidence) :
    review check_7a1870422274_36 e = .matched ↔ confirmed check_7a1870422274_36 e :=
  matched_iff check_7a1870422274_36 e
example : tests check_7a1870422274_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
