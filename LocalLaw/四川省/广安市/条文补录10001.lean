import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第八条（节选）　国家机关工作人员、人大代表、政协委员、教育工作者、医务工作者、先进模范人物等应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_f7999c9f8478_8 : Rule :=
  ⟨"国家机关工作人员、人大代表、政协委员、教育工作者、医务工作者、先进模范人物等应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_f7999c9f8478_8 (e : Evidence) :
    (review check_f7999c9f8478_8 e = .matched ↔
      e.scope check_f7999c9f8478_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_f7999c9f8478_8.conduct = .yes ∧ e.qualification check_f7999c9f8478_8.aspect check_f7999c9f8478_8.conduct = .yes) ∧
    (review check_f7999c9f8478_8 e = .wrongQualification ↔
      e.scope check_f7999c9f8478_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_f7999c9f8478_8.conduct = .yes ∧ e.qualification check_f7999c9f8478_8.aspect check_f7999c9f8478_8.conduct = .no) :=
  outcomes check_f7999c9f8478_8 e
example : tests check_f7999c9f8478_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
