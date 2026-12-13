import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第六十三条（节选）　新闻媒体应当依法对生态文明建设活动以及国家机关履行生态文明建设职责情况进行舆论监督。
义务限定核对·依据或标准
-/
def check_d8d4949f1a9a_63 : Rule :=
  ⟨"新闻媒体应当", .basis, "依法对生态文明建设活动以及国家机关履行生态文明建设职责情况进行舆论监督"⟩
theorem rule_d8d4949f1a9a_63 (e : Evidence) :
    (review check_d8d4949f1a9a_63 e = .matched ↔
      e.scope check_d8d4949f1a9a_63.context = .yes ∧ e.linked = .yes ∧
      e.action check_d8d4949f1a9a_63.conduct = .yes ∧ e.qualification check_d8d4949f1a9a_63.aspect check_d8d4949f1a9a_63.conduct = .yes) ∧
    (review check_d8d4949f1a9a_63 e = .wrongQualification ↔
      e.scope check_d8d4949f1a9a_63.context = .yes ∧ e.linked = .yes ∧
      e.action check_d8d4949f1a9a_63.conduct = .yes ∧ e.qualification check_d8d4949f1a9a_63.aspect check_d8d4949f1a9a_63.conduct = .no) :=
  outcomes check_d8d4949f1a9a_63 e
example : tests check_d8d4949f1a9a_63 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
