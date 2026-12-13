import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第三十六条（节选）　农村牧区扶贫开发项目建设应当依法进行环境影响评价，实行项目责任制、项目档案登记制、公告公示制等。
义务限定核对·依据或标准
-/
def check_c79355125bd7_36 : Rule :=
  ⟨"农村牧区扶贫开发项目建设应当", .basis, "依法进行环境影响评价，实行项目责任制、项目档案登记制、公告公示制等"⟩
theorem rule_c79355125bd7_36 (e : Evidence) :
    (review check_c79355125bd7_36 e = .matched ↔
      e.scope check_c79355125bd7_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_c79355125bd7_36.conduct = .yes ∧ e.qualification check_c79355125bd7_36.aspect check_c79355125bd7_36.conduct = .yes) ∧
    (review check_c79355125bd7_36 e = .wrongQualification ↔
      e.scope check_c79355125bd7_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_c79355125bd7_36.conduct = .yes ∧ e.qualification check_c79355125bd7_36.aspect check_c79355125bd7_36.conduct = .no) :=
  outcomes check_c79355125bd7_36 e
example : tests check_c79355125bd7_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
