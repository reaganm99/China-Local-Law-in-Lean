import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第二十六条（节选）　农村公路应当按照有关技术规范、标准进行养护，保证农村公路经常处于良好的技术状态。
义务限定核对·依据或标准
-/
def check_3fee6be7c462_26 : Rule :=
  ⟨"农村公路应当", .basis, "按照有关技术规范、标准进行养护，保证农村公路经常处于良好的技术状态"⟩
theorem rule_3fee6be7c462_26 (e : Evidence) :
    (review check_3fee6be7c462_26 e = .matched ↔
      e.scope check_3fee6be7c462_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_3fee6be7c462_26.conduct = .yes ∧ e.qualification check_3fee6be7c462_26.aspect check_3fee6be7c462_26.conduct = .yes) ∧
    (review check_3fee6be7c462_26 e = .wrongQualification ↔
      e.scope check_3fee6be7c462_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_3fee6be7c462_26.conduct = .yes ∧ e.qualification check_3fee6be7c462_26.aspect check_3fee6be7c462_26.conduct = .no) :=
  outcomes check_3fee6be7c462_26 e
example : tests check_3fee6be7c462_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第二十六条（节选）　鼓励依法设立志愿服务基金，志愿服务基金应当用于志愿服务项目开展、志愿者培训、志愿者表彰、志愿者权益保障、志愿者救助等。
义务限定核对·用途限定
-/
def check_17ad3fe628fc_26 : Rule :=
  ⟨"鼓励依法设立志愿服务基金，志愿服务基金应当", .purpose, "用于志愿服务项目开展、志愿者培训、志愿者表彰、志愿者权益保障、志愿者救助等"⟩
theorem rule_17ad3fe628fc_26 (e : Evidence) :
    (review check_17ad3fe628fc_26 e = .matched ↔
      e.scope check_17ad3fe628fc_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_17ad3fe628fc_26.conduct = .yes ∧ e.qualification check_17ad3fe628fc_26.aspect check_17ad3fe628fc_26.conduct = .yes) ∧
    (review check_17ad3fe628fc_26 e = .wrongQualification ↔
      e.scope check_17ad3fe628fc_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_17ad3fe628fc_26.conduct = .yes ∧ e.qualification check_17ad3fe628fc_26.aspect check_17ad3fe628fc_26.conduct = .no) :=
  outcomes check_17ad3fe628fc_26 e
example : tests check_17ad3fe628fc_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

end LocalLaw.Supplement
