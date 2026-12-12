import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第十一条（节选）　表决结果应当在住宅物业管理区域内显著位置公布。
公示公开要求
-/
def check_c919c7221288_11 : Rule := ⟨"表决结果", none, "在住宅物业管理区域内显著位置", none, .publish, "公布", ""⟩
theorem rule_c919c7221288_11 (e : Evidence) :
    review check_c919c7221288_11 e = .missing ↔ gap check_c919c7221288_11 e :=
  gap_iff check_c919c7221288_11 e
example : tests check_c919c7221288_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第四十七条（节选）　法制委员会、有关专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告，
报告报送要求
-/
def check_d069e9d7b926_47 : Rule := ⟨"法制委员会、有关专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_d069e9d7b926_47 (e : Evidence) :
    review check_d069e9d7b926_47 e = .missing ↔ gap check_d069e9d7b926_47 e :=
  gap_iff check_d069e9d7b926_47 e
example : tests check_d069e9d7b926_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第七十四条（节选）　地方性法规施行满二年的，法规规定的市有关主管机关应当向常务委员会书面报告法规的实施情况。
报告报送要求
-/
def check_d069e9d7b926_74 : Rule := ⟨"地方性法规施行满二年的，法规规定的市有关主管机关", none, "向常务委员会", some "书面", .report, "报告", "法规的实施情况"⟩
theorem rule_d069e9d7b926_74 (e : Evidence) :
    review check_d069e9d7b926_74 e = .missing ↔ gap check_d069e9d7b926_74 e :=
  gap_iff check_d069e9d7b926_74 e
example : tests check_d069e9d7b926_74 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
