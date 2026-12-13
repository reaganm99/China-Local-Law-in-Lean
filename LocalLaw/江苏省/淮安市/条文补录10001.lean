import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第二十七条（节选）　免费道路停车泊位应当在路段显著位置设置机动车免费停放公示牌。
义务限定核对·时间地点或场合
-/
def check_abb0fd635a27_27 : Rule :=
  ⟨"免费道路停车泊位应当", .occasion, "在路段显著位置设置机动车免费停放公示牌"⟩
theorem rule_abb0fd635a27_27 (e : Evidence) :
    (review check_abb0fd635a27_27 e = .matched ↔
      e.scope check_abb0fd635a27_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_abb0fd635a27_27.conduct = .yes ∧ e.qualification check_abb0fd635a27_27.aspect check_abb0fd635a27_27.conduct = .yes) ∧
    (review check_abb0fd635a27_27 e = .wrongQualification ↔
      e.scope check_abb0fd635a27_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_abb0fd635a27_27.conduct = .yes ∧ e.qualification check_abb0fd635a27_27.aspect check_abb0fd635a27_27.conduct = .no) :=
  outcomes check_abb0fd635a27_27 e
example : tests check_abb0fd635a27_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
