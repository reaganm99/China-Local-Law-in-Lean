import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第二十条（节选）　年度立法计划及其调整情况应当在主任会议通过后及时抄送省人民代表大会常务委员会法制工作机构。
义务限定核对·时间地点或场合
-/
def check_90a8829823c6_20 : Rule :=
  ⟨"年度立法计划及其调整情况应当", .occasion, "在主任会议通过后及时抄送省人民代表大会常务委员会法制工作机构"⟩
theorem rule_90a8829823c6_20 (e : Evidence) :
    (review check_90a8829823c6_20 e = .matched ↔
      e.scope check_90a8829823c6_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_90a8829823c6_20.conduct = .yes ∧ e.qualification check_90a8829823c6_20.aspect check_90a8829823c6_20.conduct = .yes) ∧
    (review check_90a8829823c6_20 e = .wrongQualification ↔
      e.scope check_90a8829823c6_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_90a8829823c6_20.conduct = .yes ∧ e.qualification check_90a8829823c6_20.aspect check_90a8829823c6_20.conduct = .no) :=
  outcomes check_90a8829823c6_20 e
example : tests check_90a8829823c6_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
