import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第四条（节选）　补充和修改情况应当向市人民代表大会报告。
报告报送要求
-/
def check_e85621a53e60_4 : Rule := ⟨"补充和修改情况", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_e85621a53e60_4 (e : Evidence) :
    review check_e85621a53e60_4 e = .missing ↔ gap check_e85621a53e60_4 e :=
  gap_iff check_e85621a53e60_4 e
example : tests check_e85621a53e60_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第十一条（节选）　法规案提出时，提案人应当向常务委员会报告征求意见情况。
报告报送要求
-/
def check_e85621a53e60_11 : Rule := ⟨"法规案提出时，提案人", none, "向常务委员会", none, .report, "报告", "征求意见情况"⟩
theorem rule_e85621a53e60_11 (e : Evidence) :
    review check_e85621a53e60_11 e = .missing ↔ gap check_e85621a53e60_11 e :=
  gap_iff check_e85621a53e60_11 e
example : tests check_e85621a53e60_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第三十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_e85621a53e60_32 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e85621a53e60_32 (e : Evidence) :
    review check_e85621a53e60_32 e = .missing ↔ gap check_e85621a53e60_32 e :=
  gap_iff check_e85621a53e60_32 e
example : tests check_e85621a53e60_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第五十三条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_e85621a53e60_53 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e85621a53e60_53 (e : Evidence) :
    review check_e85621a53e60_53 e = .missing ↔ gap check_e85621a53e60_53 e :=
  gap_iff check_e85621a53e60_53 e
example : tests check_e85621a53e60_53 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第三十条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_2fa121d39c19_30 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_2fa121d39c19_30 (e : Evidence) :
    review check_2fa121d39c19_30 e = .missing ↔ gap check_2fa121d39c19_30 e :=
  gap_iff check_2fa121d39c19_30 e
example : tests check_2fa121d39c19_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
