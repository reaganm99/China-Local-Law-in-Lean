import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第五十三条（节选）　市人民代表大会及其常务委会制定的地方性法规应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_90be3d8a3bbb_53 : Rule := ⟨"市人民代表大会及其常务委会制定的地方性法规", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_90be3d8a3bbb_53 (e : Evidence) :
    review check_90be3d8a3bbb_53 e = .missing ↔ gap check_90be3d8a3bbb_53 e :=
  gap_iff check_90be3d8a3bbb_53 e
example : tests check_90be3d8a3bbb_53 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第十二条（节选）　红色文化资源保护名录应当载明红色文化资源的名称、类型、归属部门、文化内涵、历史价值、地理位置和保护责任人等内容。
登记备案要求
-/
def check_1215724c5a0a_12 : Rule := ⟨"红色文化资源保护名录", none, "", none, .register, "载明", "红色文化资源的名称、类型、归属部门、文化内涵、历史价值、地理位置和保护责任人等内容"⟩
theorem rule_1215724c5a0a_12 (e : Evidence) :
    review check_1215724c5a0a_12 e = .missing ↔ gap check_1215724c5a0a_12 e :=
  gap_iff check_1215724c5a0a_12 e
example : tests check_1215724c5a0a_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
