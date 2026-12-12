import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第十二条（节选）　提出年度立法计划项目建议的，应当报送立法项目建议书，
报告报送要求
-/
def check_03071e0ac407_12 : Rule := ⟨"提出年度立法计划项目建议的，", none, "", none, .report, "报送", "立法项目建议书"⟩
theorem rule_03071e0ac407_12 (e : Evidence) :
    review check_03071e0ac407_12 e = .missing ↔ gap check_03071e0ac407_12 e :=
  gap_iff check_03071e0ac407_12 e
example : tests check_03071e0ac407_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第十六条（节选）　立法规划和年度立法计划应当抄送省人民代表大会常务委员会法制工作委员会。
报告报送要求
-/
def check_03071e0ac407_16 : Rule := ⟨"立法规划和年度立法计划", none, "", none, .report, "抄送", "省人民代表大会常务委员会法制工作委员会"⟩
theorem rule_03071e0ac407_16 (e : Evidence) :
    review check_03071e0ac407_16 e = .missing ↔ gap check_03071e0ac407_16 e :=
  gap_iff check_03071e0ac407_16 e
example : tests check_03071e0ac407_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第五十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_03071e0ac407_56 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_03071e0ac407_56 (e : Evidence) :
    review check_03071e0ac407_56 e = .missing ↔ gap check_03071e0ac407_56 e :=
  gap_iff check_03071e0ac407_56 e
example : tests check_03071e0ac407_56 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第五十七条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_03071e0ac407_57 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_03071e0ac407_57 (e : Evidence) :
    review check_03071e0ac407_57 e = .missing ↔ gap check_03071e0ac407_57 e :=
  gap_iff check_03071e0ac407_57 e
example : tests check_03071e0ac407_57 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第七十九条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_03071e0ac407_79 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_03071e0ac407_79 (e : Evidence) :
    review check_03071e0ac407_79 e = .missing ↔ gap check_03071e0ac407_79 e :=
  gap_iff check_03071e0ac407_79 e
example : tests check_03071e0ac407_79 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第十条（节选）　红色文化资源保护名录应当载明红色文化资源的名称、类别、产权归属、保护责任人、文化内涵、历史价值等内容；
登记备案要求
-/
def check_c27a8ab3f674_10 : Rule := ⟨"红色文化资源保护名录", none, "", none, .register, "载明", "红色文化资源的名称、类别、产权归属、保护责任人、文化内涵、历史价值等内容"⟩
theorem rule_c27a8ab3f674_10 (e : Evidence) :
    review check_c27a8ab3f674_10 e = .missing ↔ gap check_c27a8ab3f674_10 e :=
  gap_iff check_c27a8ab3f674_10 e
example : tests check_c27a8ab3f674_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
