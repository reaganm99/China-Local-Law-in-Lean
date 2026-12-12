import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第二十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_443cceb2e3e1_21 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_443cceb2e3e1_21 (e : Evidence) :
    review check_443cceb2e3e1_21 e = .missing ↔ gap check_443cceb2e3e1_21 e :=
  gap_iff check_443cceb2e3e1_21 e
example : tests check_443cceb2e3e1_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第四十条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_443cceb2e3e1_40 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_443cceb2e3e1_40 (e : Evidence) :
    review check_443cceb2e3e1_40 e = .missing ↔ gap check_443cceb2e3e1_40 e :=
  gap_iff check_443cceb2e3e1_40 e
example : tests check_443cceb2e3e1_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第十六条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_d69535dbb2d1_16 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_d69535dbb2d1_16 (e : Evidence) :
    review check_d69535dbb2d1_16 e = .missing ↔ gap check_d69535dbb2d1_16 e :=
  gap_iff check_d69535dbb2d1_16 e
example : tests check_d69535dbb2d1_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
