import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第五条（节选）　城市绿化应当坚持以人为本、科学规划、因地制宜、建管并重、城郊融合的原则，合理配置植物，确保城市绿量，实现城市绿化生态、景观、游憩、防灾等功能协调发展。
义务限定核对·原则要求
-/
def check_b2c5ca888163_5 : Rule :=
  ⟨"城市绿化应当", .principle, "坚持以人为本、科学规划、因地制宜、建管并重、城郊融合的原则，合理配置植物，确保城市绿量，实现城市绿化生态、景观、游憩、防灾等功能协调发展"⟩
theorem rule_b2c5ca888163_5 (e : Evidence) :
    (review check_b2c5ca888163_5 e = .matched ↔
      e.scope check_b2c5ca888163_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_b2c5ca888163_5.conduct = .yes ∧ e.qualification check_b2c5ca888163_5.aspect check_b2c5ca888163_5.conduct = .yes) ∧
    (review check_b2c5ca888163_5 e = .wrongQualification ↔
      e.scope check_b2c5ca888163_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_b2c5ca888163_5.conduct = .yes ∧ e.qualification check_b2c5ca888163_5.aspect check_b2c5ca888163_5.conduct = .no) :=
  outcomes check_b2c5ca888163_5 e
example : tests check_b2c5ca888163_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第二十一条（节选）　泰山景区管委会应当采取措施，加强泰山水资源保护和管理，防治水质污染。
义务限定核对·行为方式
-/
def check_5d28ef99fd9b_21 : Rule :=
  ⟨"泰山景区管委会应当", .means, "采取措施，加强泰山水资源保护和管理，防治水质污染"⟩
theorem rule_5d28ef99fd9b_21 (e : Evidence) :
    (review check_5d28ef99fd9b_21 e = .matched ↔
      e.scope check_5d28ef99fd9b_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_5d28ef99fd9b_21.conduct = .yes ∧ e.qualification check_5d28ef99fd9b_21.aspect check_5d28ef99fd9b_21.conduct = .yes) ∧
    (review check_5d28ef99fd9b_21 e = .wrongQualification ↔
      e.scope check_5d28ef99fd9b_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_5d28ef99fd9b_21.conduct = .yes ∧ e.qualification check_5d28ef99fd9b_21.aspect check_5d28ef99fd9b_21.conduct = .no) :=
  outcomes check_5d28ef99fd9b_21 e
example : tests check_5d28ef99fd9b_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
