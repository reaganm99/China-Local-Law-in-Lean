import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第十二条（节选）　一个物业管理区域内，房屋出售并交付的物业建筑面积达到总建筑面积百分之五十以上的，建设单位应当在三十日内向物业所在地的街道办事处、乡镇人民政府提出召开首次业主大会的书面报告。
报告报送要求
-/
def check_5bcb7bb5ae93_12 : Rule := ⟨"一个物业管理区域内，房屋出售并交付的物业建筑面积达到总建筑面积百分之五十以上的，建设单位", none, "在三十日内向物业所在地的街道办事处、乡镇人民政府提出召开首次业主大会的", some "书面", .report, "报告", ""⟩
theorem rule_5bcb7bb5ae93_12 (e : Evidence) :
    review check_5bcb7bb5ae93_12 e = .missing ↔ gap check_5bcb7bb5ae93_12 e :=
  gap_iff check_5bcb7bb5ae93_12 e
example : tests check_5bcb7bb5ae93_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第十一条（节选）　提案人不能按照规定的时间提请审议地方性法规案，应当向市人民代表大会常务委员会主任会议作书面报告。
报告报送要求
-/
def check_ea03e2b1a720_11 : Rule := ⟨"提案人不能按照规定的时间提请审议地方性法规案，", none, "向市人民代表大会常务委员会主任会议作", some "书面", .report, "报告", ""⟩
theorem rule_ea03e2b1a720_11 (e : Evidence) :
    review check_ea03e2b1a720_11 e = .missing ↔ gap check_ea03e2b1a720_11 e :=
  gap_iff check_ea03e2b1a720_11 e
example : tests check_ea03e2b1a720_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第十五条（节选）　修正地方性法规案的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_ea03e2b1a720_15 : Rule := ⟨"修正地方性法规案的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_ea03e2b1a720_15 (e : Evidence) :
    review check_ea03e2b1a720_15 e = .missing ↔ gap check_ea03e2b1a720_15 e :=
  gap_iff check_ea03e2b1a720_15 e
example : tests check_ea03e2b1a720_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
