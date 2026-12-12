import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第二十七条（节选）　约谈针对的主要问题、整改措施和整改要求等情况应当向社会公开。
公示公开要求
-/
def check_cff69a0b8181_27 : Rule := ⟨"约谈针对的主要问题、整改措施和整改要求等情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_cff69a0b8181_27 (e : Evidence) :
    review check_cff69a0b8181_27 e = .missing ↔ gap check_cff69a0b8181_27 e :=
  gap_iff check_cff69a0b8181_27 e
example : tests check_cff69a0b8181_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第四十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_c9885e79679d_40 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_c9885e79679d_40 (e : Evidence) :
    review check_c9885e79679d_40 e = .missing ↔ gap check_c9885e79679d_40 e :=
  gap_iff check_c9885e79679d_40 e
example : tests check_c9885e79679d_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第七十条（节选）　市人民政府制定的规章，在报送本级人民代表大会常务委员会备案的同时，还应当报送自治区人民代表大会常务委员会备案。
登记备案要求
-/
def check_c9885e79679d_70 : Rule := ⟨"市人民政府制定的规章，在报送本级人民代表大会常务委员会备案的同时，还", none, "报送自治区人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_c9885e79679d_70 (e : Evidence) :
    review check_c9885e79679d_70 e = .missing ↔ gap check_c9885e79679d_70 e :=
  gap_iff check_c9885e79679d_70 e
example : tests check_c9885e79679d_70 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第七十八条（节选）　备案审查工作机构、有关专门委员会和常务委员会工作机构应当将审查情况向提出审查要求或审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
通知告知要求
-/
def check_c9885e79679d_78 : Rule := ⟨"备案审查工作机构、有关专门委员会和常务委员会工作机构", none, "将审查情况向提出审查要求或审查建议的国家机关、社会团体、企业事业组织以及公民", none, .notify, "反馈", ""⟩
theorem rule_c9885e79679d_78 (e : Evidence) :
    review check_c9885e79679d_78 e = .missing ↔ gap check_c9885e79679d_78 e :=
  gap_iff check_c9885e79679d_78 e
example : tests check_c9885e79679d_78 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
