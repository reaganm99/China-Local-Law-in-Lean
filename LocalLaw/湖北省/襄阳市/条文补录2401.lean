import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第四条（节选）　补充和修改情况应当向市人民代表大会报告。
报告报送要求
-/
def check_4fa823215d34_4 : Rule := ⟨"补充和修改情况", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_4fa823215d34_4 (e : Evidence) :
    review check_4fa823215d34_4 e = .missing ↔ gap check_4fa823215d34_4 e :=
  gap_iff check_4fa823215d34_4 e
example : tests check_4fa823215d34_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第十一条（节选）　法规案提出时，提案人应当向常务委员会报告征求意见情况。
报告报送要求
-/
def check_4fa823215d34_11 : Rule := ⟨"法规案提出时，提案人", none, "向常务委员会", none, .report, "报告", "征求意见情况"⟩
theorem rule_4fa823215d34_11 (e : Evidence) :
    review check_4fa823215d34_11 e = .missing ↔ gap check_4fa823215d34_11 e :=
  gap_iff check_4fa823215d34_11 e
example : tests check_4fa823215d34_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第三十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_4fa823215d34_32 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_4fa823215d34_32 (e : Evidence) :
    review check_4fa823215d34_32 e = .missing ↔ gap check_4fa823215d34_32 e :=
  gap_iff check_4fa823215d34_32 e
example : tests check_4fa823215d34_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第五十三条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_4fa823215d34_53 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_4fa823215d34_53 (e : Evidence) :
    review check_4fa823215d34_53 e = .missing ↔ gap check_4fa823215d34_53 e :=
  gap_iff check_4fa823215d34_53 e
example : tests check_4fa823215d34_53 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第三十二条（节选）　社会监督员发现问题的，应当向城市管理部门报告，
报告报送要求
-/
def check_c79171b821f6_32 : Rule := ⟨"社会监督员发现问题的，", none, "向城市管理部门", none, .report, "报告", ""⟩
theorem rule_c79171b821f6_32 (e : Evidence) :
    review check_c79171b821f6_32 e = .missing ↔ gap check_c79171b821f6_32 e :=
  gap_iff check_c79171b821f6_32 e
example : tests check_c79171b821f6_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
