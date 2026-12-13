import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第三条（节选）　城镇绿化应当坚持以人为本、生态优先、科学规划与政府主导、全民参与、共建共享的原则。
义务限定核对·原则要求
-/
def check_841d63c6c2e1_3 : Rule :=
  ⟨"城镇绿化应当", .principle, "坚持以人为本、生态优先、科学规划与政府主导、全民参与、共建共享的原则"⟩
theorem rule_841d63c6c2e1_3 (e : Evidence) :
    (review check_841d63c6c2e1_3 e = .matched ↔
      e.scope check_841d63c6c2e1_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_841d63c6c2e1_3.conduct = .yes ∧ e.qualification check_841d63c6c2e1_3.aspect check_841d63c6c2e1_3.conduct = .yes) ∧
    (review check_841d63c6c2e1_3 e = .wrongQualification ↔
      e.scope check_841d63c6c2e1_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_841d63c6c2e1_3.conduct = .yes ∧ e.qualification check_841d63c6c2e1_3.aspect check_841d63c6c2e1_3.conduct = .no) :=
  outcomes check_841d63c6c2e1_3 e
example : tests check_841d63c6c2e1_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
