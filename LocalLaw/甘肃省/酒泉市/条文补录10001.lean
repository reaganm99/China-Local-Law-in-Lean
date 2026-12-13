import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第二十三条（节选）　专用消纳场应当作为建筑垃圾综合利用场址。
义务限定核对·用途限定
-/
def check_331d1c6e4aec_23 : Rule :=
  ⟨"专用消纳场应当", .purpose, "作为建筑垃圾综合利用场址"⟩
theorem rule_331d1c6e4aec_23 (e : Evidence) :
    (review check_331d1c6e4aec_23 e = .matched ↔
      e.scope check_331d1c6e4aec_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_331d1c6e4aec_23.conduct = .yes ∧ e.qualification check_331d1c6e4aec_23.aspect check_331d1c6e4aec_23.conduct = .yes) ∧
    (review check_331d1c6e4aec_23 e = .wrongQualification ↔
      e.scope check_331d1c6e4aec_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_331d1c6e4aec_23.conduct = .yes ∧ e.qualification check_331d1c6e4aec_23.aspect check_331d1c6e4aec_23.conduct = .no) :=
  outcomes check_331d1c6e4aec_23 e
example : tests check_331d1c6e4aec_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

end LocalLaw.Supplement
