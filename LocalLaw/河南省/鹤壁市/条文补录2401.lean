import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第九条（节选）　市、县（区）人民政府应当通过专项工作报告，
报告报送要求
-/
def check_dbaa281283b3_9 : Rule := ⟨"市、县（区）人民政府", none, "通过专项工作", none, .report, "报告", ""⟩
theorem rule_dbaa281283b3_9 (e : Evidence) :
    review check_dbaa281283b3_9 e = .missing ↔ gap check_dbaa281283b3_9 e :=
  gap_iff check_dbaa281283b3_9 e
example : tests check_dbaa281283b3_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第六条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_1b642e31db52_6 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_1b642e31db52_6 (e : Evidence) :
    review check_1b642e31db52_6 e = .missing ↔ gap check_1b642e31db52_6 e :=
  gap_iff check_1b642e31db52_6 e
example : tests check_1b642e31db52_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鹤壁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f
原文节选
第十二条（节选）　物流、寄递运营单位，应当对客户身份、物品信息进行查验、登记。
登记备案要求
-/
def check_5b8ddd52f0e3_12 : Rule := ⟨"物流、寄递运营单位，", none, "对客户身份、物品信息进行查验、", none, .register, "登记", ""⟩
theorem rule_5b8ddd52f0e3_12 (e : Evidence) :
    review check_5b8ddd52f0e3_12 e = .missing ↔ gap check_5b8ddd52f0e3_12 e :=
  gap_iff check_5b8ddd52f0e3_12 e
example : tests check_5b8ddd52f0e3_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
