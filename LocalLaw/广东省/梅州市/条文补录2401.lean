import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第十二条（节选）　提出年度立法计划建议，应当报送立法建议项目书，
报告报送要求
-/
def check_91a94061c1d1_12 : Rule := ⟨"提出年度立法计划建议，", none, "", none, .report, "报送", "立法建议项目书"⟩
theorem rule_91a94061c1d1_12 (e : Evidence) :
    review check_91a94061c1d1_12 e = .missing ↔ gap check_91a94061c1d1_12 e :=
  gap_iff check_91a94061c1d1_12 e
example : tests check_91a94061c1d1_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第十七条（节选）　市人民代表大会及其常务委员会编制的立法规划和年度立法计划应当抄送广东省人民代表大会常务委员会法制工作机构。
报告报送要求
-/
def check_91a94061c1d1_17 : Rule := ⟨"市人民代表大会及其常务委员会编制的立法规划和年度立法计划", none, "", none, .report, "抄送", "广东省人民代表大会常务委员会法制工作机构"⟩
theorem rule_91a94061c1d1_17 (e : Evidence) :
    review check_91a94061c1d1_17 e = .missing ↔ gap check_91a94061c1d1_17 e :=
  gap_iff check_91a94061c1d1_17 e
example : tests check_91a94061c1d1_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第五十三条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_91a94061c1d1_53 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_91a94061c1d1_53 (e : Evidence) :
    review check_91a94061c1d1_53 e = .missing ↔ gap check_91a94061c1d1_53 e :=
  gap_iff check_91a94061c1d1_53 e
example : tests check_91a94061c1d1_53 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第五十四条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_91a94061c1d1_54 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_91a94061c1d1_54 (e : Evidence) :
    review check_91a94061c1d1_54 e = .missing ↔ gap check_91a94061c1d1_54 e :=
  gap_iff check_91a94061c1d1_54 e
example : tests check_91a94061c1d1_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第十条（节选）　红色资源保护名录应当载明红色资源的名称、类别、产权归属、保护责任人、文化内涵、历史价值等内容；
登记备案要求
-/
def check_dc5c40e35aa3_10 : Rule := ⟨"红色资源保护名录", none, "", none, .register, "载明", "红色资源的名称、类别、产权归属、保护责任人、文化内涵、历史价值等内容"⟩
theorem rule_dc5c40e35aa3_10 (e : Evidence) :
    review check_dc5c40e35aa3_10 e = .missing ↔ gap check_dc5c40e35aa3_10 e :=
  gap_iff check_dc5c40e35aa3_10 e
example : tests check_dc5c40e35aa3_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
