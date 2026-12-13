import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第十三条（节选）　农村公路养护工程应当依照有关法律、法规，通过公开招投标、政府采购等方式选择具备相应技术能力和资质条件的单位实施。
义务限定核对·依据或标准
-/
def check_755d4a1cd18f_13 : Rule :=
  ⟨"农村公路养护工程应当", .basis, "依照有关法律、法规，通过公开招投标、政府采购等方式选择具备相应技术能力和资质条件的单位实施"⟩
theorem rule_755d4a1cd18f_13 (e : Evidence) :
    (review check_755d4a1cd18f_13 e = .matched ↔
      e.scope check_755d4a1cd18f_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_755d4a1cd18f_13.conduct = .yes ∧ e.qualification check_755d4a1cd18f_13.aspect check_755d4a1cd18f_13.conduct = .yes) ∧
    (review check_755d4a1cd18f_13 e = .wrongQualification ↔
      e.scope check_755d4a1cd18f_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_755d4a1cd18f_13.conduct = .yes ∧ e.qualification check_755d4a1cd18f_13.aspect check_755d4a1cd18f_13.conduct = .no) :=
  outcomes check_755d4a1cd18f_13 e
example : tests check_755d4a1cd18f_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
