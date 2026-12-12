import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第三条（节选）　有关机关、团体、组织提出立法项目建议，应当提交《立法项目建议书》，
报告报送要求
-/
def check_1f3ec6511c3a_3 : Rule := ⟨"有关机关、团体、组织提出立法项目建议，", none, "", none, .report, "提交", "《立法项目建议书》"⟩
theorem rule_1f3ec6511c3a_3 (e : Evidence) :
    review check_1f3ec6511c3a_3 e = .missing ↔ gap check_1f3ec6511c3a_3 e :=
  gap_iff check_1f3ec6511c3a_3 e
example : tests check_1f3ec6511c3a_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
