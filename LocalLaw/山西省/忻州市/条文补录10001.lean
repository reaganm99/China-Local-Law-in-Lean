import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第五十三条（节选）　表决稿应当在交付全体会议表决前印发常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_d7404f1a78c8_53 : Rule :=
  ⟨"表决稿应当", .occasion, "在交付全体会议表决前印发常务委员会组成人员"⟩
theorem rule_d7404f1a78c8_53 (e : Evidence) :
    (review check_d7404f1a78c8_53 e = .matched ↔
      e.scope check_d7404f1a78c8_53.context = .yes ∧ e.linked = .yes ∧
      e.action check_d7404f1a78c8_53.conduct = .yes ∧ e.qualification check_d7404f1a78c8_53.aspect check_d7404f1a78c8_53.conduct = .yes) ∧
    (review check_d7404f1a78c8_53 e = .wrongQualification ↔
      e.scope check_d7404f1a78c8_53.context = .yes ∧ e.linked = .yes ∧
      e.action check_d7404f1a78c8_53.conduct = .yes ∧ e.qualification check_d7404f1a78c8_53.aspect check_d7404f1a78c8_53.conduct = .no) :=
  outcomes check_d7404f1a78c8_53 e
example : tests check_d7404f1a78c8_53 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
