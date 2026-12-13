import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第二十一条（节选）　有关部门、单位和个人应当协助配合，如实提供情况。
义务限定核对·共同参与
-/
def check_639556777e20_21 : Rule :=
  ⟨"有关部门、单位和个人应当", .joint, "协助配合，如实提供情况"⟩
theorem rule_639556777e20_21 (e : Evidence) :
    (review check_639556777e20_21 e = .matched ↔
      e.scope check_639556777e20_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_639556777e20_21.conduct = .yes ∧ e.qualification check_639556777e20_21.aspect check_639556777e20_21.conduct = .yes) ∧
    (review check_639556777e20_21 e = .wrongQualification ↔
      e.scope check_639556777e20_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_639556777e20_21.conduct = .yes ∧ e.qualification check_639556777e20_21.aspect check_639556777e20_21.conduct = .no) :=
  outcomes check_639556777e20_21 e
example : tests check_639556777e20_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

end LocalLaw.Supplement
