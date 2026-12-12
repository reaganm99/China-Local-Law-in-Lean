import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第四十一条（节选）　市人民代表大会各专门委员会、常务委员会各工作机构对法规草案的重要问题意见不一致的，应当向常务委员会主任会议报告，
报告报送要求
-/
def check_e4ca6d605263_41 : Rule := ⟨"市人民代表大会各专门委员会、常务委员会各工作机构对法规草案的重要问题意见不一致的，", none, "向常务委员会主任会议", none, .report, "报告", ""⟩
theorem rule_e4ca6d605263_41 (e : Evidence) :
    review check_e4ca6d605263_41 e = .missing ↔ gap check_e4ca6d605263_41 e :=
  gap_iff check_e4ca6d605263_41 e
example : tests check_e4ca6d605263_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第四十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_e4ca6d605263_42 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e4ca6d605263_42 (e : Evidence) :
    review check_e4ca6d605263_42 e = .missing ↔ gap check_e4ca6d605263_42 e :=
  gap_iff check_e4ca6d605263_42 e
example : tests check_e4ca6d605263_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第九条（节选）　县（区）人民政府住房城乡建设主管部门会同同级水行政主管部门编制的城镇再生水利用专项规划，应当报市人民政府住房城乡建设主管部门和水行政主管部门备案。
登记备案要求
-/
def check_fb37517ae2c8_9 : Rule := ⟨"县（区）人民政府住房城乡建设主管部门会同同级水行政主管部门编制的城镇再生水利用专项规划，", none, "报市人民政府住房城乡建设主管部门和水行政主管部门", none, .register, "备案", ""⟩
theorem rule_fb37517ae2c8_9 (e : Evidence) :
    review check_fb37517ae2c8_9 e = .missing ↔ gap check_fb37517ae2c8_9 e :=
  gap_iff check_fb37517ae2c8_9 e
example : tests check_fb37517ae2c8_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第十二条（节选）　划定的重要水体保护区应当向社会公布。
公示公开要求
-/
def check_0dfddc58cb18_12 : Rule := ⟨"划定的重要水体保护区", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_0dfddc58cb18_12 (e : Evidence) :
    review check_0dfddc58cb18_12 e = .missing ↔ gap check_0dfddc58cb18_12 e :=
  gap_iff check_0dfddc58cb18_12 e
example : tests check_0dfddc58cb18_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第三十七条（节选）　生态环境主管部门和其他负有流域水环境保护监督管理职责的部门，应当依法公开祖厉河流域保护相关信息，
公示公开要求
-/
def check_0dfddc58cb18_37 : Rule := ⟨"生态环境主管部门和其他负有流域水环境保护监督管理职责的部门，", some "依法", "", none, .publish, "公开", "祖厉河流域保护相关信息"⟩
theorem rule_0dfddc58cb18_37 (e : Evidence) :
    review check_0dfddc58cb18_37 e = .missing ↔ gap check_0dfddc58cb18_37 e :=
  gap_iff check_0dfddc58cb18_37 e
example : tests check_0dfddc58cb18_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第三十八条（节选）　约谈和整改情况应当向社会公布。
公示公开要求
-/
def check_0dfddc58cb18_38 : Rule := ⟨"约谈和整改情况", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_0dfddc58cb18_38 (e : Evidence) :
    review check_0dfddc58cb18_38 e = .missing ↔ gap check_0dfddc58cb18_38 e :=
  gap_iff check_0dfddc58cb18_38 e
example : tests check_0dfddc58cb18_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
