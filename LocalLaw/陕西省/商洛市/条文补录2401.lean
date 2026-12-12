import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第三十条（节选）　物业管理委员会成员名单应当在物业服务区域内显著位置公示。
公示公开要求
-/
def check_fce4f4cb8ec2_30 : Rule := ⟨"物业管理委员会成员名单", none, "在物业服务区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_fce4f4cb8ec2_30 (e : Evidence) :
    review check_fce4f4cb8ec2_30 e = .missing ↔ gap check_fce4f4cb8ec2_30 e :=
  gap_iff check_fce4f4cb8ec2_30 e
example : tests check_fce4f4cb8ec2_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第十六条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_00137d7bc0d4_16 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_00137d7bc0d4_16 (e : Evidence) :
    review check_00137d7bc0d4_16 e = .missing ↔ gap check_00137d7bc0d4_16 e :=
  gap_iff check_00137d7bc0d4_16 e
example : tests check_00137d7bc0d4_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第二十八条（节选）　列入常务委员会会议议程的法规案，法制工作委员会应当发送给有关市人民代表大会代表征求意见。
文件送达要求
-/
def check_00137d7bc0d4_28 : Rule := ⟨"列入常务委员会会议议程的法规案，法制工作委员会", none, "", none, .deliver, "发送", "给有关市人民代表大会代表征求意见"⟩
theorem rule_00137d7bc0d4_28 (e : Evidence) :
    review check_00137d7bc0d4_28 e = .missing ↔ gap check_00137d7bc0d4_28 e :=
  gap_iff check_00137d7bc0d4_28 e
example : tests check_00137d7bc0d4_28 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第三十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_00137d7bc0d4_31 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_00137d7bc0d4_31 (e : Evidence) :
    review check_00137d7bc0d4_31 e = .missing ↔ gap check_00137d7bc0d4_31 e :=
  gap_iff check_00137d7bc0d4_31 e
example : tests check_00137d7bc0d4_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第四十九条（节选）　修改地方性法规的决定，应当发布公告予以公布，
公示公开要求
-/
def check_00137d7bc0d4_49 : Rule := ⟨"修改地方性法规的决定，", none, "", none, .publish, "发布", "公告予以公布"⟩
theorem rule_00137d7bc0d4_49 (e : Evidence) :
    review check_00137d7bc0d4_49 e = .missing ↔ gap check_00137d7bc0d4_49 e :=
  gap_iff check_00137d7bc0d4_49 e
example : tests check_00137d7bc0d4_49 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第十七条（节选）　市、县（区）生态环境主管部门和其他负有大气污染防治监督管理职责的部门，应当将企业事业单位和其他生产经营者的大气污染环境违法信息记入信用记录。
登记备案要求
-/
def check_b5e6b62656eb_17 : Rule := ⟨"市、县（区）生态环境主管部门和其他负有大气污染防治监督管理职责的部门，", none, "将企业事业单位和其他生产经营者的大气污染环境违法信息记入信用", none, .register, "记录", ""⟩
theorem rule_b5e6b62656eb_17 (e : Evidence) :
    review check_b5e6b62656eb_17 e = .missing ↔ gap check_b5e6b62656eb_17 e :=
  gap_iff check_b5e6b62656eb_17 e
example : tests check_b5e6b62656eb_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
