import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第六十一条（节选）　自治区、市、县、乡、村实行河（湖、库）长制，分级分段组织领导本辖区内江河、湖泊、水库的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态保护等工作，上一级河（湖、库）长按照规定负责组织对相应下一级河（湖、库）长实施考核，构建责任明确、协调有序、监管严格、保护有力的江河湖库管理保护机制。
明示办理依据和办理记录
-/
def check_3d2ad24e5d8b_61 : Rule :=
  ⟨"自治区、市、县、乡、村实行河（湖、库）长制，分级分段组织领导本辖区内江河、湖泊、水库的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态保护等工作，上一级河（湖、库）长", .standard, "按照规定", "负责组织对相应下一级河（湖、库）长实施考核，构建责任明确、协调有序、监管严格、保护有力的江河湖库管理保护机制"⟩
theorem rule_3d2ad24e5d8b_61 (e : Evidence) :
    review check_3d2ad24e5d8b_61 e = .recorded ↔ e.scope check_3d2ad24e5d8b_61.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3d2ad24e5d8b_61 e = .yes ∧ e.record check_3d2ad24e5d8b_61.action = .yes ∧
      e.follows check_3d2ad24e5d8b_61.basis check_3d2ad24e5d8b_61.action = .yes :=
  recorded_iff check_3d2ad24e5d8b_61 e
example : tests check_3d2ad24e5d8b_61 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第六十九条（节选）　地方性法规、自治条例、单行条例的解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规、自治条例、单行条例的解释草案表决稿。
所据情况和办理记录
-/
def check_0c4bde179be1_69 : Rule :=
  ⟨"地方性法规、自治条例、单行条例的解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规、自治条例、单行条例的解释草案表决稿"⟩
theorem rule_0c4bde179be1_69 (e : Evidence) :
    review check_0c4bde179be1_69 e = .recorded ↔ e.scope check_0c4bde179be1_69.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0c4bde179be1_69 e = .yes ∧ e.record check_0c4bde179be1_69.action = .yes ∧
      e.follows check_0c4bde179be1_69.basis check_0c4bde179be1_69.action = .yes :=
  recorded_iff check_0c4bde179be1_69 e
example : tests check_0c4bde179be1_69 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第八十九条（节选）　自治区人民代表大会常务委员会法制工作机构、设区的市人民代表大会常务委员会根据立法工作需要，设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_0c4bde179be1_89 : Rule :=
  ⟨"自治区人民代表大会常务委员会法制工作机构、设区的市人民代表大会常务委员会", .circumstance, "根据立法工作需要", "设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_0c4bde179be1_89 (e : Evidence) :
    review check_0c4bde179be1_89 e = .recorded ↔ e.scope check_0c4bde179be1_89.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0c4bde179be1_89 e = .yes ∧ e.record check_0c4bde179be1_89.action = .yes ∧
      e.follows check_0c4bde179be1_89.basis check_0c4bde179be1_89.action = .yes :=
  recorded_iff check_0c4bde179be1_89 e
example : tests check_0c4bde179be1_89 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
