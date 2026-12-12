import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第五十条（节选）　市、县（市、区）人民代表大会常务委员会应当通过听取和审议优化营商环境专项工作报告，
报告报送要求
-/
def check_5ba6611f49a4_50 : Rule := ⟨"市、县（市、区）人民代表大会常务委员会", none, "通过听取和审议优化营商环境专项工作", none, .report, "报告", ""⟩
theorem rule_5ba6611f49a4_50 (e : Evidence) :
    review check_5ba6611f49a4_50 e = .missing ↔ gap check_5ba6611f49a4_50 e :=
  gap_iff check_5ba6611f49a4_50 e
example : tests check_5ba6611f49a4_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第三十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_6cb0dcf265d9_32 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_6cb0dcf265d9_32 (e : Evidence) :
    review check_6cb0dcf265d9_32 e = .missing ↔ gap check_6cb0dcf265d9_32 e :=
  gap_iff check_6cb0dcf265d9_32 e
example : tests check_6cb0dcf265d9_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
