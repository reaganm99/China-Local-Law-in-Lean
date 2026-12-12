import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第五条（节选）　补充和修改情况应当向市人民代表大会报告。
报告报送要求
-/
def check_8d26e9c8970b_5 : Rule := ⟨"补充和修改情况", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_8d26e9c8970b_5 (e : Evidence) :
    review check_8d26e9c8970b_5 e = .missing ↔ gap check_8d26e9c8970b_5 e :=
  gap_iff check_8d26e9c8970b_5 e
example : tests check_8d26e9c8970b_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第十八条（节选）　法规案提出时，提案人应当向常务委员会报告征求意见情况。
报告报送要求
-/
def check_8d26e9c8970b_18 : Rule := ⟨"法规案提出时，提案人", none, "向常务委员会", none, .report, "报告", "征求意见情况"⟩
theorem rule_8d26e9c8970b_18 (e : Evidence) :
    review check_8d26e9c8970b_18 e = .missing ↔ gap check_8d26e9c8970b_18 e :=
  gap_iff check_8d26e9c8970b_18 e
example : tests check_8d26e9c8970b_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第三十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_8d26e9c8970b_39 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_8d26e9c8970b_39 (e : Evidence) :
    review check_8d26e9c8970b_39 e = .missing ↔ gap check_8d26e9c8970b_39 e :=
  gap_iff check_8d26e9c8970b_39 e
example : tests check_8d26e9c8970b_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第十六条（节选）　业主委员会委员和候补委员名单应当在住宅小区内显著位置公告。
公示公开要求
-/
def check_f1658a0f6288_16 : Rule := ⟨"业主委员会委员和候补委员名单", none, "在住宅小区内显著位置", none, .publish, "公告", ""⟩
theorem rule_f1658a0f6288_16 (e : Evidence) :
    review check_f1658a0f6288_16 e = .missing ↔ gap check_f1658a0f6288_16 e :=
  gap_iff check_f1658a0f6288_16 e
example : tests check_f1658a0f6288_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
