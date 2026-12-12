import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第二十二条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_8d757626c2e2_22 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_8d757626c2e2_22 (e : Evidence) :
    review check_8d757626c2e2_22 e = .missing ↔ gap check_8d757626c2e2_22 e :=
  gap_iff check_8d757626c2e2_22 e
example : tests check_8d757626c2e2_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_8d757626c2e2_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_8d757626c2e2_36 (e : Evidence) :
    review check_8d757626c2e2_36 e = .missing ↔ gap check_8d757626c2e2_36 e :=
  gap_iff check_8d757626c2e2_36 e
example : tests check_8d757626c2e2_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第十条（节选）　州、市（县）人民政府、行委应当依法对水资源使用权进行确权登记。
登记备案要求
-/
def check_0c97cf09bbbb_10 : Rule := ⟨"州、市（县）人民政府、行委", some "依法", "对水资源使用权进行确权", none, .register, "登记", ""⟩
theorem rule_0c97cf09bbbb_10 (e : Evidence) :
    review check_0c97cf09bbbb_10 e = .missing ↔ gap check_0c97cf09bbbb_10 e :=
  gap_iff check_0c97cf09bbbb_10 e
example : tests check_0c97cf09bbbb_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
