import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第五十一条（节选）　法规草案表决稿应当在交付全体会议表决前印发常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_f3155e3327e6_51 : Rule :=
  ⟨"法规草案表决稿应当", .occasion, "在交付全体会议表决前印发常务委员会组成人员"⟩
theorem rule_f3155e3327e6_51 (e : Evidence) :
    (review check_f3155e3327e6_51 e = .matched ↔
      e.scope check_f3155e3327e6_51.context = .yes ∧ e.linked = .yes ∧
      e.action check_f3155e3327e6_51.conduct = .yes ∧ e.qualification check_f3155e3327e6_51.aspect check_f3155e3327e6_51.conduct = .yes) ∧
    (review check_f3155e3327e6_51 e = .wrongQualification ↔
      e.scope check_f3155e3327e6_51.context = .yes ∧ e.linked = .yes ∧
      e.action check_f3155e3327e6_51.conduct = .yes ∧ e.qualification check_f3155e3327e6_51.aspect check_f3155e3327e6_51.conduct = .no) :=
  outcomes check_f3155e3327e6_51 e
example : tests check_f3155e3327e6_51 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
