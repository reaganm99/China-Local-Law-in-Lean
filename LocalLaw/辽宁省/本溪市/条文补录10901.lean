import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第三十二条（节选）　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改。
所据情况和办理记录
-/
def check_d80fd827f5dc_32 : Rule :=
  ⟨"法规草案修改稿经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行修改"⟩
theorem rule_d80fd827f5dc_32 (e : Evidence) :
    review check_d80fd827f5dc_32 e = .recorded ↔ e.scope check_d80fd827f5dc_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d80fd827f5dc_32 e = .yes ∧ e.record check_d80fd827f5dc_32.action = .yes ∧
      e.follows check_d80fd827f5dc_32.basis check_d80fd827f5dc_32.action = .yes :=
  recorded_iff check_d80fd827f5dc_32 e
example : tests check_d80fd827f5dc_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第四条（节选）　城市规划工作在市、自治县（区）、镇人民政府领导下，按照城市规划的规定，实行统一管理。
明示办理依据和办理记录
-/
def check_2665932de1b0_4 : Rule :=
  ⟨"城市规划工作在市、自治县（区）、镇人民政府领导下，", .standard, "按照城市规划的规定", "实行统一管理"⟩
theorem rule_2665932de1b0_4 (e : Evidence) :
    review check_2665932de1b0_4 e = .recorded ↔ e.scope check_2665932de1b0_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2665932de1b0_4 e = .yes ∧ e.record check_2665932de1b0_4.action = .yes ∧
      e.follows check_2665932de1b0_4.basis check_2665932de1b0_4.action = .yes :=
  recorded_iff check_2665932de1b0_4 e
example : tests check_2665932de1b0_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第六条（节选）　保护区范围做出调整的，本条例按照调整后的保护区范围实施。
明示办理依据和办理记录
-/
def check_ddc9b75de941_6 : Rule :=
  ⟨"保护区范围做出调整的，本条例", .standard, "按照调整后的保护区范围", "实施"⟩
theorem rule_ddc9b75de941_6 (e : Evidence) :
    review check_ddc9b75de941_6 e = .recorded ↔ e.scope check_ddc9b75de941_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ddc9b75de941_6 e = .yes ∧ e.record check_ddc9b75de941_6.action = .yes ∧
      e.follows check_ddc9b75de941_6.basis check_ddc9b75de941_6.action = .yes :=
  recorded_iff check_ddc9b75de941_6 e
example : tests check_ddc9b75de941_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
