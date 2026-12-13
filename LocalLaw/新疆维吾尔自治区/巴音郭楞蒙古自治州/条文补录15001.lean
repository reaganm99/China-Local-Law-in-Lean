import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第三十三条（节选）　在流域内进行交通设施建设应当按照环境影响评价要求的生态环境保护措施，不占或者少占草场、林地，对建设周期长、生态环境影响大的建设工程实行工程环境监理。
义务限定核对·依据或标准
-/
def check_573fad5025a7_33 : Rule :=
  ⟨"在流域内进行交通设施建设应当", .basis, "按照环境影响评价要求的生态环境保护措施，不占或者少占草场、林地，对建设周期长、生态环境影响大的建设工程实行工程环境监理"⟩
theorem rule_573fad5025a7_33 (e : Evidence) :
    (review check_573fad5025a7_33 e = .matched ↔
      e.scope check_573fad5025a7_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_573fad5025a7_33.conduct = .yes ∧ e.qualification check_573fad5025a7_33.aspect check_573fad5025a7_33.conduct = .yes) ∧
    (review check_573fad5025a7_33 e = .wrongQualification ↔
      e.scope check_573fad5025a7_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_573fad5025a7_33.conduct = .yes ∧ e.qualification check_573fad5025a7_33.aspect check_573fad5025a7_33.conduct = .no) :=
  outcomes check_573fad5025a7_33 e
example : tests check_573fad5025a7_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
