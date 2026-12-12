import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第四十条（节选）　法制委员会、有关专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告，
报告报送要求
-/
def check_a006f5967c82_40 : Rule := ⟨"法制委员会、有关专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_a006f5967c82_40 (e : Evidence) :
    review check_a006f5967c82_40 e = .missing ↔ gap check_a006f5967c82_40 e :=
  gap_iff check_a006f5967c82_40 e
example : tests check_a006f5967c82_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第二十五条（节选）　市、县级市（区）精神文明建设机构和有关部门应当将列入重点治理清单的不文明行为查处情况及时向社会公开。
公示公开要求
-/
def check_a13ccf2e9f5c_25 : Rule := ⟨"市、县级市（区）精神文明建设机构和有关部门", none, "将列入重点治理清单的不文明行为查处情况及时", some "向社会", .publish, "公开", ""⟩
theorem rule_a13ccf2e9f5c_25 (e : Evidence) :
    review check_a13ccf2e9f5c_25 e = .missing ↔ gap check_a13ccf2e9f5c_25 e :=
  gap_iff check_a13ccf2e9f5c_25 e
example : tests check_a13ccf2e9f5c_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第四条（节选）　市人民政府将长江岸线资源保护目标完成情况作为对本级人民政府有关部门及其负责人和下一级人民政府及其负责人的考核内容，考核结果应当向社会公布。
公示公开要求
-/
def check_6e25e1714a0c_4 : Rule := ⟨"市人民政府将长江岸线资源保护目标完成情况作为对本级人民政府有关部门及其负责人和下一级人民政府及其负责人的考核内容，考核结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_6e25e1714a0c_4 (e : Evidence) :
    review check_6e25e1714a0c_4 e = .missing ↔ gap check_6e25e1714a0c_4 e :=
  gap_iff check_6e25e1714a0c_4 e
example : tests check_6e25e1714a0c_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
