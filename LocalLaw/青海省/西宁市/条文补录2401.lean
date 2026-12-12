import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第十一条（节选）　立法规划、立法计划在执行过程中确需调整的，提案人应当向常务委员会提出报告，
报告报送要求
-/
def check_7e740532c39c_11 : Rule := ⟨"立法规划、立法计划在执行过程中确需调整的，提案人", none, "向常务委员会提出", none, .report, "报告", ""⟩
theorem rule_7e740532c39c_11 (e : Evidence) :
    review check_7e740532c39c_11 e = .missing ↔ gap check_7e740532c39c_11 e :=
  gap_iff check_7e740532c39c_11 e
example : tests check_7e740532c39c_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第十九条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_7e740532c39c_19 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_7e740532c39c_19 (e : Evidence) :
    review check_7e740532c39c_19 e = .missing ↔ gap check_7e740532c39c_19 e :=
  gap_iff check_7e740532c39c_19 e
example : tests check_7e740532c39c_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第三十三条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_7e740532c39c_33 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_7e740532c39c_33 (e : Evidence) :
    review check_7e740532c39c_33 e = .missing ↔ gap check_7e740532c39c_33 e :=
  gap_iff check_7e740532c39c_33 e
example : tests check_7e740532c39c_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第十四条（节选）　承办单位应当向诉求人、12345热线工作机构反馈阶段性解决措施实施情况。
通知告知要求
-/
def check_2940e00c9d87_14 : Rule := ⟨"承办单位", none, "向诉求人、12345热线工作机构", none, .notify, "反馈", "阶段性解决措施实施情况"⟩
theorem rule_2940e00c9d87_14 (e : Evidence) :
    review check_2940e00c9d87_14 e = .missing ↔ gap check_2940e00c9d87_14 e :=
  gap_iff check_2940e00c9d87_14 e
example : tests check_2940e00c9d87_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第三十九条（节选）　前期物业服务合同和临时管理规约应当在商品房销售现场进行公示。
公示公开要求
-/
def check_0e50ab69a8e7_39 : Rule := ⟨"前期物业服务合同和临时管理规约", none, "在商品房销售现场", some "进行", .publish, "公示", ""⟩
theorem rule_0e50ab69a8e7_39 (e : Evidence) :
    review check_0e50ab69a8e7_39 e = .missing ↔ gap check_0e50ab69a8e7_39 e :=
  gap_iff check_0e50ab69a8e7_39 e
example : tests check_0e50ab69a8e7_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第十三条（节选）　考核结果应当向社会公开，
公示公开要求
-/
def check_666ea80f18bf_13 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_666ea80f18bf_13 (e : Evidence) :
    review check_666ea80f18bf_13 e = .missing ↔ gap check_666ea80f18bf_13 e :=
  gap_iff check_666ea80f18bf_13 e
example : tests check_666ea80f18bf_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第四十二条（节选）　市、县（区）人民政府生态环境保护主管部门和其他负有环境保护监督管理职责的部门，应当依法公开环境质量、环境监测、突发环境事件以及环境行政许可、行政处罚等信息。
公示公开要求
-/
def check_666ea80f18bf_42 : Rule := ⟨"市、县（区）人民政府生态环境保护主管部门和其他负有环境保护监督管理职责的部门，", some "依法", "", none, .publish, "公开", "环境质量、环境监测、突发环境事件以及环境行政许可、行政处罚等信息"⟩
theorem rule_666ea80f18bf_42 (e : Evidence) :
    review check_666ea80f18bf_42 e = .missing ↔ gap check_666ea80f18bf_42 e :=
  gap_iff check_666ea80f18bf_42 e
example : tests check_666ea80f18bf_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
