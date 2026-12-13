import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第三十六条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办公室应当在会议举行的七日前将法规草案及相关材料发给常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_220289818c48_36 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办公室应当", .occasion, "在会议举行的七日前将法规草案及相关材料发给常务委员会组成人员"⟩
theorem rule_220289818c48_36 (e : Evidence) :
    (review check_220289818c48_36 e = .matched ↔
      e.scope check_220289818c48_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_220289818c48_36.conduct = .yes ∧ e.qualification check_220289818c48_36.aspect check_220289818c48_36.conduct = .yes) ∧
    (review check_220289818c48_36 e = .wrongQualification ↔
      e.scope check_220289818c48_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_220289818c48_36.conduct = .yes ∧ e.qualification check_220289818c48_36.aspect check_220289818c48_36.conduct = .no) :=
  outcomes check_220289818c48_36 e
example : tests check_220289818c48_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
