import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第二十条（节选）　提请常务委员会会议审议的议案，提议案人应当在会议召开十日前提交常务委员会。
义务限定核对·时间地点或场合
-/
def check_bc010170df86_20 : Rule :=
  ⟨"提请常务委员会会议审议的议案，提议案人应当", .occasion, "在会议召开十日前提交常务委员会"⟩
theorem rule_bc010170df86_20 (e : Evidence) :
    (review check_bc010170df86_20 e = .matched ↔
      e.scope check_bc010170df86_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc010170df86_20.conduct = .yes ∧ e.qualification check_bc010170df86_20.aspect check_bc010170df86_20.conduct = .yes) ∧
    (review check_bc010170df86_20 e = .wrongQualification ↔
      e.scope check_bc010170df86_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc010170df86_20.conduct = .yes ∧ e.qualification check_bc010170df86_20.aspect check_bc010170df86_20.conduct = .no) :=
  outcomes check_bc010170df86_20 e
example : tests check_bc010170df86_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第三十八条（节选）　常务委员会会议审议议案或者报告时，提议案人或者提出报告的机关以及有关部门负责人应当按照通知要求到会，听取意见，回答询问。
义务限定核对·依据或标准
-/
def check_bc010170df86_38 : Rule :=
  ⟨"常务委员会会议审议议案或者报告时，提议案人或者提出报告的机关以及有关部门负责人应当", .basis, "按照通知要求到会，听取意见，回答询问"⟩
theorem rule_bc010170df86_38 (e : Evidence) :
    (review check_bc010170df86_38 e = .matched ↔
      e.scope check_bc010170df86_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc010170df86_38.conduct = .yes ∧ e.qualification check_bc010170df86_38.aspect check_bc010170df86_38.conduct = .yes) ∧
    (review check_bc010170df86_38 e = .wrongQualification ↔
      e.scope check_bc010170df86_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc010170df86_38.conduct = .yes ∧ e.qualification check_bc010170df86_38.aspect check_bc010170df86_38.conduct = .no) :=
  outcomes check_bc010170df86_38 e
example : tests check_bc010170df86_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第九条（节选）　年度立法计划应当根据立法需求的缓急、立法条件的成熟程度编制。
义务限定核对·依据或标准
-/
def check_93fd6904b1ab_9 : Rule :=
  ⟨"年度立法计划应当", .basis, "根据立法需求的缓急、立法条件的成熟程度编制"⟩
theorem rule_93fd6904b1ab_9 (e : Evidence) :
    (review check_93fd6904b1ab_9 e = .matched ↔
      e.scope check_93fd6904b1ab_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_93fd6904b1ab_9.conduct = .yes ∧ e.qualification check_93fd6904b1ab_9.aspect check_93fd6904b1ab_9.conduct = .yes) ∧
    (review check_93fd6904b1ab_9 e = .wrongQualification ↔
      e.scope check_93fd6904b1ab_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_93fd6904b1ab_9.conduct = .yes ∧ e.qualification check_93fd6904b1ab_9.aspect check_93fd6904b1ab_9.conduct = .no) :=
  outcomes check_93fd6904b1ab_9 e
example : tests check_93fd6904b1ab_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
