import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第六十六条（节选）　地方性法规标题的题注应当载明制定机关、通过日期和批准机关、批准日期。
明示记载内容核对
-/
def check_36473c9b213a_66 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期和批准机关、批准日期", []⟩
theorem rule_36473c9b213a_66 (e : Evidence) :
    review check_36473c9b213a_66 e = .unmet ↔ deficient check_36473c9b213a_66 e :=
  gap_iff check_36473c9b213a_66 e
example : tests check_36473c9b213a_66 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第二十五条（节选）　供水单位、用水户双方应当签订供用水合同，
签署事项核对
-/
def check_85f4f6db0340_25 : Rule := ⟨"供水单位、用水户双方", .sign, none, "签订", "供用水合同", []⟩
theorem rule_85f4f6db0340_25 (e : Evidence) :
    review check_85f4f6db0340_25 e = .unmet ↔ deficient check_85f4f6db0340_25 e :=
  gap_iff check_85f4f6db0340_25 e
example : tests check_85f4f6db0340_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
