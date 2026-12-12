import Std

/- 《徐州市历史文化名城保护条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-04-11，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市历史文化名城保护条例»

/- 原文
第十五条　历史文化街区、名镇、名村、传统村落、历史建筑和文物保护单位应当依法设置相应的保护标志。
除国家或者省已设定统一式样的保护标志外，其他保护标志由市人民政府统一规定式样，由所在地的县（市、区）人民政府设置。
任何单位和个人不得擅自设置、移动、遮挡、涂改或者损毁保护标志。
-/

/- 保护标志式样与设置。国家或者省已设定统一式样时，排除市政府统一规定式样并由所在地县级政府设置的补充安排。 -/
def useLocalSignArrangement (listedProtectedSite nationalDesign provincialDesign : Bool) :
    Bool :=
  listedProtectedSite && !nationalDesign && !provincialDesign

theorem localSignArrangementRequiresNoSuperiorDesign
    (listedProtectedSite nationalDesign provincialDesign : Bool)
    (h : useLocalSignArrangement listedProtectedSite nationalDesign provincialDesign = true) :
    nationalDesign = false ∧ provincialDesign = false := by
  cases nationalDesign <;> cases provincialDesign <;> simp_all [useLocalSignArrangement]

example : useLocalSignArrangement true false false = true := rfl
example : useLocalSignArrangement true false true = false := rfl

/- 原文
第五十六条　负有历史文化名城保护监督管理职责的行政机关违法行使职权或者不作为，致使国家利益或者社会公共利益受到侵害的，检察机关可以督促其依法履行职责。
对自然人、法人或者非法人组织破坏历史文化遗产等损害国家利益或者社会公共利益的行为，检察机关和有关组织可以依法提起公益诉讼，市、县（市、区）人民政府及其相关部门应当予以支持或者配合。
-/

/- 检察督促履职。名城保护监督管理机关违法行使职权或者不作为，致国家利益或者社会公共利益受侵害的，检察机关可以督促其依法履职。 -/
def canUrgePerformance (responsibleAgency unlawfulExercise omission
    resultingHarmToStateInterest resultingHarmToPublicInterest : Bool) : Bool :=
  responsibleAgency && (unlawfulExercise || omission) &&
    (resultingHarmToStateInterest || resultingHarmToPublicInterest)

theorem procuratorialSupervisionRequiresResultingHarm
    (responsibleAgency unlawfulExercise omission : Bool) :
    canUrgePerformance responsibleAgency unlawfulExercise omission false false = false := by
  simp [canUrgePerformance]

example : canUrgePerformance true false true false true = true := rfl
example : canUrgePerformance true true false false false = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市历史文化名城保护条例»
