import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第四十三条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_a86f31bf00d7_43 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a86f31bf00d7_43 (e : Evidence) :
    review check_a86f31bf00d7_43 e = .missing ↔ gap check_a86f31bf00d7_43 e :=
  gap_iff check_a86f31bf00d7_43 e
example : tests check_a86f31bf00d7_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第二十二条（节选）　工程质量监督报告中应当载明海绵城市建设专项监督意见。
登记备案要求
-/
def check_5e4999fb96d6_22 : Rule := ⟨"工程质量监督报告中", none, "", none, .register, "载明", "海绵城市建设专项监督意见"⟩
theorem rule_5e4999fb96d6_22 (e : Evidence) :
    review check_5e4999fb96d6_22 e = .missing ↔ gap check_5e4999fb96d6_22 e :=
  gap_iff check_5e4999fb96d6_22 e
example : tests check_5e4999fb96d6_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第八条（节选）　红色资源名录应当载明名称、位置、类型、简介、权属、保护责任人等内容，
登记备案要求
-/
def check_f9e301db3516_8 : Rule := ⟨"红色资源名录", none, "", none, .register, "载明", "名称、位置、类型、简介、权属、保护责任人等内容"⟩
theorem rule_f9e301db3516_8 (e : Evidence) :
    review check_f9e301db3516_8 e = .missing ↔ gap check_f9e301db3516_8 e :=
  gap_iff check_f9e301db3516_8 e
example : tests check_f9e301db3516_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第八条（节选）　市、县级人民政府应当依法公开集中式饮用水相关的取水许可、水质检测、行政处罚、应急预案等信息，
公示公开要求
-/
def check_6d672fd32cbf_8 : Rule := ⟨"市、县级人民政府", some "依法", "", none, .publish, "公开", "集中式饮用水相关的取水许可、水质检测、行政处罚、应急预案等信息"⟩
theorem rule_6d672fd32cbf_8 (e : Evidence) :
    review check_6d672fd32cbf_8 e = .missing ↔ gap check_6d672fd32cbf_8 e :=
  gap_iff check_6d672fd32cbf_8 e
example : tests check_6d672fd32cbf_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
