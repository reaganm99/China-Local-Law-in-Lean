import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第三条（节选）　提出立法项目建议，应当提交《立法项目建议书》，
报告报送要求
-/
def check_18a350655311_3 : Rule := ⟨"提出立法项目建议，", none, "", none, .report, "提交", "《立法项目建议书》"⟩
theorem rule_18a350655311_3 (e : Evidence) :
    review check_18a350655311_3 e = .missing ↔ gap check_18a350655311_3 e :=
  gap_iff check_18a350655311_3 e
example : tests check_18a350655311_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第十七条（节选）　标识应当载明工业遗产保护单位保护责任人等内容。
登记备案要求
-/
def check_6215f8bd69db_17 : Rule := ⟨"标识", none, "", none, .register, "载明", "工业遗产保护单位保护责任人等内容"⟩
theorem rule_6215f8bd69db_17 (e : Evidence) :
    review check_6215f8bd69db_17 e = .missing ↔ gap check_6215f8bd69db_17 e :=
  gap_iff check_6215f8bd69db_17 e
example : tests check_6215f8bd69db_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第三十六条（节选）　市和县、区人民政府市容环境卫生主管部门和其他负有生活垃圾分类监督管理的部门，应当依法公开生活垃圾分类管理、资源化利用以及生活垃圾经营性许可、行政处罚、垃圾处理费的征收和使用等信息。
公示公开要求
-/
def check_31ab88d00845_36 : Rule := ⟨"市和县、区人民政府市容环境卫生主管部门和其他负有生活垃圾分类监督管理的部门，", some "依法", "", none, .publish, "公开", "生活垃圾分类管理、资源化利用以及生活垃圾经营性许可、行政处罚、垃圾处理费的征收和使用等信息"⟩
theorem rule_31ab88d00845_36 (e : Evidence) :
    review check_31ab88d00845_36 e = .missing ↔ gap check_31ab88d00845_36 e :=
  gap_iff check_31ab88d00845_36 e
example : tests check_31ab88d00845_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
