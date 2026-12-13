import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第二十五条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行统一审议，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_1f3ec6511c3a_25 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行统一审议，提出法规解释草案表决稿"⟩
theorem rule_1f3ec6511c3a_25 (e : Evidence) :
    review check_1f3ec6511c3a_25 e = .recorded ↔ e.scope check_1f3ec6511c3a_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1f3ec6511c3a_25 e = .yes ∧ e.record check_1f3ec6511c3a_25.action = .yes ∧
      e.follows check_1f3ec6511c3a_25.basis check_1f3ec6511c3a_25.action = .yes :=
  recorded_iff check_1f3ec6511c3a_25 e
example : tests check_1f3ec6511c3a_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第二十九条（节选）　建筑砂石、工程泥浆、预拌商品混凝土等建筑材料以及工程渣土的运输或者处置，按照本条例第二十八条有关建筑垃圾的运输或者处置规定执行。
明示办理依据和办理记录
-/
def check_9ddf1a8e5ec8_29 : Rule :=
  ⟨"建筑砂石、工程泥浆、预拌商品混凝土等建筑材料以及工程渣土的运输或者处置，", .standard, "按照本条例第二十八条有关建筑垃圾的运输或者处置规定", "执行"⟩
theorem rule_9ddf1a8e5ec8_29 (e : Evidence) :
    review check_9ddf1a8e5ec8_29 e = .recorded ↔ e.scope check_9ddf1a8e5ec8_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9ddf1a8e5ec8_29 e = .yes ∧ e.record check_9ddf1a8e5ec8_29.action = .yes ∧
      e.follows check_9ddf1a8e5ec8_29.basis check_9ddf1a8e5ec8_29.action = .yes :=
  recorded_iff check_9ddf1a8e5ec8_29 e
example : tests check_9ddf1a8e5ec8_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第二十二条（节选）　政府购买服务模式的海绵城市建设项目，养护、维修按照合同约定执行。
明示办理依据和办理记录
-/
def check_6f9b970f7a58_22 : Rule :=
  ⟨"政府购买服务模式的海绵城市建设项目，养护、维修", .standard, "按照合同约定", "执行"⟩
theorem rule_6f9b970f7a58_22 (e : Evidence) :
    review check_6f9b970f7a58_22 e = .recorded ↔ e.scope check_6f9b970f7a58_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6f9b970f7a58_22 e = .yes ∧ e.record check_6f9b970f7a58_22.action = .yes ∧
      e.follows check_6f9b970f7a58_22.basis check_6f9b970f7a58_22.action = .yes :=
  recorded_iff check_6f9b970f7a58_22 e
example : tests check_6f9b970f7a58_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
