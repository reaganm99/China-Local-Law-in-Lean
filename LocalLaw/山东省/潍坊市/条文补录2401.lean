import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第二十八条（节选）　市12345热线工作机构应当依法公开热线事项受理渠道、办理流程等信息。
公示公开要求
-/
def check_fd39b590c43e_28 : Rule := ⟨"市12345热线工作机构", some "依法", "", none, .publish, "公开", "热线事项受理渠道、办理流程等信息"⟩
theorem rule_fd39b590c43e_28 (e : Evidence) :
    review check_fd39b590c43e_28 e = .missing ↔ gap check_fd39b590c43e_28 e :=
  gap_iff check_fd39b590c43e_28 e
example : tests check_fd39b590c43e_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_644c50a64345_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_644c50a64345_36 (e : Evidence) :
    review check_644c50a64345_36 e = .missing ↔ gap check_644c50a64345_36 e :=
  gap_iff check_644c50a64345_36 e
example : tests check_644c50a64345_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第四十六条（节选）　地方性法规标题的题注应当载明通过机关、通过日期和批准机关、批准日期。
登记备案要求
-/
def check_644c50a64345_46 : Rule := ⟨"地方性法规标题的题注", none, "", none, .register, "载明", "通过机关、通过日期和批准机关、批准日期"⟩
theorem rule_644c50a64345_46 (e : Evidence) :
    review check_644c50a64345_46 e = .missing ↔ gap check_644c50a64345_46 e :=
  gap_iff check_644c50a64345_46 e
example : tests check_644c50a64345_46 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第二十五条（节选）　建设单位应当将临时管理规约在其销售场所的显著位置进行公示。
公示公开要求
-/
def check_979647aa11db_25 : Rule := ⟨"建设单位", none, "将临时管理规约在其销售场所的显著位置", some "进行", .publish, "公示", ""⟩
theorem rule_979647aa11db_25 (e : Evidence) :
    review check_979647aa11db_25 e = .missing ↔ gap check_979647aa11db_25 e :=
  gap_iff check_979647aa11db_25 e
example : tests check_979647aa11db_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
