import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第二十五条（节选）　提案人修改完善后再次向常务委员会提出的，有关委员会应当向主任会议报告，
报告报送要求
-/
def check_888f755b0196_25 : Rule := ⟨"提案人修改完善后再次向常务委员会提出的，有关委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_888f755b0196_25 (e : Evidence) :
    review check_888f755b0196_25 e = .missing ↔ gap check_888f755b0196_25 e :=
  gap_iff check_888f755b0196_25 e
example : tests check_888f755b0196_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第四十七条（节选）　拟提请审议通过的法规案，应当报送省人民代表大会及其常务委员会有关委员会征求意见。
报告报送要求
-/
def check_888f755b0196_47 : Rule := ⟨"拟提请审议通过的法规案，", none, "", none, .report, "报送", "省人民代表大会及其常务委员会有关委员会征求意见"⟩
theorem rule_888f755b0196_47 (e : Evidence) :
    review check_888f755b0196_47 e = .missing ↔ gap check_888f755b0196_47 e :=
  gap_iff check_888f755b0196_47 e
example : tests check_888f755b0196_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第五十七条（节选）　经过修改的法规，应当载明修改机关、修改日期、批准机关、批准日期。
登记备案要求
-/
def check_888f755b0196_57 : Rule := ⟨"经过修改的法规，", none, "", none, .register, "载明", "修改机关、修改日期、批准机关、批准日期"⟩
theorem rule_888f755b0196_57 (e : Evidence) :
    review check_888f755b0196_57 e = .missing ↔ gap check_888f755b0196_57 e :=
  gap_iff check_888f755b0196_57 e
example : tests check_888f755b0196_57 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
