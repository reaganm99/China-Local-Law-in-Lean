import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第十七条（节选）　明清历史城区和古城遗址区控制性详细规划应当报请扬州市人民代表大会常务委员会审议。
报告报送要求
-/
def check_234192e19514_17 : Rule := ⟨"明清历史城区和古城遗址区控制性详细规划", none, "", none, .report, "报请", "扬州市人民代表大会常务委员会审议"⟩
theorem rule_234192e19514_17 (e : Evidence) :
    review check_234192e19514_17 e = .missing ↔ gap check_234192e19514_17 e :=
  gap_iff check_234192e19514_17 e
example : tests check_234192e19514_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第四十七条（节选）　法制委员会、有关专门委员会、常务委员会有关工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告，
报告报送要求
-/
def check_3416fc61315e_47 : Rule := ⟨"法制委员会、有关专门委员会、常务委员会有关工作机构之间对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_3416fc61315e_47 (e : Evidence) :
    review check_3416fc61315e_47 e = .missing ↔ gap check_3416fc61315e_47 e :=
  gap_iff check_3416fc61315e_47 e
example : tests check_3416fc61315e_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第七十条（节选）　地方性法规施行满二年的，法规规定的市有关主管机关应当向常务委员会书面报告法规的实施情况。
报告报送要求
-/
def check_3416fc61315e_70 : Rule := ⟨"地方性法规施行满二年的，法规规定的市有关主管机关", none, "向常务委员会", some "书面", .report, "报告", "法规的实施情况"⟩
theorem rule_3416fc61315e_70 (e : Evidence) :
    review check_3416fc61315e_70 e = .missing ↔ gap check_3416fc61315e_70 e :=
  gap_iff check_3416fc61315e_70 e
example : tests check_3416fc61315e_70 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
