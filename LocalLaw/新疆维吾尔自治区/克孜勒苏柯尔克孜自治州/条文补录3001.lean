import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第二十五条（节选）　提案人向自治州人民代表大会提出的议案，应当写明议案的理由及解决问题的方案。
明示记载内容核对
-/
def check_073362df1073_25 : Rule := ⟨"提案人向自治州人民代表大会提出的议案，", .record, none, "写明", "议案的理由及解决问题的方案", []⟩
theorem rule_073362df1073_25 (e : Evidence) :
    review check_073362df1073_25 e = .unmet ↔ deficient check_073362df1073_25 e :=
  gap_iff check_073362df1073_25 e
example : tests check_073362df1073_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第四十二条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_073362df1073_42 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_073362df1073_42 (e : Evidence) :
    review check_073362df1073_42 e = .unmet ↔ deficient check_073362df1073_42 e :=
  gap_iff check_073362df1073_42 e
example : tests check_073362df1073_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第四十八条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_073362df1073_48 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_073362df1073_48 (e : Evidence) :
    review check_073362df1073_48 e = .unmet ↔ deficient check_073362df1073_48 e :=
  gap_iff check_073362df1073_48 e
example : tests check_073362df1073_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
