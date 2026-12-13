import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第十三条（节选）　听取意见情况应当在法规草案的说明中加以反映。
义务限定核对·时间地点或场合
-/
def check_f014f29b09b3_13 : Rule :=
  ⟨"听取意见情况应当", .occasion, "在法规草案的说明中加以反映"⟩
theorem rule_f014f29b09b3_13 (e : Evidence) :
    (review check_f014f29b09b3_13 e = .matched ↔
      e.scope check_f014f29b09b3_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_f014f29b09b3_13.conduct = .yes ∧ e.qualification check_f014f29b09b3_13.aspect check_f014f29b09b3_13.conduct = .yes) ∧
    (review check_f014f29b09b3_13 e = .wrongQualification ↔
      e.scope check_f014f29b09b3_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_f014f29b09b3_13.conduct = .yes ∧ e.qualification check_f014f29b09b3_13.aspect check_f014f29b09b3_13.conduct = .no) :=
  outcomes check_f014f29b09b3_13 e
example : tests check_f014f29b09b3_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第三条（节选）　村寨规划、建设和管理应当坚持以人为本，因地制宜、节约用地、集约发展、科学管理、规划先行的基本原则。
义务限定核对·原则要求
-/
def check_e20c5a812fd7_3 : Rule :=
  ⟨"村寨规划、建设和管理应当", .principle, "坚持以人为本，因地制宜、节约用地、集约发展、科学管理、规划先行的基本原则"⟩
theorem rule_e20c5a812fd7_3 (e : Evidence) :
    (review check_e20c5a812fd7_3 e = .matched ↔
      e.scope check_e20c5a812fd7_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_e20c5a812fd7_3.conduct = .yes ∧ e.qualification check_e20c5a812fd7_3.aspect check_e20c5a812fd7_3.conduct = .yes) ∧
    (review check_e20c5a812fd7_3 e = .wrongQualification ↔
      e.scope check_e20c5a812fd7_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_e20c5a812fd7_3.conduct = .yes ∧ e.qualification check_e20c5a812fd7_3.aspect check_e20c5a812fd7_3.conduct = .no) :=
  outcomes check_e20c5a812fd7_3 e
example : tests check_e20c5a812fd7_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
