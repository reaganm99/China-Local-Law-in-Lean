import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第十三条（节选）　本市行政区域内的市政公用管道燃气实行特许经营制度。
制度运行与推行核对
-/
def check_0193af348d4b_13 : Rule :=
  ⟨"本市行政区域内的市政公用管道燃气", .stated, "", .operate, none, "特许经营制度"⟩
theorem rule_0193af348d4b_13 (e : Evidence) :
    review check_0193af348d4b_13 e = .matched ↔ confirmed check_0193af348d4b_13 e :=
  matched_iff check_0193af348d4b_13 e
example : tests check_0193af348d4b_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第十一条（节选）　本市实行饮用水水源保护区制度。
制度运行与推行核对
-/
def check_a65a7667c67c_11 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "饮用水水源保护区制度"⟩
theorem rule_a65a7667c67c_11 (e : Evidence) :
    review check_a65a7667c67c_11 e = .matched ↔ confirmed check_a65a7667c67c_11 e :=
  matched_iff check_a65a7667c67c_11 e
example : tests check_a65a7667c67c_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
