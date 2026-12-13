import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第三十二条（节选）　济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会按照规定职责，做好辖区内古树名木保护管理工作。
授权范围和办理记录
-/
def check_e692d64eda79_32 : Rule :=
  ⟨"济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会", .authorization, "按照规定职责", "做好辖区内古树名木保护管理工作"⟩
theorem rule_e692d64eda79_32 (e : Evidence) :
    review check_e692d64eda79_32 e = .recorded ↔ e.scope check_e692d64eda79_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e692d64eda79_32 e = .yes ∧ e.record check_e692d64eda79_32.action = .yes ∧
      e.follows check_e692d64eda79_32.basis check_e692d64eda79_32.action = .yes :=
  recorded_iff check_e692d64eda79_32 e
example : tests check_e692d64eda79_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第八条（节选）　对在城镇容貌和环境卫生管理工作中成绩显著的单位和个人，由市、县（市、区）按照有关规定给予表彰和奖励。
明示办理依据和办理记录
-/
def check_4142b0dcd456_8 : Rule :=
  ⟨"对在城镇容貌和环境卫生管理工作中成绩显著的单位和个人，由市、县（市、区）", .standard, "按照有关规定", "给予表彰和奖励"⟩
theorem rule_4142b0dcd456_8 (e : Evidence) :
    review check_4142b0dcd456_8 e = .recorded ↔ e.scope check_4142b0dcd456_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4142b0dcd456_8 e = .yes ∧ e.record check_4142b0dcd456_8.action = .yes ∧
      e.follows check_4142b0dcd456_8.basis check_4142b0dcd456_8.action = .yes :=
  recorded_iff check_4142b0dcd456_8 e
example : tests check_4142b0dcd456_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第七十三条（节选）　济宁国家高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会按照规定职责，做好本辖区智慧城市建设和管理工作。
授权范围和办理记录
-/
def check_9749cb09df81_73 : Rule :=
  ⟨"济宁国家高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会", .authorization, "按照规定职责", "做好本辖区智慧城市建设和管理工作"⟩
theorem rule_9749cb09df81_73 (e : Evidence) :
    review check_9749cb09df81_73 e = .recorded ↔ e.scope check_9749cb09df81_73.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9749cb09df81_73 e = .yes ∧ e.record check_9749cb09df81_73.action = .yes ∧
      e.follows check_9749cb09df81_73.basis check_9749cb09df81_73.action = .yes :=
  recorded_iff check_9749cb09df81_73 e
example : tests check_9749cb09df81_73 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
