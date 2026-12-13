import Std

/- 《永州市古树名木保护条例》
永州市人民代表大会常务委员会 · 索引公布日 2020-08-21，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
-/

namespace LocalLaw.«湖南省».«永州市».«永州市古树名木保护条例»

/- 原文
第十七条　禁止下列损害古树名木的行为：
1.  采伐；
2.  非养护目的的攀树、折枝、剥皮、挖根、采摘（个人所有的经济林木除外）等；
3.  在树上刻划、钉钉、钻洞、缠绕、挂物、架设电线（缆）或者以古树名木为支撑物、固定物等；
4.  栽植缠绕树体的藤本植物；
5.  在保护范围内进行建筑施工、搭建建（构）筑物、埋设管道、挖坑取土、动用明火、排放烟气、堆放倾倒有毒有害物品等；
（六）在保护范围内非通透性的硬化固化地面；
（七）其他损害古树名木正常生长的行为。
-/

/- 第六项所列地面硬化固化。在保护范围内实施非通透性地面硬化固化属于禁止行为。 -/
def surfaceTreatmentBanned (protectedArea surfaceTreatment nonPermeable : Bool) :
    Bool :=
  protectedArea && surfaceTreatment && nonPermeable

theorem surfaceBanInProtectedArea (nonPermeable : Bool) :
    surfaceTreatmentBanned true true nonPermeable = nonPermeable := by
  rfl

example : surfaceTreatmentBanned true true true = true := by decide
example : surfaceTreatmentBanned true true false = false := by decide
example : surfaceTreatmentBanned false true true = false := by decide

/- 原文
第二十三条　乡镇人民政府、街道办事处依照法律、法规的规定行使行政处罚权。
-/

/- 乡镇人民政府和街道办事处的依法处罚。两类机关依照法律、法规的规定行使行政处罚权，将具体处罚事项是否具备依据作为输入。 -/
inductive PunishmentActor where
  | townshipGovernment
  | streetOffice
  | other
  deriving DecidableEq

def article23Applies (actor : PunishmentActor) (hasLegalBasis : Bool) : Bool :=
  (decide (actor = .townshipGovernment) || decide (actor = .streetOffice)) &&
    hasLegalBasis

theorem streetOfficeNeedsLegalBasis :
    article23Applies .streetOffice false = false := by decide

example : article23Applies .townshipGovernment true = true := by decide
example : article23Applies .other true = false := by decide

end LocalLaw.«湖南省».«永州市».«永州市古树名木保护条例»
