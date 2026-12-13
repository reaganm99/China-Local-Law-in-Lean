import Std

/- 《福州市食用农产品质量安全管理办法》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286085741fa2
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
-/

namespace LocalLaw.«福建省».«福州市».«福州市食用农产品质量安全管理办法»

/- 原文
第十一条　 
食用动物饲养场应当对粪便、废水和其他废弃物进行综合利用或者无害化处理，达到国家或者地方规定标准后，方可排放。
-/

/- 全文。食用动物场废弃物须综合利用或无害化处理，达到国家或地方规定标准后方可排放。 -/
def farmDischargeAllowed11 (foodAnimalFarm coveredWaste reused harmlessTreatment nationalStandard localStandard : Bool) : Bool := foodAnimalFarm && coveredWaste && (reused || harmlessTreatment) && (nationalStandard || localStandard)
theorem farmDischargeAllowed11Positive : farmDischargeAllowed11 true true false true true false = true := rfl
example : farmDischargeAllowed11 true true false true true false = true := rfl
example : farmDischargeAllowed11 true true false true false false = false := rfl

/- 原文
第十二条　  食用农产品生产过程不得使用违禁的抗生素类药物及有害激素等。
食用动物饲养过程禁止使用盐酸克伦特罗(瘦肉精)等危害人体健康的化合物、饲料和饲料添加剂。
-/

/- 全文。食用农产品生产禁止使用违禁抗生素及有害激素，食用动物饲养禁止使用危害人体健康的所列化合物和饲料。 -/
def foodProductionBan12 (edibleAgriculturalProduction livestockFeeding prohibitedAntibiotic harmfulHormone harmfulFeedOrCompound : Bool) : Bool := (edibleAgriculturalProduction && (prohibitedAntibiotic || harmfulHormone)) || (livestockFeeding && harmfulFeedOrCompound)
theorem foodProductionBan12Positive : foodProductionBan12 true false false true false = true := rfl
example : foodProductionBan12 true false false true false = true := rfl
example : foodProductionBan12 true false false false true = false := rfl

/- 原文
第二十六条　 
食用农产品质量安全行政管理部门在执法检查中发现生产、加工、经营的食用农产品不符合质量安全标准的，应当依据职责分工，责令生产、加工或者经营者限期进行无害化处理，无法处理或者逾期未作无害化处理的，予以没收销毁，所需费用由责任者承担。
-/

/- 行政处置。执法发现不合格产品先责令限期处理，无法处理或逾期未处理则没收销毁，由责任者承担费用。 -/
def confiscateNoncompliantFood26 (competentAuthority inspection unsafeProduct cannotTreat deadlineMissed : Bool) : Bool := competentAuthority && inspection && unsafeProduct && (cannotTreat || deadlineMissed)
theorem confiscateNoncompliantFood26Positive : confiscateNoncompliantFood26 true true true false true = true := rfl
example : confiscateNoncompliantFood26 true true true false true = true := rfl
example : confiscateNoncompliantFood26 true true true false false = false := rfl
def timelyOrder26 (competentAuthority inspection unsafeProduct : Bool) : Bool :=
  competentAuthority && inspection && unsafeProduct
example : timelyOrder26 true true true = true := rfl
example : timelyOrder26 false true true = false := rfl

end LocalLaw.«福建省».«福州市».«福州市食用农产品质量安全管理办法»
