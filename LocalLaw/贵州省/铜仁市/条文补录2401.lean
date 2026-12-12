import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第八条（节选）　因重大公共基础设施建设，确需修改山体保护规划的，应当按照原批准程序报批后向社会公布。
公示公开要求
-/
def check_aa4f062b9e25_8 : Rule := ⟨"因重大公共基础设施建设，确需修改山体保护规划的，", none, "按照原批准程序报批后", some "向社会", .publish, "公布", ""⟩
theorem rule_aa4f062b9e25_8 (e : Evidence) :
    review check_aa4f062b9e25_8 e = .missing ↔ gap check_aa4f062b9e25_8 e :=
  gap_iff check_aa4f062b9e25_8 e
example : tests check_aa4f062b9e25_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第十五条（节选）　法规案在常务委员会会议召开的三十日前，提案人应当向常务委员会和有关专门委员会报送法规案文本。
报告报送要求
-/
def check_dfa8fd5d6c45_15 : Rule := ⟨"法规案在常务委员会会议召开的三十日前，提案人", none, "向常务委员会和有关专门委员会", none, .report, "报送", "法规案文本"⟩
theorem rule_dfa8fd5d6c45_15 (e : Evidence) :
    review check_dfa8fd5d6c45_15 e = .missing ↔ gap check_dfa8fd5d6c45_15 e :=
  gap_iff check_dfa8fd5d6c45_15 e
example : tests check_dfa8fd5d6c45_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_dfa8fd5d6c45_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_dfa8fd5d6c45_36 (e : Evidence) :
    review check_dfa8fd5d6c45_36 e = .missing ↔ gap check_dfa8fd5d6c45_36 e :=
  gap_iff check_dfa8fd5d6c45_36 e
example : tests check_dfa8fd5d6c45_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第四十九条（节选）　地方性法规的公告应当载明该法规的制定机关、批准机关，
登记备案要求
-/
def check_dfa8fd5d6c45_49 : Rule := ⟨"地方性法规的公告", none, "", none, .register, "载明", "该法规的制定机关、批准机关"⟩
theorem rule_dfa8fd5d6c45_49 (e : Evidence) :
    review check_dfa8fd5d6c45_49 e = .missing ↔ gap check_dfa8fd5d6c45_49 e :=
  gap_iff check_dfa8fd5d6c45_49 e
example : tests check_dfa8fd5d6c45_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第五十二条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_dfa8fd5d6c45_52 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_dfa8fd5d6c45_52 (e : Evidence) :
    review check_dfa8fd5d6c45_52 e = .missing ↔ gap check_dfa8fd5d6c45_52 e :=
  gap_iff check_dfa8fd5d6c45_52 e
example : tests check_dfa8fd5d6c45_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
