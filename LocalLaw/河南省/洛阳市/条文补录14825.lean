import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第六条（节选）　勘查矿产资源，必须依法申请，经批准取得探矿权，并办理登记。
义务限定核对·依据或标准
-/
def check_5a6081d19124_6 : Rule :=
  ⟨"勘查矿产资源，必须", .basis, "依法申请，经批准取得探矿权，并办理登记"⟩
theorem rule_5a6081d19124_6 (e : Evidence) :
    (review check_5a6081d19124_6 e = .matched ↔
      e.scope check_5a6081d19124_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_5a6081d19124_6.conduct = .yes ∧ e.qualification check_5a6081d19124_6.aspect check_5a6081d19124_6.conduct = .yes) ∧
    (review check_5a6081d19124_6 e = .wrongQualification ↔
      e.scope check_5a6081d19124_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_5a6081d19124_6.conduct = .yes ∧ e.qualification check_5a6081d19124_6.aspect check_5a6081d19124_6.conduct = .no) :=
  outcomes check_5a6081d19124_6 e
example : tests check_5a6081d19124_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第九条（节选）　开采矿产资源，必须依法申请，经批准取得采矿权，并办理登记。
义务限定核对·依据或标准
-/
def check_5a6081d19124_9 : Rule :=
  ⟨"开采矿产资源，必须", .basis, "依法申请，经批准取得采矿权，并办理登记"⟩
theorem rule_5a6081d19124_9 (e : Evidence) :
    (review check_5a6081d19124_9 e = .matched ↔
      e.scope check_5a6081d19124_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_5a6081d19124_9.conduct = .yes ∧ e.qualification check_5a6081d19124_9.aspect check_5a6081d19124_9.conduct = .yes) ∧
    (review check_5a6081d19124_9 e = .wrongQualification ↔
      e.scope check_5a6081d19124_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_5a6081d19124_9.conduct = .yes ∧ e.qualification check_5a6081d19124_9.aspect check_5a6081d19124_9.conduct = .no) :=
  outcomes check_5a6081d19124_9 e
example : tests check_5a6081d19124_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
