import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第十一条（节选）　剑门蜀道保护建立名录制度，
制度建设动作核对
-/
def check_d683bfa29475_11 : Rule :=
  ⟨"剑门蜀道保护", .stated, "", .establish, none, "名录制度"⟩
theorem rule_d683bfa29475_11 (e : Evidence) :
    review check_d683bfa29475_11 e = .matched ↔ confirmed check_d683bfa29475_11 e :=
  matched_iff check_d683bfa29475_11 e
example : tests check_d683bfa29475_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第三条（节选）　饮用水水源地实行饮用水水源保护区制度。
制度运行与推行核对
-/
def check_8c227f46cd81_3 : Rule :=
  ⟨"饮用水水源地", .stated, "", .operate, none, "饮用水水源保护区制度"⟩
theorem rule_8c227f46cd81_3 (e : Evidence) :
    review check_8c227f46cd81_3 e = .matched ↔ confirmed check_8c227f46cd81_3 e :=
  matched_iff check_8c227f46cd81_3 e
example : tests check_8c227f46cd81_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
