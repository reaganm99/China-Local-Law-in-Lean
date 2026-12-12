import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第二十六条（节选）　质量保修的内容和期限应当在工程合同中载明。
登记备案要求
-/
def check_0b7d940cc60a_26 : Rule := ⟨"质量保修的内容和期限", none, "在工程合同中", none, .register, "载明", ""⟩
theorem rule_0b7d940cc60a_26 (e : Evidence) :
    review check_0b7d940cc60a_26 e = .missing ↔ gap check_0b7d940cc60a_26 e :=
  gap_iff check_0b7d940cc60a_26 e
example : tests check_0b7d940cc60a_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第七条（节选）　考核办法由市生态环境主管部门会同市政府有关部门制定，考核结果应当向社会公开。
公示公开要求
-/
def check_d40a66d9fc36_7 : Rule := ⟨"考核办法由市生态环境主管部门会同市政府有关部门制定，考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_d40a66d9fc36_7 (e : Evidence) :
    review check_d40a66d9fc36_7 e = .missing ↔ gap check_d40a66d9fc36_7 e :=
  gap_iff check_d40a66d9fc36_7 e
example : tests check_d40a66d9fc36_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第九条（节选）　申请技术合同认定登记，应当提交完整的书面技术合同文本以及其他相关材料。
报告报送要求
-/
def check_2b88db53c693_9 : Rule := ⟨"申请技术合同认定登记，", none, "", none, .report, "提交", "完整的书面技术合同文本以及其他相关材料"⟩
theorem rule_2b88db53c693_9 (e : Evidence) :
    review check_2b88db53c693_9 e = .missing ↔ gap check_2b88db53c693_9 e :=
  gap_iff check_2b88db53c693_9 e
example : tests check_2b88db53c693_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第二十五条（节选）　验收结果和整改意见应当向本级人民政府报告。
报告报送要求
-/
def check_cab53316512f_25 : Rule := ⟨"验收结果和整改意见", none, "向本级人民政府", none, .report, "报告", ""⟩
theorem rule_cab53316512f_25 (e : Evidence) :
    review check_cab53316512f_25 e = .missing ↔ gap check_cab53316512f_25 e :=
  gap_iff check_cab53316512f_25 e
example : tests check_cab53316512f_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第十六条（节选）　重点用能的单位，每年应当向市节能主管部门报告年度能源利用状况，
报告报送要求
-/
def check_8849bf7d82dd_16 : Rule := ⟨"重点用能的单位，每年", none, "向市节能主管部门", none, .report, "报告", "年度能源利用状况"⟩
theorem rule_8849bf7d82dd_16 (e : Evidence) :
    review check_8849bf7d82dd_16 e = .missing ↔ gap check_8849bf7d82dd_16 e :=
  gap_iff check_8849bf7d82dd_16 e
example : tests check_8849bf7d82dd_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
