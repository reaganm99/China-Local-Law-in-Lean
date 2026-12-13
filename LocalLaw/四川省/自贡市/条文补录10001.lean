import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《自贡市机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220
原文节选
第十九条（节选）　政府投资建设的机动车公共停车场应当坚持公益性原则，实行政府定价或者政府指导价收费。
义务限定核对·原则要求
-/
def check_dea53478dd04_19 : Rule :=
  ⟨"政府投资建设的机动车公共停车场应当", .principle, "坚持公益性原则，实行政府定价或者政府指导价收费"⟩
theorem rule_dea53478dd04_19 (e : Evidence) :
    (review check_dea53478dd04_19 e = .matched ↔
      e.scope check_dea53478dd04_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_dea53478dd04_19.conduct = .yes ∧ e.qualification check_dea53478dd04_19.aspect check_dea53478dd04_19.conduct = .yes) ∧
    (review check_dea53478dd04_19 e = .wrongQualification ↔
      e.scope check_dea53478dd04_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_dea53478dd04_19.conduct = .yes ∧ e.qualification check_dea53478dd04_19.aspect check_dea53478dd04_19.conduct = .no) :=
  outcomes check_dea53478dd04_19 e
example : tests check_dea53478dd04_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
