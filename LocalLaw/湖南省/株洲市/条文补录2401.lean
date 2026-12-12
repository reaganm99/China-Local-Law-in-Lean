import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第四十一条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_ed2baa808c77_41 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ed2baa808c77_41 (e : Evidence) :
    review check_ed2baa808c77_41 e = .missing ↔ gap check_ed2baa808c77_41 e :=
  gap_iff check_ed2baa808c77_41 e
example : tests check_ed2baa808c77_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第二条（节选）　市、县（市）人民政府应当将辖区内实施城市综合管理的其他区域的确定及调整情况通过政府网站等向社会公布。
公示公开要求
-/
def check_28ac0bec9152_2 : Rule := ⟨"市、县（市）人民政府", none, "将辖区内实施城市综合管理的其他区域的确定及调整情况通过政府网站等", some "向社会", .publish, "公布", ""⟩
theorem rule_28ac0bec9152_2 (e : Evidence) :
    review check_28ac0bec9152_2 e = .missing ↔ gap check_28ac0bec9152_2 e :=
  gap_iff check_28ac0bec9152_2 e
example : tests check_28ac0bec9152_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
