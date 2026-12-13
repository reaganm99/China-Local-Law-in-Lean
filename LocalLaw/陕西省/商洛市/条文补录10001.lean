import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第二十条（节选）　国家、集体投资建设的农村居民饮水集中供水工程应当通过招投标确定施工单位和监理单位。
义务限定核对·行为方式
-/
def check_fa45f9e20bd7_20 : Rule :=
  ⟨"国家、集体投资建设的农村居民饮水集中供水工程应当", .means, "通过招投标确定施工单位和监理单位"⟩
theorem rule_fa45f9e20bd7_20 (e : Evidence) :
    (review check_fa45f9e20bd7_20 e = .matched ↔
      e.scope check_fa45f9e20bd7_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_fa45f9e20bd7_20.conduct = .yes ∧ e.qualification check_fa45f9e20bd7_20.aspect check_fa45f9e20bd7_20.conduct = .yes) ∧
    (review check_fa45f9e20bd7_20 e = .wrongQualification ↔
      e.scope check_fa45f9e20bd7_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_fa45f9e20bd7_20.conduct = .yes ∧ e.qualification check_fa45f9e20bd7_20.aspect check_fa45f9e20bd7_20.conduct = .no) :=
  outcomes check_fa45f9e20bd7_20 e
example : tests check_fa45f9e20bd7_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第二十三条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办公室应当在会议举行七日前将法规草案发给常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_00137d7bc0d4_23 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办公室应当", .occasion, "在会议举行七日前将法规草案发给常务委员会组成人员"⟩
theorem rule_00137d7bc0d4_23 (e : Evidence) :
    (review check_00137d7bc0d4_23 e = .matched ↔
      e.scope check_00137d7bc0d4_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_00137d7bc0d4_23.conduct = .yes ∧ e.qualification check_00137d7bc0d4_23.aspect check_00137d7bc0d4_23.conduct = .yes) ∧
    (review check_00137d7bc0d4_23 e = .wrongQualification ↔
      e.scope check_00137d7bc0d4_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_00137d7bc0d4_23.conduct = .yes ∧ e.qualification check_00137d7bc0d4_23.aspect check_00137d7bc0d4_23.conduct = .no) :=
  outcomes check_00137d7bc0d4_23 e
example : tests check_00137d7bc0d4_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
