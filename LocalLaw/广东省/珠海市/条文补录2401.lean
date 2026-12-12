import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第六条（节选）　房地产登记应当对权利人、权属来源、权属性质、取得时间、土地使用期限、变化情况和房地产的坐落、面积、四至、等级、用途、价值、层数、结构等进行记载。
登记备案要求
-/
def check_449cd5692bdf_6 : Rule := ⟨"房地产登记", none, "对权利人、权属来源、权属性质、取得时间、土地使用期限、变化情况和房地产的坐落、面积、四至、等级、用途、价值、层数、结构等", some "进行", .register, "记载", ""⟩
theorem rule_449cd5692bdf_6 (e : Evidence) :
    review check_449cd5692bdf_6 e = .missing ↔ gap check_449cd5692bdf_6 e :=
  gap_iff check_449cd5692bdf_6 e
example : tests check_449cd5692bdf_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第九条（节选）　遇有紧急情况，需要在其他水域停泊的，应当向海事机构报告。
报告报送要求
-/
def check_3c4dcfe661fa_9 : Rule := ⟨"遇有紧急情况，需要在其他水域停泊的，", none, "向海事机构", none, .report, "报告", ""⟩
theorem rule_3c4dcfe661fa_9 (e : Evidence) :
    review check_3c4dcfe661fa_9 e = .missing ↔ gap check_3c4dcfe661fa_9 e :=
  gap_iff check_3c4dcfe661fa_9 e
example : tests check_3c4dcfe661fa_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第三十条（节选）　海上搜救成员单位应当将本单位具有搜救能力的船舶、设施、航空器等基本情况定期向市海上搜救中心备案。
登记备案要求
-/
def check_3c4dcfe661fa_30 : Rule := ⟨"海上搜救成员单位", none, "将本单位具有搜救能力的船舶、设施、航空器等基本情况定期向市海上搜救中心", none, .register, "备案", ""⟩
theorem rule_3c4dcfe661fa_30 (e : Evidence) :
    review check_3c4dcfe661fa_30 e = .missing ↔ gap check_3c4dcfe661fa_30 e :=
  gap_iff check_3c4dcfe661fa_30 e
example : tests check_3c4dcfe661fa_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
