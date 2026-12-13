import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第八条（节选）　常务委员会法制工作委员会根据市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构、市人民政府法制工作机构以及有关方面的立法建议，统一研究、协调论证，提出立法规划草案和立法计划草案，提请常务委员会主任会议审议通过。
所据情况和办理记录
-/
def check_4fa823215d34_8 : Rule :=
  ⟨"常务委员会法制工作委员会", .circumstance, "根据市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构、市人民政府法制工作机构以及有关方面的立法建议", "统一研究、协调论证，提出立法规划草案和立法计划草案，提请常务委员会主任会议审议通过"⟩
theorem rule_4fa823215d34_8 (e : Evidence) :
    review check_4fa823215d34_8 e = .recorded ↔ e.scope check_4fa823215d34_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4fa823215d34_8 e = .yes ∧ e.record check_4fa823215d34_8.action = .yes ∧
      e.follows check_4fa823215d34_8.basis check_4fa823215d34_8.action = .yes :=
  recorded_iff check_4fa823215d34_8 e
example : tests check_4fa823215d34_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第四条（节选）　本市行政区域内汉江干流水质按照国家《地表水环境质量标准》Ⅱ类标准进行保护。
明示办理依据和办理记录
-/
def check_2abe3c5e78cf_4 : Rule :=
  ⟨"本市行政区域内汉江干流水质", .standard, "按照国家《地表水环境质量标准》Ⅱ类标准", "进行保护"⟩
theorem rule_2abe3c5e78cf_4 (e : Evidence) :
    review check_2abe3c5e78cf_4 e = .recorded ↔ e.scope check_2abe3c5e78cf_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2abe3c5e78cf_4 e = .yes ∧ e.record check_2abe3c5e78cf_4.action = .yes ∧
      e.follows check_2abe3c5e78cf_4.basis check_2abe3c5e78cf_4.action = .yes :=
  recorded_iff check_2abe3c5e78cf_4 e
example : tests check_2abe3c5e78cf_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
