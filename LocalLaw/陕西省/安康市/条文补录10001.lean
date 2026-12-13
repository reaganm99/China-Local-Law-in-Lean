import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第五十三条（节选）　新闻媒体应当依法对生态文明建设活动以及国家机关履行生态文明建设职责情况进行舆论监督。
义务限定核对·依据或标准
-/
def check_5d7e0c0b3893_53 : Rule :=
  ⟨"新闻媒体应当", .basis, "依法对生态文明建设活动以及国家机关履行生态文明建设职责情况进行舆论监督"⟩
theorem rule_5d7e0c0b3893_53 (e : Evidence) :
    (review check_5d7e0c0b3893_53 e = .matched ↔
      e.scope check_5d7e0c0b3893_53.context = .yes ∧ e.linked = .yes ∧
      e.action check_5d7e0c0b3893_53.conduct = .yes ∧ e.qualification check_5d7e0c0b3893_53.aspect check_5d7e0c0b3893_53.conduct = .yes) ∧
    (review check_5d7e0c0b3893_53 e = .wrongQualification ↔
      e.scope check_5d7e0c0b3893_53.context = .yes ∧ e.linked = .yes ∧
      e.action check_5d7e0c0b3893_53.conduct = .yes ∧ e.qualification check_5d7e0c0b3893_53.aspect check_5d7e0c0b3893_53.conduct = .no) :=
  outcomes check_5d7e0c0b3893_53 e
example : tests check_5d7e0c0b3893_53 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
