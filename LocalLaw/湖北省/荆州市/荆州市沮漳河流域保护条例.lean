import Std

/- 《荆州市沮漳河流域保护条例》
荆州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市沮漳河流域保护条例»

/- 原文
第二十六条　市、区人民政府农业农村主管部门应当推行农药、化肥等农业投入品减量化使用和农业废弃物资源化利用，开展测土配方施肥，推广有机肥、高效低毒低残留农药的使用，推广生物防治、物理防治等绿色防控技术；开展废旧农用薄膜、农药包装废弃物等的回收和无害化处理，防治农业面源污染。
-/

/- 农业废弃物回收处理。市、区农业农村主管部门开展废旧农膜、农药包装废弃物等的回收和无害化处理。 -/
def farmWasteManagement (collection : Bool) (harmlessTreatment : Bool) : Bool :=
  collection && harmlessTreatment

theorem farmWasteManagement_with_required_conditions : farmWasteManagement true true = true := by decide

example : farmWasteManagement true true = true := by decide
example : farmWasteManagement true false = false := by decide

/- 原文
第三十六条　市、区人民政府及其有关部门应当制定并组织实施生物多样性保护方案，在水生生物产卵场、索饵场、越冬场、洄游通道等重要栖息地采取生态环境保护修复措施。
加强对外来入侵物种的监测、预警和评估，根据外来入侵物种种类、危害对象、危害程度、扩散趋势等因素采取有效措施，防控外来物种入侵。
禁止在沮漳河流域开放水域养殖、投放外来物种或者其他非本地物种种质资源。
-/

/- 生物多样性保护方案。市、区人民政府及有关部门制定并组织实施生物多样性保护方案。 -/
def biodiversityPlanDuties (planAdopted : Bool) (implementationOrganized : Bool) : Bool :=
  planAdopted && implementationOrganized

theorem biodiversityPlanDuties_with_required_conditions : biodiversityPlanDuties true true = true := by decide

example : biodiversityPlanDuties true true = true := by decide
example : biodiversityPlanDuties true false = false := by decide

/- 原文
第四十条　人民检察院或者法律规定的社会组织对污染沮漳河流域水环境、破坏沮漳河水生态，损害社会公共利益的行为，依法提起环境公益诉讼。
-/

/- 环境公益诉讼。检察机关或法律规定的社会组织就污染水环境或破坏水生态并损害公共利益的行为依法提起诉讼。 -/
def riverPublicInterestSuit (eligiblePlaintiff : Bool) (waterEnvironmentalMisconduct : Bool) (publicInterestHarm : Bool) (lawfulFiling : Bool) : Bool :=
  eligiblePlaintiff && waterEnvironmentalMisconduct && publicInterestHarm && lawfulFiling

theorem riverPublicInterestSuit_with_required_conditions : riverPublicInterestSuit true true true true = true := by decide

example : riverPublicInterestSuit true true true true = true := by decide
example : riverPublicInterestSuit false true true true = false := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市沮漳河流域保护条例»
