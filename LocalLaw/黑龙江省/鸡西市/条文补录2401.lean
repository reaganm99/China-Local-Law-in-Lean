import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第五十二条（节选）　公布地方性法规的公告应当载明该地方性法规的制定、批准机关和通过、批准、施行日期。
登记备案要求
-/
def check_e95efa563557_52 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该地方性法规的制定、批准机关和通过、批准、施行日期"⟩
theorem rule_e95efa563557_52 (e : Evidence) :
    review check_e95efa563557_52 e = .missing ↔ gap check_e95efa563557_52 e :=
  gap_iff check_e95efa563557_52 e
example : tests check_e95efa563557_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第六十八条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_e95efa563557_68 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e95efa563557_68 (e : Evidence) :
    review check_e95efa563557_68 e = .missing ↔ gap check_e95efa563557_68 e :=
  gap_iff check_e95efa563557_68 e
example : tests check_e95efa563557_68 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
