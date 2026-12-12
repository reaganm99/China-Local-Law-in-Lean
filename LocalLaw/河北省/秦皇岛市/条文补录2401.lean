import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第十条（节选）　提出年度立法计划建议应当报送立法建议项目书，
报告报送要求
-/
def check_cc8a510eee99_10 : Rule := ⟨"提出年度立法计划建议", none, "", none, .report, "报送", "立法建议项目书"⟩
theorem rule_cc8a510eee99_10 (e : Evidence) :
    review check_cc8a510eee99_10 e = .missing ↔ gap check_cc8a510eee99_10 e :=
  gap_iff check_cc8a510eee99_10 e
example : tests check_cc8a510eee99_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第四十四条（节选）　征求、听取意见和论证、听证情况应当向常务委员会报告。
报告报送要求
-/
def check_cc8a510eee99_44 : Rule := ⟨"征求、听取意见和论证、听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_cc8a510eee99_44 (e : Evidence) :
    review check_cc8a510eee99_44 e = .missing ↔ gap check_cc8a510eee99_44 e :=
  gap_iff check_cc8a510eee99_44 e
example : tests check_cc8a510eee99_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第五十一条（节选）　市人民代表大会及其常务委员会制定的地方性法规，应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_cc8a510eee99_51 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_cc8a510eee99_51 (e : Evidence) :
    review check_cc8a510eee99_51 e = .missing ↔ gap check_cc8a510eee99_51 e :=
  gap_iff check_cc8a510eee99_51 e
example : tests check_cc8a510eee99_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第五十八条（节选）　常务委员会通过的地方性法规解释，应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_cc8a510eee99_58 : Rule := ⟨"常务委员会通过的地方性法规解释，", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_cc8a510eee99_58 (e : Evidence) :
    review check_cc8a510eee99_58 e = .missing ↔ gap check_cc8a510eee99_58 e :=
  gap_iff check_cc8a510eee99_58 e
example : tests check_cc8a510eee99_58 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第六十三条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_cc8a510eee99_63 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_cc8a510eee99_63 (e : Evidence) :
    review check_cc8a510eee99_63 e = .missing ↔ gap check_cc8a510eee99_63 e :=
  gap_iff check_cc8a510eee99_63 e
example : tests check_cc8a510eee99_63 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第二十五条（节选）　有关部门应当公布投诉、举报电话，
公示公开要求
-/
def check_0b9e448314bf_25 : Rule := ⟨"有关部门", none, "", none, .publish, "公布", "投诉、举报电话"⟩
theorem rule_0b9e448314bf_25 (e : Evidence) :
    review check_0b9e448314bf_25 e = .missing ↔ gap check_0b9e448314bf_25 e :=
  gap_iff check_0b9e448314bf_25 e
example : tests check_0b9e448314bf_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第十六条（节选）　发现影响长城安全的重大事件，应当在2小时内向本级人民政府及上级人民政府文物主管部门报告。
报告报送要求
-/
def check_c9e49466a76d_16 : Rule := ⟨"发现影响长城安全的重大事件，", none, "在2小时内向本级人民政府及上级人民政府文物主管部门", none, .report, "报告", ""⟩
theorem rule_c9e49466a76d_16 (e : Evidence) :
    review check_c9e49466a76d_16 e = .missing ↔ gap check_c9e49466a76d_16 e :=
  gap_iff check_c9e49466a76d_16 e
example : tests check_c9e49466a76d_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
