import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第五十条（节选）　法制委员会、有关专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告，
报告报送要求
-/
def check_f3d48d5c2350_50 : Rule := ⟨"法制委员会、有关专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_f3d48d5c2350_50 (e : Evidence) :
    review check_f3d48d5c2350_50 e = .missing ↔ gap check_f3d48d5c2350_50 e :=
  gap_iff check_f3d48d5c2350_50 e
example : tests check_f3d48d5c2350_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
