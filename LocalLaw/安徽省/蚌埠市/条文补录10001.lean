import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第二十条（节选）　政府投资建设的公共停车设施和路内停车泊位应当坚持管理和经营相分离的原则，采用特许经营方式，实行收费管理，所得收入纳入政府非税收入，专项用于公共停车设施的建设、维护和路内停车泊位的管理。
义务限定核对·原则要求
-/
def check_ee42c72bc1f9_20 : Rule :=
  ⟨"政府投资建设的公共停车设施和路内停车泊位应当", .principle, "坚持管理和经营相分离的原则，采用特许经营方式，实行收费管理，所得收入纳入政府非税收入，专项用于公共停车设施的建设、维护和路内停车泊位的管理"⟩
theorem rule_ee42c72bc1f9_20 (e : Evidence) :
    (review check_ee42c72bc1f9_20 e = .matched ↔
      e.scope check_ee42c72bc1f9_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_ee42c72bc1f9_20.conduct = .yes ∧ e.qualification check_ee42c72bc1f9_20.aspect check_ee42c72bc1f9_20.conduct = .yes) ∧
    (review check_ee42c72bc1f9_20 e = .wrongQualification ↔
      e.scope check_ee42c72bc1f9_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_ee42c72bc1f9_20.conduct = .yes ∧ e.qualification check_ee42c72bc1f9_20.aspect check_ee42c72bc1f9_20.conduct = .no) :=
  outcomes check_ee42c72bc1f9_20 e
example : tests check_ee42c72bc1f9_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
