import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第六条（节选）　城镇绿化应当坚持因地制宜的原则，鼓励、支持充分利用城镇自然山体、水体植被丰富的优势，通过科学规划、合理改造，多种形式建设城镇山体生态公园、湿地公园和其他绿地。
义务限定核对·原则要求
-/
def check_2a96f01a021d_6 : Rule :=
  ⟨"城镇绿化应当", .principle, "坚持因地制宜的原则，鼓励、支持充分利用城镇自然山体、水体植被丰富的优势，通过科学规划、合理改造，多种形式建设城镇山体生态公园、湿地公园和其他绿地"⟩
theorem rule_2a96f01a021d_6 (e : Evidence) :
    (review check_2a96f01a021d_6 e = .matched ↔
      e.scope check_2a96f01a021d_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_2a96f01a021d_6.conduct = .yes ∧ e.qualification check_2a96f01a021d_6.aspect check_2a96f01a021d_6.conduct = .yes) ∧
    (review check_2a96f01a021d_6 e = .wrongQualification ↔
      e.scope check_2a96f01a021d_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_2a96f01a021d_6.conduct = .yes ∧ e.qualification check_2a96f01a021d_6.aspect check_2a96f01a021d_6.conduct = .no) :=
  outcomes check_2a96f01a021d_6 e
example : tests check_2a96f01a021d_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
