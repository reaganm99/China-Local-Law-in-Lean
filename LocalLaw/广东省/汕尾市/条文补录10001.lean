import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第十八条（节选）　可回收物、有害垃圾应当按照生活垃圾分类投放管理责任人确定的时间、地点、方式收集。
义务限定核对·依据或标准
-/
def check_6bcbf1f710e4_18 : Rule :=
  ⟨"可回收物、有害垃圾应当", .basis, "按照生活垃圾分类投放管理责任人确定的时间、地点、方式收集"⟩
theorem rule_6bcbf1f710e4_18 (e : Evidence) :
    (review check_6bcbf1f710e4_18 e = .matched ↔
      e.scope check_6bcbf1f710e4_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_6bcbf1f710e4_18.conduct = .yes ∧ e.qualification check_6bcbf1f710e4_18.aspect check_6bcbf1f710e4_18.conduct = .yes) ∧
    (review check_6bcbf1f710e4_18 e = .wrongQualification ↔
      e.scope check_6bcbf1f710e4_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_6bcbf1f710e4_18.conduct = .yes ∧ e.qualification check_6bcbf1f710e4_18.aspect check_6bcbf1f710e4_18.conduct = .no) :=
  outcomes check_6bcbf1f710e4_18 e
example : tests check_6bcbf1f710e4_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
