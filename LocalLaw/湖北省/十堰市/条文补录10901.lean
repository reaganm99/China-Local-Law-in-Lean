import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第八条（节选）　常务委员会工作机构根据市人民代表大会专门委员会（以下简称专门委员会）、市人民政府法制工作机构以及有关方面的立法建议，统一研究、协调论证，提出立法规划草案和立法计划草案，提请常务委员会主任会议审议通过。
所据情况和办理记录
-/
def check_e85621a53e60_8 : Rule :=
  ⟨"常务委员会工作机构", .circumstance, "根据市人民代表大会专门委员会（以下简称专门委员会）、市人民政府法制工作机构以及有关方面的立法建议", "统一研究、协调论证，提出立法规划草案和立法计划草案，提请常务委员会主任会议审议通过"⟩
theorem rule_e85621a53e60_8 (e : Evidence) :
    review check_e85621a53e60_8 e = .recorded ↔ e.scope check_e85621a53e60_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e85621a53e60_8 e = .yes ∧ e.record check_e85621a53e60_8.action = .yes ∧
      e.follows check_e85621a53e60_8.basis check_e85621a53e60_8.action = .yes :=
  recorded_iff check_e85621a53e60_8 e
example : tests check_e85621a53e60_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第五十四条（节选）　十堰经济技术开发区、武当山旅游经济特区、十堰高新技术产业园区管理委员会按照市人民政府赋予的管理权限对辖区内的文明行为促进工作实施监督管理。
授权范围和办理记录
-/
def check_5a029a726531_54 : Rule :=
  ⟨"十堰经济技术开发区、武当山旅游经济特区、十堰高新技术产业园区管理委员会", .authorization, "按照市人民政府赋予的管理权限", "对辖区内的文明行为促进工作实施监督管理"⟩
theorem rule_5a029a726531_54 (e : Evidence) :
    review check_5a029a726531_54 e = .recorded ↔ e.scope check_5a029a726531_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5a029a726531_54 e = .yes ∧ e.record check_5a029a726531_54.action = .yes ∧
      e.follows check_5a029a726531_54.basis check_5a029a726531_54.action = .yes :=
  recorded_iff check_5a029a726531_54 e
example : tests check_5a029a726531_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
