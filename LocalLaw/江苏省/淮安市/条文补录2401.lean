import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第三十七条（节选）　有关专门委员会、常务委员会有关工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告，
报告报送要求
-/
def check_979ba8366144_37 : Rule := ⟨"有关专门委员会、常务委员会有关工作机构之间对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_979ba8366144_37 (e : Evidence) :
    review check_979ba8366144_37 e = .missing ↔ gap check_979ba8366144_37 e :=
  gap_iff check_979ba8366144_37 e
example : tests check_979ba8366144_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_979ba8366144_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_979ba8366144_38 (e : Evidence) :
    review check_979ba8366144_38 e = .missing ↔ gap check_979ba8366144_38 e :=
  gap_iff check_979ba8366144_38 e
example : tests check_979ba8366144_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第十八条（节选）　道路、桥梁、隧道等基础设施建设单位在编制建设计划时，应当通知相关地下管线建设单位同步编制地下管线建设计划，
通知告知要求
-/
def check_519bd1f33e7f_18 : Rule := ⟨"道路、桥梁、隧道等基础设施建设单位在编制建设计划时，", none, "", none, .notify, "通知", "相关地下管线建设单位同步编制地下管线建设计划"⟩
theorem rule_519bd1f33e7f_18 (e : Evidence) :
    review check_519bd1f33e7f_18 e = .missing ↔ gap check_519bd1f33e7f_18 e :=
  gap_iff check_519bd1f33e7f_18 e
example : tests check_519bd1f33e7f_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
