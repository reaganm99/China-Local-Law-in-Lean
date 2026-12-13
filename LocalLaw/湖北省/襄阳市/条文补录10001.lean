import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第二十一条（节选）　电动自行车应当在划定有停车标志、标线的地点规范停放。
义务限定核对·时间地点或场合
-/
def check_21b60e3b6c96_21 : Rule :=
  ⟨"电动自行车应当", .occasion, "在划定有停车标志、标线的地点规范停放"⟩
theorem rule_21b60e3b6c96_21 (e : Evidence) :
    (review check_21b60e3b6c96_21 e = .matched ↔
      e.scope check_21b60e3b6c96_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_21b60e3b6c96_21.conduct = .yes ∧ e.qualification check_21b60e3b6c96_21.aspect check_21b60e3b6c96_21.conduct = .yes) ∧
    (review check_21b60e3b6c96_21 e = .wrongQualification ↔
      e.scope check_21b60e3b6c96_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_21b60e3b6c96_21.conduct = .yes ∧ e.qualification check_21b60e3b6c96_21.aspect check_21b60e3b6c96_21.conduct = .no) :=
  outcomes check_21b60e3b6c96_21 e
example : tests check_21b60e3b6c96_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
