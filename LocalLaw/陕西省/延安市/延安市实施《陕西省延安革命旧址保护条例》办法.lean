import Std

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
延安市人民代表大会常务委员会 · 索引公布日 2020-09-01，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
-/

namespace LocalLaw.«陕西省».«延安市».«延安市实施《陕西省延安革命旧址保护条例》办法»

/- 原文
第二十四条　革命旧址保护范围内的建设活动，应当符合下列规定：
（一）不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在革命旧址保护范围内进行爆破、钻探、挖掘等作业的，应当保证革命旧址的安全和历史风貌的完整性，并依法履行报批手续；
（二）实施与革命旧址保护有关的建设工程，应当制定文物保护工程方案，并依法履行报批手续；
（三）布设消防、安防、通信等必要设施不得对革命旧址本体及历史风貌造成损害，外观色彩应当与革命旧址及周边环境相协调；
（四）法律、法规规定的其他要求。
-/

/- 第二项保护工程。保护范围内实施与革命旧址保护有关的建设工程须制定文物保护工程方案并依法履行报批手续。 -/
def heritageProjectRequirements (hasPlan approvalProcedure : Bool) : Bool :=
  hasPlan && approvalProcedure

theorem planAloneInsufficient :
    heritageProjectRequirements true false = false := rfl

example : heritageProjectRequirements true true = true := rfl
example : heritageProjectRequirements false true = false := rfl

/- 原文
第二十六条　市、县（市、区）人民政府应当做好下列革命旧址空间特征保护工作：
禁止从事采矿、挖石、取土及移山造地等可能破坏革命旧址周边山形水系的活动；
（二）防止山体滑坡对位于黄土梁峁上革命旧址的破坏；
（三）严格控制战争遗址保护区划内的生产活动类型，防止对革命旧址历史风貌和周边自然环境的破坏；
（四）法律、法规和保护规划规定的其他要求。
-/

/- 市县政府及空间特征保护工作。对市、县（市、区）政府的三类列举工作，分别记录禁止可能破坏山形水系的活动、防滑坡和严控战争遗址保护区划内生产活动类型，另记录规范规定的其他适用要求。 -/
def spatialProtectionRequirements (terrainActivityBan landslidePrevention productionControl otherRequirementsMet : Bool) : Prop :=
  terrainActivityBan = true ∧ landslidePrevention = true ∧
  productionControl = true ∧ otherRequirementsMet = true

theorem conservationRequiresProductionControls {terrainActivityBan landslidePrevention productionControl otherRequirementsMet : Bool}
    (h : spatialProtectionRequirements terrainActivityBan landslidePrevention productionControl otherRequirementsMet) :
    productionControl = true :=
  h.2.2.1

example : spatialProtectionRequirements true true true true := ⟨rfl, rfl, rfl, rfl⟩
example : ¬ spatialProtectionRequirements true true false true := by
  intro h
  have impossible := conservationRequiresProductionControls h
  cases impossible

/- 原文
第四十五条　对破坏革命旧址等损害国家利益和社会公共利益的行为，检察机关可依法向人民法院提起公益诉讼。
-/

/- 检察机关公益诉讼。检察机关对破坏革命旧址等损害国家利益和社会公共利益的行为，可依法向人民法院提起公益诉讼。 -/
inductive SuitActor where
  | procuratorate
  | other

def publicInterestSuitAllowed : SuitActor → Bool → Bool
  | .procuratorate, qualifyingHarm => qualifyingHarm
  | .other, _ => false

theorem qualifyingCaseAllowsProcuratorialSuit :
    publicInterestSuitAllowed .procuratorate true = true := rfl

example : publicInterestSuitAllowed .procuratorate false = false := rfl
example : publicInterestSuitAllowed .other true = false := rfl

end LocalLaw.«陕西省».«延安市».«延安市实施《陕西省延安革命旧址保护条例》办法»
