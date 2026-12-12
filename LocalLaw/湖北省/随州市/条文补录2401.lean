import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第四条（节选）　补充和修改情况应当向市人民代表大会报告。
报告报送要求
-/
def check_fa2edce6597d_4 : Rule := ⟨"补充和修改情况", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_fa2edce6597d_4 (e : Evidence) :
    review check_fa2edce6597d_4 e = .missing ↔ gap check_fa2edce6597d_4 e :=
  gap_iff check_fa2edce6597d_4 e
example : tests check_fa2edce6597d_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第十一条（节选）　法规草案的起草单位应当主动向有关专门委员会和法制工作委员会报告起草工作情况。
报告报送要求
-/
def check_fa2edce6597d_11 : Rule := ⟨"法规草案的起草单位", some "主动", "向有关专门委员会和法制工作委员会", none, .report, "报告", "起草工作情况"⟩
theorem rule_fa2edce6597d_11 (e : Evidence) :
    review check_fa2edce6597d_11 e = .missing ↔ gap check_fa2edce6597d_11 e :=
  gap_iff check_fa2edce6597d_11 e
example : tests check_fa2edce6597d_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第五十条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_fa2edce6597d_50 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_fa2edce6597d_50 (e : Evidence) :
    review check_fa2edce6597d_50 e = .missing ↔ gap check_fa2edce6597d_50 e :=
  gap_iff check_fa2edce6597d_50 e
example : tests check_fa2edce6597d_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第八条（节选）　市、县（市、区）人民政府应当依法公开府澴河流域保护相关信息，
公示公开要求
-/
def check_df40b98d88bb_8 : Rule := ⟨"市、县（市、区）人民政府", some "依法", "", none, .publish, "公开", "府澴河流域保护相关信息"⟩
theorem rule_df40b98d88bb_8 (e : Evidence) :
    review check_df40b98d88bb_8 e = .missing ↔ gap check_df40b98d88bb_8 e :=
  gap_iff check_df40b98d88bb_8 e
example : tests check_df40b98d88bb_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
