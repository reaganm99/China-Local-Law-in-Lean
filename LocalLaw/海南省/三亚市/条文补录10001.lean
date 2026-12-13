import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第三十二条（节选）　法制委员会对重要的不同意见应当在审议结果的报告中予以说明。
义务限定核对·时间地点或场合
-/
def check_f499fe853f4c_32 : Rule :=
  ⟨"法制委员会对重要的不同意见应当", .occasion, "在审议结果的报告中予以说明"⟩
theorem rule_f499fe853f4c_32 (e : Evidence) :
    (review check_f499fe853f4c_32 e = .matched ↔
      e.scope check_f499fe853f4c_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_f499fe853f4c_32.conduct = .yes ∧ e.qualification check_f499fe853f4c_32.aspect check_f499fe853f4c_32.conduct = .yes) ∧
    (review check_f499fe853f4c_32 e = .wrongQualification ↔
      e.scope check_f499fe853f4c_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_f499fe853f4c_32.conduct = .yes ∧ e.qualification check_f499fe853f4c_32.aspect check_f499fe853f4c_32.conduct = .no) :=
  outcomes check_f499fe853f4c_32 e
example : tests check_f499fe853f4c_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
