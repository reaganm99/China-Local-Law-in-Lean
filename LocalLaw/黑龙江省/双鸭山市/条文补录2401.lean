import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第二条（节选）　市、县（区）人民政府应当将辖区内实施城市综合管理的其他区域的确定及调整情况通过政府网站等向社会公布。
公示公开要求
-/
def check_b51ae05c5074_2 : Rule := ⟨"市、县（区）人民政府", none, "将辖区内实施城市综合管理的其他区域的确定及调整情况通过政府网站等", some "向社会", .publish, "公布", ""⟩
theorem rule_b51ae05c5074_2 (e : Evidence) :
    review check_b51ae05c5074_2 e = .missing ↔ gap check_b51ae05c5074_2 e :=
  gap_iff check_b51ae05c5074_2 e
example : tests check_b51ae05c5074_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
