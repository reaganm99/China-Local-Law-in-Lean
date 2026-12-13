import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第二十九条（节选）　渡口的设置、迁移或撤销，必须按照国家和省人民政府的规定，经县级以上人民政府或其指定的部门批准。
义务限定核对·依据或标准
-/
def check_5395ba9b949f_29 : Rule :=
  ⟨"渡口的设置、迁移或撤销，必须", .basis, "按照国家和省人民政府的规定，经县级以上人民政府或其指定的部门批准"⟩
theorem rule_5395ba9b949f_29 (e : Evidence) :
    (review check_5395ba9b949f_29 e = .matched ↔
      e.scope check_5395ba9b949f_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_5395ba9b949f_29.conduct = .yes ∧ e.qualification check_5395ba9b949f_29.aspect check_5395ba9b949f_29.conduct = .yes) ∧
    (review check_5395ba9b949f_29 e = .wrongQualification ↔
      e.scope check_5395ba9b949f_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_5395ba9b949f_29.conduct = .yes ∧ e.qualification check_5395ba9b949f_29.aspect check_5395ba9b949f_29.conduct = .no) :=
  outcomes check_5395ba9b949f_29 e
example : tests check_5395ba9b949f_29 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
