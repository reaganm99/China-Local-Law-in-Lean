import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第二十六条（节选）　提案人修改完善后再次向常务委员会提出的，有关委员会应当向主任会议报告，
报告报送要求
-/
def check_8758a9f61eb9_26 : Rule := ⟨"提案人修改完善后再次向常务委员会提出的，有关委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_8758a9f61eb9_26 (e : Evidence) :
    review check_8758a9f61eb9_26 e = .missing ↔ gap check_8758a9f61eb9_26 e :=
  gap_iff check_8758a9f61eb9_26 e
example : tests check_8758a9f61eb9_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第三十九条（节选）　拟提请审议通过的地方性法规案，应当报送省人民代表大会及其常务委员会有关委员会征求意见。
报告报送要求
-/
def check_8758a9f61eb9_39 : Rule := ⟨"拟提请审议通过的地方性法规案，", none, "", none, .report, "报送", "省人民代表大会及其常务委员会有关委员会征求意见"⟩
theorem rule_8758a9f61eb9_39 (e : Evidence) :
    review check_8758a9f61eb9_39 e = .missing ↔ gap check_8758a9f61eb9_39 e :=
  gap_iff check_8758a9f61eb9_39 e
example : tests check_8758a9f61eb9_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第五十一条（节选）　经过修改的法规，应当载明修改机关、修改日期、批准机关、批准日期。
登记备案要求
-/
def check_8758a9f61eb9_51 : Rule := ⟨"经过修改的法规，", none, "", none, .register, "载明", "修改机关、修改日期、批准机关、批准日期"⟩
theorem rule_8758a9f61eb9_51 (e : Evidence) :
    review check_8758a9f61eb9_51 e = .missing ↔ gap check_8758a9f61eb9_51 e :=
  gap_iff check_8758a9f61eb9_51 e
example : tests check_8758a9f61eb9_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
