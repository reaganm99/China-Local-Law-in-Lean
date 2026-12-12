import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第十四条（节选）　纳入保护名录的赣南客家围屋，需要调整保护类别的，应当按照程序进行申请、评估、批准、公布。
公示公开要求
-/
def check_c6344acd3aa4_14 : Rule := ⟨"纳入保护名录的赣南客家围屋，需要调整保护类别的，", none, "按照程序进行申请、评估、批准、", none, .publish, "公布", ""⟩
theorem rule_c6344acd3aa4_14 (e : Evidence) :
    review check_c6344acd3aa4_14 e = .missing ↔ gap check_c6344acd3aa4_14 e :=
  gap_iff check_c6344acd3aa4_14 e
example : tests check_c6344acd3aa4_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第二十四条（节选）　主席团通过的关于议案处理意见的报告应当印发会议。
文件送达要求
-/
def check_f0f6c9e5c15a_24 : Rule := ⟨"主席团通过的关于议案处理意见的报告", none, "", none, .deliver, "印发", "会议"⟩
theorem rule_f0f6c9e5c15a_24 (e : Evidence) :
    review check_f0f6c9e5c15a_24 e = .missing ↔ gap check_f0f6c9e5c15a_24 e :=
  gap_iff check_f0f6c9e5c15a_24 e
example : tests check_f0f6c9e5c15a_24 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第四十七条（节选）　候选人的得票数，应当向大会公布。
公示公开要求
-/
def check_f0f6c9e5c15a_47 : Rule := ⟨"候选人的得票数，", none, "向大会", none, .publish, "公布", ""⟩
theorem rule_f0f6c9e5c15a_47 (e : Evidence) :
    review check_f0f6c9e5c15a_47 e = .missing ↔ gap check_f0f6c9e5c15a_47 e :=
  gap_iff check_f0f6c9e5c15a_47 e
example : tests check_f0f6c9e5c15a_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第十七条（节选）　修正法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_b2672f70f034_17 : Rule := ⟨"修正法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_b2672f70f034_17 (e : Evidence) :
    review check_b2672f70f034_17 e = .missing ↔ gap check_b2672f70f034_17 e :=
  gap_iff check_b2672f70f034_17 e
example : tests check_b2672f70f034_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第四十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_b2672f70f034_42 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_b2672f70f034_42 (e : Evidence) :
    review check_b2672f70f034_42 e = .missing ↔ gap check_b2672f70f034_42 e :=
  gap_iff check_b2672f70f034_42 e
example : tests check_b2672f70f034_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第五十二条（节选）　地方性法规公告应当载明法规的通过机关和通过时间、批准机关和批准时间、施行时间。
登记备案要求
-/
def check_b2672f70f034_52 : Rule := ⟨"地方性法规公告", none, "", none, .register, "载明", "法规的通过机关和通过时间、批准机关和批准时间、施行时间"⟩
theorem rule_b2672f70f034_52 (e : Evidence) :
    review check_b2672f70f034_52 e = .missing ↔ gap check_b2672f70f034_52 e :=
  gap_iff check_b2672f70f034_52 e
example : tests check_b2672f70f034_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
