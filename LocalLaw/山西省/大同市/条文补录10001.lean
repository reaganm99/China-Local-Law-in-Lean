import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第三十二条（节选）　市人民代表大会常务委员会每年应当围绕全市中心工作，选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对有关法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定实施情况组织检查。
义务限定核对·所涉对象
-/
def check_d204bd00ac2f_32 : Rule :=
  ⟨"市人民代表大会常务委员会每年应当", .target, "围绕全市中心工作，选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对有关法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定实施情况组织检查"⟩
theorem rule_d204bd00ac2f_32 (e : Evidence) :
    (review check_d204bd00ac2f_32 e = .matched ↔
      e.scope check_d204bd00ac2f_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_d204bd00ac2f_32.conduct = .yes ∧ e.qualification check_d204bd00ac2f_32.aspect check_d204bd00ac2f_32.conduct = .yes) ∧
    (review check_d204bd00ac2f_32 e = .wrongQualification ↔
      e.scope check_d204bd00ac2f_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_d204bd00ac2f_32.conduct = .yes ∧ e.qualification check_d204bd00ac2f_32.aspect check_d204bd00ac2f_32.conduct = .no) :=
  outcomes check_d204bd00ac2f_32 e
example : tests check_d204bd00ac2f_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
