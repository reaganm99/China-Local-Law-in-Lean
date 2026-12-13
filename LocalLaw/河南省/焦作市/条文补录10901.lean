import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第四十五条（节选）　焦作高新技术产业开发区（市城乡一体化示范区）管理委员会按照市人民政府的授权，做好本辖区国土空间规划管理工作。
授权范围和办理记录
-/
def check_ad3f4c51018f_45 : Rule :=
  ⟨"焦作高新技术产业开发区（市城乡一体化示范区）管理委员会", .authorization, "按照市人民政府的授权", "做好本辖区国土空间规划管理工作"⟩
theorem rule_ad3f4c51018f_45 (e : Evidence) :
    review check_ad3f4c51018f_45 e = .recorded ↔ e.scope check_ad3f4c51018f_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ad3f4c51018f_45 e = .yes ∧ e.record check_ad3f4c51018f_45.action = .yes ∧
      e.follows check_ad3f4c51018f_45.basis check_ad3f4c51018f_45.action = .yes :=
  recorded_iff check_ad3f4c51018f_45 e
example : tests check_ad3f4c51018f_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第四十五条（节选）　市城乡一体化示范区管理委员会按照市人民政府授权的管理范围，做好辖区内大沙河保护管理工作。
明示办理依据和办理记录
-/
def check_dbc64dfbe1ad_45 : Rule :=
  ⟨"市城乡一体化示范区管理委员会", .standard, "按照市人民政府授权的管理范围", "做好辖区内大沙河保护管理工作"⟩
theorem rule_dbc64dfbe1ad_45 (e : Evidence) :
    review check_dbc64dfbe1ad_45 e = .recorded ↔ e.scope check_dbc64dfbe1ad_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dbc64dfbe1ad_45 e = .yes ∧ e.record check_dbc64dfbe1ad_45.action = .yes ∧
      e.follows check_dbc64dfbe1ad_45.basis check_dbc64dfbe1ad_45.action = .yes :=
  recorded_iff check_dbc64dfbe1ad_45 e
example : tests check_dbc64dfbe1ad_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
