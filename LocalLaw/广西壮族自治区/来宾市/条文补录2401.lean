import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第四十五条（节选）　在审议法规案的过程中，专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
报告报送要求
-/
def check_7e25c278474b_45 : Rule := ⟨"在审议法规案的过程中，专门委员会之间对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_7e25c278474b_45 (e : Evidence) :
    review check_7e25c278474b_45 e = .missing ↔ gap check_7e25c278474b_45 e :=
  gap_iff check_7e25c278474b_45 e
example : tests check_7e25c278474b_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第四十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_7e25c278474b_46 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_7e25c278474b_46 (e : Evidence) :
    review check_7e25c278474b_46 e = .missing ↔ gap check_7e25c278474b_46 e :=
  gap_iff check_7e25c278474b_46 e
example : tests check_7e25c278474b_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
