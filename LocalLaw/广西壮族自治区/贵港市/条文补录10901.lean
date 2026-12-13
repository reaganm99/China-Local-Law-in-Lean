import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第十九条（节选）　县级人民政府按照保护规划的要求，通过建立遗址公园、遗址陈列馆、遗址博物馆、数字博物馆、主题教育基地等方式，合理利用本行政区域内金田起义遗址，开展形式多样的爱国主义教育、观光旅游等活动。
明示办理依据和办理记录
-/
def check_39860db91a69_19 : Rule :=
  ⟨"县级人民政府", .standard, "按照保护规划的要求", "通过建立遗址公园、遗址陈列馆、遗址博物馆、数字博物馆、主题教育基地等方式，合理利用本行政区域内金田起义遗址，开展形式多样的爱国主义教育、观光旅游等活动"⟩
theorem rule_39860db91a69_19 (e : Evidence) :
    review check_39860db91a69_19 e = .recorded ↔ e.scope check_39860db91a69_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_39860db91a69_19 e = .yes ∧ e.record check_39860db91a69_19.action = .yes ∧
      e.follows check_39860db91a69_19.basis check_39860db91a69_19.action = .yes :=
  recorded_iff check_39860db91a69_19 e
example : tests check_39860db91a69_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第二条（节选）　县人民政府根据确定的生态园保护范围，设置界桩或者其他边界标识。
明示办理依据和办理记录
-/
def check_75bb43cd6416_2 : Rule :=
  ⟨"县人民政府", .standard, "根据确定的生态园保护范围", "设置界桩或者其他边界标识"⟩
theorem rule_75bb43cd6416_2 (e : Evidence) :
    review check_75bb43cd6416_2 e = .recorded ↔ e.scope check_75bb43cd6416_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_75bb43cd6416_2 e = .yes ∧ e.record check_75bb43cd6416_2.action = .yes ∧
      e.follows check_75bb43cd6416_2.basis check_75bb43cd6416_2.action = .yes :=
  recorded_iff check_75bb43cd6416_2 e
example : tests check_75bb43cd6416_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第六十一条（节选）　地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_220289818c48_61 : Rule :=
  ⟨"地方性法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_220289818c48_61 (e : Evidence) :
    review check_220289818c48_61 e = .recorded ↔ e.scope check_220289818c48_61.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_220289818c48_61 e = .yes ∧ e.record check_220289818c48_61.action = .yes ∧
      e.follows check_220289818c48_61.basis check_220289818c48_61.action = .yes :=
  recorded_iff check_220289818c48_61 e
example : tests check_220289818c48_61 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第七十七条（节选）　市人民代表大会常务委员会根据立法工作需要，设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_220289818c48_77 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据立法工作需要", "设立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_220289818c48_77 (e : Evidence) :
    review check_220289818c48_77 e = .recorded ↔ e.scope check_220289818c48_77.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_220289818c48_77 e = .yes ∧ e.record check_220289818c48_77.action = .yes ∧
      e.follows check_220289818c48_77.basis check_220289818c48_77.action = .yes :=
  recorded_iff check_220289818c48_77 e
example : tests check_220289818c48_77 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
