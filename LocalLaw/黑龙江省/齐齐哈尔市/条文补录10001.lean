import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第二条（节选）　在本行政区域内开发旅游资源，从事旅游经营，实施旅游监督管理，参与旅游活动的组织和个人，必须遵守本条例。
义务限定核对·依据或标准
-/
def check_ce9593fa4c29_2 : Rule :=
  ⟨"在本行政区域内开发旅游资源，从事旅游经营，实施旅游监督管理，参与旅游活动的组织和个人，必须", .basis, "遵守本条例"⟩
theorem rule_ce9593fa4c29_2 (e : Evidence) :
    (review check_ce9593fa4c29_2 e = .matched ↔
      e.scope check_ce9593fa4c29_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_ce9593fa4c29_2.conduct = .yes ∧ e.qualification check_ce9593fa4c29_2.aspect check_ce9593fa4c29_2.conduct = .yes) ∧
    (review check_ce9593fa4c29_2 e = .wrongQualification ↔
      e.scope check_ce9593fa4c29_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_ce9593fa4c29_2.conduct = .yes ∧ e.qualification check_ce9593fa4c29_2.aspect check_ce9593fa4c29_2.conduct = .no) :=
  outcomes check_ce9593fa4c29_2 e
example : tests check_ce9593fa4c29_2 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
