import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第十八条（节选）　养犬登记证期满需继续养犬的，养犬人应当在有效期届满三十日前向养犬登记机关申请办理延续登记。
登记备案要求
-/
def check_01e2342ef382_18 : Rule := ⟨"养犬登记证期满需继续养犬的，养犬人", none, "在有效期届满三十日前向养犬登记机关申请办理延续", none, .register, "登记", ""⟩
theorem rule_01e2342ef382_18 (e : Evidence) :
    review check_01e2342ef382_18 e = .missing ↔ gap check_01e2342ef382_18 e :=
  gap_iff check_01e2342ef382_18 e
example : tests check_01e2342ef382_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第四十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_fdd75db03942_42 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_fdd75db03942_42 (e : Evidence) :
    review check_fdd75db03942_42 e = .missing ↔ gap check_fdd75db03942_42 e :=
  gap_iff check_fdd75db03942_42 e
example : tests check_fdd75db03942_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第六十五条（节选）　经过修改的地方性法规，应当载明修改机关、修改日期和批准机关、批准日期。
登记备案要求
-/
def check_fdd75db03942_65 : Rule := ⟨"经过修改的地方性法规，", none, "", none, .register, "载明", "修改机关、修改日期和批准机关、批准日期"⟩
theorem rule_fdd75db03942_65 (e : Evidence) :
    review check_fdd75db03942_65 e = .missing ↔ gap check_fdd75db03942_65 e :=
  gap_iff check_fdd75db03942_65 e
example : tests check_fdd75db03942_65 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
