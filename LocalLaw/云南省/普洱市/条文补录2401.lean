import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第十九条（节选）　在文化景观保护区内从事科研、探险、考古和影视拍摄等活动，应当报保护管理机构备案。
登记备案要求
-/
def check_a29d372d04ca_19 : Rule := ⟨"在文化景观保护区内从事科研、探险、考古和影视拍摄等活动，", none, "报保护管理机构", none, .register, "备案", ""⟩
theorem rule_a29d372d04ca_19 (e : Evidence) :
    review check_a29d372d04ca_19 e = .missing ↔ gap check_a29d372d04ca_19 e :=
  gap_iff check_a29d372d04ca_19 e
example : tests check_a29d372d04ca_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第十七条（节选）　物业管理委员会的人员组成，应当在物业管理区域内显著位置公示。
公示公开要求
-/
def check_445492ab2ce7_17 : Rule := ⟨"物业管理委员会的人员组成，", none, "在物业管理区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_445492ab2ce7_17 (e : Evidence) :
    review check_445492ab2ce7_17 e = .missing ↔ gap check_445492ab2ce7_17 e :=
  gap_iff check_445492ab2ce7_17 e
example : tests check_445492ab2ce7_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
