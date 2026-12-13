import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第四十六条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_b5313527971d_46 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_b5313527971d_46 (e : Evidence) :
    review check_b5313527971d_46 e = .recorded ↔ e.scope check_b5313527971d_46.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b5313527971d_46 e = .yes ∧ e.record check_b5313527971d_46.action = .yes ∧
      e.follows check_b5313527971d_46.basis check_b5313527971d_46.action = .yes :=
  recorded_iff check_b5313527971d_46 e
example : tests check_b5313527971d_46 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第三条（节选）　县、区科学技术行政部门按照管理权限负责本行政区域内的技术市场管理工作。
授权范围和办理记录
-/
def check_c890c1d4b3fe_3 : Rule :=
  ⟨"县、区科学技术行政部门", .authorization, "按照管理权限", "负责本行政区域内的技术市场管理工作"⟩
theorem rule_c890c1d4b3fe_3 (e : Evidence) :
    review check_c890c1d4b3fe_3 e = .recorded ↔ e.scope check_c890c1d4b3fe_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c890c1d4b3fe_3 e = .yes ∧ e.record check_c890c1d4b3fe_3.action = .yes ∧
      e.follows check_c890c1d4b3fe_3.basis check_c890c1d4b3fe_3.action = .yes :=
  recorded_iff check_c890c1d4b3fe_3 e
example : tests check_c890c1d4b3fe_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第六条（节选）　业主在物业管理活动中的权利和义务按照法律、法规的规定和物业服务合同的约定执行。
明示办理依据和办理记录
-/
def check_59f22f234ef8_6 : Rule :=
  ⟨"业主在物业管理活动中的权利和义务", .standard, "按照法律、法规的规定和物业服务合同的约定", "执行"⟩
theorem rule_59f22f234ef8_6 (e : Evidence) :
    review check_59f22f234ef8_6 e = .recorded ↔ e.scope check_59f22f234ef8_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_59f22f234ef8_6 e = .yes ∧ e.record check_59f22f234ef8_6.action = .yes ∧
      e.follows check_59f22f234ef8_6.basis check_59f22f234ef8_6.action = .yes :=
  recorded_iff check_59f22f234ef8_6 e
example : tests check_59f22f234ef8_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
