import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第三十四条（节选）　基层社会治理应当坚持党建引领，健全党组织领导的自治、法治、德治相结合的基层社会治理体系，为基层赋权赋能，推动社会治理和服务重心向基层下移，注重各类主体参与社会治理。
义务限定核对·原则要求
-/
def check_70dc30a3bc9b_34 : Rule :=
  ⟨"基层社会治理应当", .principle, "坚持党建引领，健全党组织领导的自治、法治、德治相结合的基层社会治理体系，为基层赋权赋能，推动社会治理和服务重心向基层下移，注重各类主体参与社会治理"⟩
theorem rule_70dc30a3bc9b_34 (e : Evidence) :
    (review check_70dc30a3bc9b_34 e = .matched ↔
      e.scope check_70dc30a3bc9b_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_70dc30a3bc9b_34.conduct = .yes ∧ e.qualification check_70dc30a3bc9b_34.aspect check_70dc30a3bc9b_34.conduct = .yes) ∧
    (review check_70dc30a3bc9b_34 e = .wrongQualification ↔
      e.scope check_70dc30a3bc9b_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_70dc30a3bc9b_34.conduct = .yes ∧ e.qualification check_70dc30a3bc9b_34.aspect check_70dc30a3bc9b_34.conduct = .no) :=
  outcomes check_70dc30a3bc9b_34 e
example : tests check_70dc30a3bc9b_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
