import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第十七条（节选）　因实施城市山体保护措施损害单位或者个人合法权益的应当依法给予相应补偿。
义务限定核对·依据或标准
-/
def check_32e302150251_17 : Rule :=
  ⟨"因实施城市山体保护措施损害单位或者个人合法权益的应当", .basis, "依法给予相应补偿"⟩
theorem rule_32e302150251_17 (e : Evidence) :
    (review check_32e302150251_17 e = .matched ↔
      e.scope check_32e302150251_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_32e302150251_17.conduct = .yes ∧ e.qualification check_32e302150251_17.aspect check_32e302150251_17.conduct = .yes) ∧
    (review check_32e302150251_17 e = .wrongQualification ↔
      e.scope check_32e302150251_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_32e302150251_17.conduct = .yes ∧ e.qualification check_32e302150251_17.aspect check_32e302150251_17.conduct = .no) :=
  outcomes check_32e302150251_17 e
example : tests check_32e302150251_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
