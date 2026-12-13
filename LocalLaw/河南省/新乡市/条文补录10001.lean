import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第三十一条（节选）　国有不可移动文物应当在保证文物安全的前提下向公众开放，鼓励非国有不可移动文物向公众开放。
义务限定核对·时间地点或场合
-/
def check_0b76e1a64b9a_31 : Rule :=
  ⟨"国有不可移动文物应当", .occasion, "在保证文物安全的前提下向公众开放，鼓励非国有不可移动文物向公众开放"⟩
theorem rule_0b76e1a64b9a_31 (e : Evidence) :
    (review check_0b76e1a64b9a_31 e = .matched ↔
      e.scope check_0b76e1a64b9a_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_0b76e1a64b9a_31.conduct = .yes ∧ e.qualification check_0b76e1a64b9a_31.aspect check_0b76e1a64b9a_31.conduct = .yes) ∧
    (review check_0b76e1a64b9a_31 e = .wrongQualification ↔
      e.scope check_0b76e1a64b9a_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_0b76e1a64b9a_31.conduct = .yes ∧ e.qualification check_0b76e1a64b9a_31.aspect check_0b76e1a64b9a_31.conduct = .no) :=
  outcomes check_0b76e1a64b9a_31 e
example : tests check_0b76e1a64b9a_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第六条（节选）　国家公职人员、人大代表、政协委员、先进模范人物、教育工作者、社会公众人物等应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_7455332e5ef5_6 : Rule :=
  ⟨"国家公职人员、人大代表、政协委员、先进模范人物、教育工作者、社会公众人物等应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_7455332e5ef5_6 (e : Evidence) :
    (review check_7455332e5ef5_6 e = .matched ↔
      e.scope check_7455332e5ef5_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_7455332e5ef5_6.conduct = .yes ∧ e.qualification check_7455332e5ef5_6.aspect check_7455332e5ef5_6.conduct = .yes) ∧
    (review check_7455332e5ef5_6 e = .wrongQualification ↔
      e.scope check_7455332e5ef5_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_7455332e5ef5_6.conduct = .yes ∧ e.qualification check_7455332e5ef5_6.aspect check_7455332e5ef5_6.conduct = .no) :=
  outcomes check_7455332e5ef5_6 e
example : tests check_7455332e5ef5_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
