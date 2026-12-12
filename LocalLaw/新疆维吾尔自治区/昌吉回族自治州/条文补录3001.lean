import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第五十六条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_6c7a4130b23d_56 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_6c7a4130b23d_56 (e : Evidence) :
    review check_6c7a4130b23d_56 e = .unmet ↔ deficient check_6c7a4130b23d_56 e :=
  gap_iff check_6c7a4130b23d_56 e
example : tests check_6c7a4130b23d_56 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第六十三条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_6c7a4130b23d_63 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_6c7a4130b23d_63 (e : Evidence) :
    review check_6c7a4130b23d_63 e = .unmet ↔ deficient check_6c7a4130b23d_63 e :=
  gap_iff check_6c7a4130b23d_63 e
example : tests check_6c7a4130b23d_63 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
