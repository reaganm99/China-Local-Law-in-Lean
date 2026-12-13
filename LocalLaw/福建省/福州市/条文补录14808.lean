import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第十一条（节选）　福州历史文化名城实行保护名录制度。
制度运行与推行核对
-/
def check_25f57fdafde8_11 : Rule :=
  ⟨"福州历史文化名城", .stated, "", .operate, none, "保护名录制度"⟩
theorem rule_25f57fdafde8_11 (e : Evidence) :
    review check_25f57fdafde8_11 e = .matched ↔ confirmed check_25f57fdafde8_11 e :=
  matched_iff check_25f57fdafde8_11 e
example : tests check_25f57fdafde8_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
