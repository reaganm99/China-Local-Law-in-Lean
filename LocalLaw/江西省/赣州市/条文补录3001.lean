import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第五十四条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_f0f6c9e5c15a_54 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_f0f6c9e5c15a_54 (e : Evidence) :
    review check_f0f6c9e5c15a_54 e = .unmet ↔ deficient check_f0f6c9e5c15a_54 e :=
  gap_iff check_f0f6c9e5c15a_54 e
example : tests check_f0f6c9e5c15a_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第五十九条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_f0f6c9e5c15a_59 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_f0f6c9e5c15a_59 (e : Evidence) :
    review check_f0f6c9e5c15a_59 e = .unmet ↔ deficient check_f0f6c9e5c15a_59 e :=
  gap_iff check_f0f6c9e5c15a_59 e
example : tests check_f0f6c9e5c15a_59 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
