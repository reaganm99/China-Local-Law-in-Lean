import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第四十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_797c8ad1598d_41 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_797c8ad1598d_41 (e : Evidence) :
    review check_797c8ad1598d_41 e = .missing ↔ gap check_797c8ad1598d_41 e :=
  gap_iff check_797c8ad1598d_41 e
example : tests check_797c8ad1598d_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第十八条（节选）　湿地名录应当载明湿地的名称、地理位置、面积、范围、保护级别、类型以及保护内容、标准、责任单位等事项。
登记备案要求
-/
def check_68bcc2768834_18 : Rule := ⟨"湿地名录", none, "", none, .register, "载明", "湿地的名称、地理位置、面积、范围、保护级别、类型以及保护内容、标准、责任单位等事项"⟩
theorem rule_68bcc2768834_18 (e : Evidence) :
    review check_68bcc2768834_18 e = .missing ↔ gap check_68bcc2768834_18 e :=
  gap_iff check_68bcc2768834_18 e
example : tests check_68bcc2768834_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第五十八条（节选）　市、县（区）人民政府及其有关部门应当依法公开黄河三角洲生态保护与修复相关信息，
公示公开要求
-/
def check_5658314f30bb_58 : Rule := ⟨"市、县（区）人民政府及其有关部门", some "依法", "", none, .publish, "公开", "黄河三角洲生态保护与修复相关信息"⟩
theorem rule_5658314f30bb_58 (e : Evidence) :
    review check_5658314f30bb_58 e = .missing ↔ gap check_5658314f30bb_58 e :=
  gap_iff check_5658314f30bb_58 e
example : tests check_5658314f30bb_58 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
