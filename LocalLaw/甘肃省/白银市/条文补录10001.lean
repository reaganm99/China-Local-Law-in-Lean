import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第三条（节选）　城市管理综合执法应当坚持以人为本，依法治理，注重执法与教育、疏导、服务相结合，做到规范执法、文明执法，注重法律效果与社会效果的统一。
义务限定核对·原则要求
-/
def check_8915c30b0427_3 : Rule :=
  ⟨"城市管理综合执法应当", .principle, "坚持以人为本，依法治理，注重执法与教育、疏导、服务相结合，做到规范执法、文明执法，注重法律效果与社会效果的统一"⟩
theorem rule_8915c30b0427_3 (e : Evidence) :
    (review check_8915c30b0427_3 e = .matched ↔
      e.scope check_8915c30b0427_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_8915c30b0427_3.conduct = .yes ∧ e.qualification check_8915c30b0427_3.aspect check_8915c30b0427_3.conduct = .yes) ∧
    (review check_8915c30b0427_3 e = .wrongQualification ↔
      e.scope check_8915c30b0427_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_8915c30b0427_3.conduct = .yes ∧ e.qualification check_8915c30b0427_3.aspect check_8915c30b0427_3.conduct = .no) :=
  outcomes check_8915c30b0427_3 e
example : tests check_8915c30b0427_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
