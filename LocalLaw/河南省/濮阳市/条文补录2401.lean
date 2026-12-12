import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第三十七条（节选）　有关专门委员会应当在收到该地方性法规案后六个月内向主任会议报告，
报告报送要求
-/
def check_8197d3d17f94_37 : Rule := ⟨"有关专门委员会", none, "在收到该地方性法规案后六个月内向主任会议", none, .report, "报告", ""⟩
theorem rule_8197d3d17f94_37 (e : Evidence) :
    review check_8197d3d17f94_37 e = .missing ↔ gap check_8197d3d17f94_37 e :=
  gap_iff check_8197d3d17f94_37 e
example : tests check_8197d3d17f94_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第四十五条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_8197d3d17f94_45 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_8197d3d17f94_45 (e : Evidence) :
    review check_8197d3d17f94_45 e = .missing ↔ gap check_8197d3d17f94_45 e :=
  gap_iff check_8197d3d17f94_45 e
example : tests check_8197d3d17f94_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第六十三条（节选）　市人民代表大会常务委员会公告应当载明该地方性法规的制定机关、通过日期、施行日期、批准机关和批准日期。
登记备案要求
-/
def check_8197d3d17f94_63 : Rule := ⟨"市人民代表大会常务委员会公告", none, "", none, .register, "载明", "该地方性法规的制定机关、通过日期、施行日期、批准机关和批准日期"⟩
theorem rule_8197d3d17f94_63 (e : Evidence) :
    review check_8197d3d17f94_63 e = .missing ↔ gap check_8197d3d17f94_63 e :=
  gap_iff check_8197d3d17f94_63 e
example : tests check_8197d3d17f94_63 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第六条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_2a5cc839d0b2_6 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_2a5cc839d0b2_6 (e : Evidence) :
    review check_2a5cc839d0b2_6 e = .missing ↔ gap check_2a5cc839d0b2_6 e :=
  gap_iff check_2a5cc839d0b2_6 e
example : tests check_2a5cc839d0b2_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第四十一条（节选）　生态环境主管部门和其他负有生态环境保护监督管理职责的部门，应当将企业事业单位和其他生产经营者破坏马颊河生态环境的违法信息记入信用记录。
登记备案要求
-/
def check_64efa20cae60_41 : Rule := ⟨"生态环境主管部门和其他负有生态环境保护监督管理职责的部门，", none, "将企业事业单位和其他生产经营者破坏马颊河生态环境的违法信息记入信用", none, .register, "记录", ""⟩
theorem rule_64efa20cae60_41 (e : Evidence) :
    review check_64efa20cae60_41 e = .missing ↔ gap check_64efa20cae60_41 e :=
  gap_iff check_64efa20cae60_41 e
example : tests check_64efa20cae60_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
