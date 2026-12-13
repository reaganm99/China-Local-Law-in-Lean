import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第三条（节选）　城市绿化应当坚持科学规划、严格保护，生态优先、因地制宜，政府主导、社会参与的原则。
义务限定核对·原则要求
-/
def check_7b62e7946981_3 : Rule :=
  ⟨"城市绿化应当", .principle, "坚持科学规划、严格保护，生态优先、因地制宜，政府主导、社会参与的原则"⟩
theorem rule_7b62e7946981_3 (e : Evidence) :
    (review check_7b62e7946981_3 e = .matched ↔
      e.scope check_7b62e7946981_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_7b62e7946981_3.conduct = .yes ∧ e.qualification check_7b62e7946981_3.aspect check_7b62e7946981_3.conduct = .yes) ∧
    (review check_7b62e7946981_3 e = .wrongQualification ↔
      e.scope check_7b62e7946981_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_7b62e7946981_3.conduct = .yes ∧ e.qualification check_7b62e7946981_3.aspect check_7b62e7946981_3.conduct = .no) :=
  outcomes check_7b62e7946981_3 e
example : tests check_7b62e7946981_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
