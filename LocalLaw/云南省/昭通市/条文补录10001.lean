import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第十一条（节选）　年度立法计划草案一般应当在上一年的第四季度拟定。
义务限定核对·时间地点或场合
-/
def check_c0867edde735_11 : Rule :=
  ⟨"年度立法计划草案一般应当", .occasion, "在上一年的第四季度拟定"⟩
theorem rule_c0867edde735_11 (e : Evidence) :
    (review check_c0867edde735_11 e = .matched ↔
      e.scope check_c0867edde735_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0867edde735_11.conduct = .yes ∧ e.qualification check_c0867edde735_11.aspect check_c0867edde735_11.conduct = .yes) ∧
    (review check_c0867edde735_11 e = .wrongQualification ↔
      e.scope check_c0867edde735_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0867edde735_11.conduct = .yes ∧ e.qualification check_c0867edde735_11.aspect check_c0867edde735_11.conduct = .no) :=
  outcomes check_c0867edde735_11 e
example : tests check_c0867edde735_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
