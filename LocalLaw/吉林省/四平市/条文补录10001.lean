import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第十七条（节选）　热用户应当按照供热合同约定向热经营企业交纳热费。
义务限定核对·依据或标准
-/
def check_efd72403a056_17 : Rule :=
  ⟨"热用户应当", .basis, "按照供热合同约定向热经营企业交纳热费"⟩
theorem rule_efd72403a056_17 (e : Evidence) :
    (review check_efd72403a056_17 e = .matched ↔
      e.scope check_efd72403a056_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_efd72403a056_17.conduct = .yes ∧ e.qualification check_efd72403a056_17.aspect check_efd72403a056_17.conduct = .yes) ∧
    (review check_efd72403a056_17 e = .wrongQualification ↔
      e.scope check_efd72403a056_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_efd72403a056_17.conduct = .yes ∧ e.qualification check_efd72403a056_17.aspect check_efd72403a056_17.conduct = .no) :=
  outcomes check_efd72403a056_17 e
example : tests check_efd72403a056_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第三条（节选）　国家工作人员、人大代表、政协委员，共产党员、共青团员、模范人物、社会公众人物应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_46b432d5a4a8_3 : Rule :=
  ⟨"国家工作人员、人大代表、政协委员，共产党员、共青团员、模范人物、社会公众人物应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_46b432d5a4a8_3 (e : Evidence) :
    (review check_46b432d5a4a8_3 e = .matched ↔
      e.scope check_46b432d5a4a8_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_46b432d5a4a8_3.conduct = .yes ∧ e.qualification check_46b432d5a4a8_3.aspect check_46b432d5a4a8_3.conduct = .yes) ∧
    (review check_46b432d5a4a8_3 e = .wrongQualification ↔
      e.scope check_46b432d5a4a8_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_46b432d5a4a8_3.conduct = .yes ∧ e.qualification check_46b432d5a4a8_3.aspect check_46b432d5a4a8_3.conduct = .no) :=
  outcomes check_46b432d5a4a8_3 e
example : tests check_46b432d5a4a8_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
