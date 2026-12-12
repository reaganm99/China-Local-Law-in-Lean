import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第三十五条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_10f051256158_35 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_10f051256158_35 (e : Evidence) :
    review check_10f051256158_35 e = .unmet ↔ deficient check_10f051256158_35 e :=
  gap_iff check_10f051256158_35 e
example : tests check_10f051256158_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第四十八条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_4644d65bf309_48 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_4644d65bf309_48 (e : Evidence) :
    review check_4644d65bf309_48 e = .unmet ↔ deficient check_4644d65bf309_48 e :=
  gap_iff check_4644d65bf309_48 e
example : tests check_4644d65bf309_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第四十九条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_4644d65bf309_49 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_4644d65bf309_49 (e : Evidence) :
    review check_4644d65bf309_49 e = .unmet ↔ deficient check_4644d65bf309_49 e :=
  gap_iff check_4644d65bf309_49 e
example : tests check_4644d65bf309_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第五十三条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_4644d65bf309_53 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_4644d65bf309_53 (e : Evidence) :
    review check_4644d65bf309_53 e = .unmet ↔ deficient check_4644d65bf309_53 e :=
  gap_iff check_4644d65bf309_53 e
example : tests check_4644d65bf309_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
