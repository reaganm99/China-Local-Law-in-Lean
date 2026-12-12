import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第二十三条（节选）　法制委员会应当向主任会议报告审议结果，
报告报送要求
-/
def check_cfaec50ad22c_23 : Rule := ⟨"法制委员会", none, "向主任会议", none, .report, "报告", "审议结果"⟩
theorem rule_cfaec50ad22c_23 (e : Evidence) :
    review check_cfaec50ad22c_23 e = .missing ↔ gap check_cfaec50ad22c_23 e :=
  gap_iff check_cfaec50ad22c_23 e
example : tests check_cfaec50ad22c_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第二十七条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_cfaec50ad22c_27 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_cfaec50ad22c_27 (e : Evidence) :
    review check_cfaec50ad22c_27 e = .missing ↔ gap check_cfaec50ad22c_27 e :=
  gap_iff check_cfaec50ad22c_27 e
example : tests check_cfaec50ad22c_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第四十二条（节选）　常务委员会应当公开向本辖区内的国家机关、人民团体、社会组织、企事业单位和公民征集地方立法项目建议，
公示公开要求
-/
def check_cfaec50ad22c_42 : Rule := ⟨"常务委员会", none, "", none, .publish, "公开", "向本辖区内的国家机关、人民团体、社会组织、企事业单位和公民征集地方立法项目建议"⟩
theorem rule_cfaec50ad22c_42 (e : Evidence) :
    review check_cfaec50ad22c_42 e = .missing ↔ gap check_cfaec50ad22c_42 e :=
  gap_iff check_cfaec50ad22c_42 e
example : tests check_cfaec50ad22c_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第四十九条（节选）　公布地方性法规的公告应当载明该法规的制定机关、通过、批准和实施日期。
登记备案要求
-/
def check_cfaec50ad22c_49 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该法规的制定机关、通过、批准和实施日期"⟩
theorem rule_cfaec50ad22c_49 (e : Evidence) :
    review check_cfaec50ad22c_49 e = .missing ↔ gap check_cfaec50ad22c_49 e :=
  gap_iff check_cfaec50ad22c_49 e
example : tests check_cfaec50ad22c_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第十二条（节选）　在城市更新、企业搬迁等过程中发现有价值的石油工业遗存，公民、法人和其他组织应当向工业和信息化主管部门报告。
报告报送要求
-/
def check_14f25fe57614_12 : Rule := ⟨"在城市更新、企业搬迁等过程中发现有价值的石油工业遗存，公民、法人和其他组织", none, "向工业和信息化主管部门", none, .report, "报告", ""⟩
theorem rule_14f25fe57614_12 (e : Evidence) :
    review check_14f25fe57614_12 e = .missing ↔ gap check_14f25fe57614_12 e :=
  gap_iff check_14f25fe57614_12 e
example : tests check_14f25fe57614_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
