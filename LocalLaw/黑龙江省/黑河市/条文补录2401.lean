import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第四十七条（节选）　调查委员会应当在调查结束后及时向常务委员会提出调查报告。
报告报送要求
-/
def check_b1cd00625b3f_47 : Rule := ⟨"调查委员会", none, "在调查结束后及时向常务委员会提出调查", none, .report, "报告", ""⟩
theorem rule_b1cd00625b3f_47 (e : Evidence) :
    review check_b1cd00625b3f_47 e = .missing ↔ gap check_b1cd00625b3f_47 e :=
  gap_iff check_b1cd00625b3f_47 e
example : tests check_b1cd00625b3f_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第二十条（节选）　供水、供电、通信以及餐饮、住宿、汽车维修等相关服务单位应当公开服务标准、资费标准，
公示公开要求
-/
def check_886aef6abb1e_20 : Rule := ⟨"供水、供电、通信以及餐饮、住宿、汽车维修等相关服务单位", none, "", none, .publish, "公开", "服务标准、资费标准"⟩
theorem rule_886aef6abb1e_20 (e : Evidence) :
    review check_886aef6abb1e_20 e = .missing ↔ gap check_886aef6abb1e_20 e :=
  gap_iff check_886aef6abb1e_20 e
example : tests check_886aef6abb1e_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第八条（节选）　网格的划分和调整情况应当报市网格化管理服务机构备案。
登记备案要求
-/
def check_0b076f2f1946_8 : Rule := ⟨"网格的划分和调整情况", none, "报市网格化管理服务机构", none, .register, "备案", ""⟩
theorem rule_0b076f2f1946_8 (e : Evidence) :
    review check_0b076f2f1946_8 e = .missing ↔ gap check_0b076f2f1946_8 e :=
  gap_iff check_0b076f2f1946_8 e
example : tests check_0b076f2f1946_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
