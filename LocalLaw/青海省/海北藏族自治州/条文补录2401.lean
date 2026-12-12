import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第二十条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_8a2adb595eb6_20 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_8a2adb595eb6_20 (e : Evidence) :
    review check_8a2adb595eb6_20 e = .missing ↔ gap check_8a2adb595eb6_20 e :=
  gap_iff check_8a2adb595eb6_20 e
example : tests check_8a2adb595eb6_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第三十四条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_8a2adb595eb6_34 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_8a2adb595eb6_34 (e : Evidence) :
    review check_8a2adb595eb6_34 e = .missing ↔ gap check_8a2adb595eb6_34 e :=
  gap_iff check_8a2adb595eb6_34 e
example : tests check_8a2adb595eb6_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第四十二条（节选）　自治条例、单行条例、地方性法规被修改的，报请省人大常委会批准后，应当公布新的文本。
公示公开要求
-/
def check_8a2adb595eb6_42 : Rule := ⟨"自治条例、单行条例、地方性法规被修改的，报请省人大常委会批准后，", none, "", none, .publish, "公布", "新的文本"⟩
theorem rule_8a2adb595eb6_42 (e : Evidence) :
    review check_8a2adb595eb6_42 e = .missing ↔ gap check_8a2adb595eb6_42 e :=
  gap_iff check_8a2adb595eb6_42 e
example : tests check_8a2adb595eb6_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第四十条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_5f7d6001e15f_40 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_5f7d6001e15f_40 (e : Evidence) :
    review check_5f7d6001e15f_40 e = .missing ↔ gap check_5f7d6001e15f_40 e :=
  gap_iff check_5f7d6001e15f_40 e
example : tests check_5f7d6001e15f_40 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
