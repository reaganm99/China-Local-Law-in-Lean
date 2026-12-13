import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第三条（节选）　城乡社区治理应当坚持党的领导、固本强基，以人为本、服务群众，改革创新、依法治理，城乡统筹、协调发展，因地制宜、突出特色的原则。
义务限定核对·原则要求
-/
def check_22bdd2e2cd33_3 : Rule :=
  ⟨"城乡社区治理应当", .principle, "坚持党的领导、固本强基，以人为本、服务群众，改革创新、依法治理，城乡统筹、协调发展，因地制宜、突出特色的原则"⟩
theorem rule_22bdd2e2cd33_3 (e : Evidence) :
    (review check_22bdd2e2cd33_3 e = .matched ↔
      e.scope check_22bdd2e2cd33_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_22bdd2e2cd33_3.conduct = .yes ∧ e.qualification check_22bdd2e2cd33_3.aspect check_22bdd2e2cd33_3.conduct = .yes) ∧
    (review check_22bdd2e2cd33_3 e = .wrongQualification ↔
      e.scope check_22bdd2e2cd33_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_22bdd2e2cd33_3.conduct = .yes ∧ e.qualification check_22bdd2e2cd33_3.aspect check_22bdd2e2cd33_3.conduct = .no) :=
  outcomes check_22bdd2e2cd33_3 e
example : tests check_22bdd2e2cd33_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第二十七条（节选）　红色文化资源的传承弘扬应当坚持以社会主义核心价值观为引领，注重对原有历史信息的延续和红色文化的传承，坚持有址可寻、有物可看、有史可讲、有事可说，增强红色文化资源的准确性、完整性、权威性、宣传性、互动性、体验性，反对历史虚无主义和文化虚无主义。
义务限定核对·原则要求
-/
def check_5b6f965d9a34_27 : Rule :=
  ⟨"红色文化资源的传承弘扬应当", .principle, "坚持以社会主义核心价值观为引领，注重对原有历史信息的延续和红色文化的传承，坚持有址可寻、有物可看、有史可讲、有事可说，增强红色文化资源的准确性、完整性、权威性、宣传性、互动性、体验性，反对历史虚无主义和文化虚无主义"⟩
theorem rule_5b6f965d9a34_27 (e : Evidence) :
    (review check_5b6f965d9a34_27 e = .matched ↔
      e.scope check_5b6f965d9a34_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_5b6f965d9a34_27.conduct = .yes ∧ e.qualification check_5b6f965d9a34_27.aspect check_5b6f965d9a34_27.conduct = .yes) ∧
    (review check_5b6f965d9a34_27 e = .wrongQualification ↔
      e.scope check_5b6f965d9a34_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_5b6f965d9a34_27.conduct = .yes ∧ e.qualification check_5b6f965d9a34_27.aspect check_5b6f965d9a34_27.conduct = .no) :=
  outcomes check_5b6f965d9a34_27 e
example : tests check_5b6f965d9a34_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
