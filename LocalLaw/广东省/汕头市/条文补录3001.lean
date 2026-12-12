import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第十七条（节选）　听证通知书应当写明举行听证会的时间、地点。
明示记载内容核对
-/
def check_273e78f1c4f8_17 : Rule := ⟨"听证通知书", .record, none, "写明", "举行听证会的时间", ["地点"]⟩
theorem rule_273e78f1c4f8_17 (e : Evidence) :
    review check_273e78f1c4f8_17 e = .unmet ↔ deficient check_273e78f1c4f8_17 e :=
  gap_iff check_273e78f1c4f8_17 e
example : tests check_273e78f1c4f8_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第三十四条（节选）　供水企业与用户应当签订供用水合同，
签署事项核对
-/
def check_1483ca679844_34 : Rule := ⟨"供水企业与用户", .sign, none, "签订", "供用水合同", []⟩
theorem rule_1483ca679844_34 (e : Evidence) :
    review check_1483ca679844_34 e = .unmet ↔ deficient check_1483ca679844_34 e :=
  gap_iff check_1483ca679844_34 e
example : tests check_1483ca679844_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
