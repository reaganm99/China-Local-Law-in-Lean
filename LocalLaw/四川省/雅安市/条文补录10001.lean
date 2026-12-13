import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第二十五条（节选）　新村聚居点内机动车、非机动车应当在停车场或者其他准许停放车辆的区域规范停放。
义务限定核对·时间地点或场合
-/
def check_4242d7f52e37_25 : Rule :=
  ⟨"新村聚居点内机动车、非机动车应当", .occasion, "在停车场或者其他准许停放车辆的区域规范停放"⟩
theorem rule_4242d7f52e37_25 (e : Evidence) :
    (review check_4242d7f52e37_25 e = .matched ↔
      e.scope check_4242d7f52e37_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_4242d7f52e37_25.conduct = .yes ∧ e.qualification check_4242d7f52e37_25.aspect check_4242d7f52e37_25.conduct = .yes) ∧
    (review check_4242d7f52e37_25 e = .wrongQualification ↔
      e.scope check_4242d7f52e37_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_4242d7f52e37_25.conduct = .yes ∧ e.qualification check_4242d7f52e37_25.aspect check_4242d7f52e37_25.conduct = .no) :=
  outcomes check_4242d7f52e37_25 e
example : tests check_4242d7f52e37_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第四十五条（节选）　水电站应当按照批准的取水许可规定条件泄放最小下泄流量。
义务限定核对·依据或标准
-/
def check_8eb83104e554_45 : Rule :=
  ⟨"水电站应当", .basis, "按照批准的取水许可规定条件泄放最小下泄流量"⟩
theorem rule_8eb83104e554_45 (e : Evidence) :
    (review check_8eb83104e554_45 e = .matched ↔
      e.scope check_8eb83104e554_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_8eb83104e554_45.conduct = .yes ∧ e.qualification check_8eb83104e554_45.aspect check_8eb83104e554_45.conduct = .yes) ∧
    (review check_8eb83104e554_45 e = .wrongQualification ↔
      e.scope check_8eb83104e554_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_8eb83104e554_45.conduct = .yes ∧ e.qualification check_8eb83104e554_45.aspect check_8eb83104e554_45.conduct = .no) :=
  outcomes check_8eb83104e554_45 e
example : tests check_8eb83104e554_45 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
