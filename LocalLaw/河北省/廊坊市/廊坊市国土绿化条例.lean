import Std

/- 《廊坊市国土绿化条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2021-05-31，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市国土绿化条例»

/- 原文
第十四条　苗圃、花圃、种子园、采穗园等生产绿地的建设，应当适应国土绿化建设的需要，选择节水型苗木，逐步实现国土绿化苗木自给。绿化相关主管部门对苗圃、花圃、种子园、采穗园等实行行业指导。
-/

/- 生产绿地建设的前两项要求。考察是否适应国土绿化建设需要与是否选用节水型苗木。 -/
def productionGreenSpaceRequirements (fitsGreeningNeeds usesWaterSavingStock : Bool) : Bool :=
  fitsGreeningNeeds && usesWaterSavingStock

theorem productionGreenSpaceRequirements_iff (fitsGreeningNeeds usesWaterSavingStock : Bool) :
    productionGreenSpaceRequirements fitsGreeningNeeds usesWaterSavingStock = true ↔
      fitsGreeningNeeds = true ∧ usesWaterSavingStock = true := by
  cases fitsGreeningNeeds <;> cases usesWaterSavingStock <;> decide

example : productionGreenSpaceRequirements true true = true := by decide
example : productionGreenSpaceRequirements true false = false := by decide

/- 原文
第二十二条　鼓励和支持金融机构通过林权抵押贷款等方式支持造林绿化事业发展。
市、县（市、区）人民政府依法对森林保险提供保险费补贴，支持发展森林保险。
-/

/- 第二款森林保险保费补贴的对象和机关。考察市级或县级人民政府是否依法对森林保险提供保费补贴，县级包括县、市、区。 -/
def forestPremiumSubsidyScope (municipalGov countyLevelGov forestInsurance lawfulSubsidy : Bool) : Bool :=
  forestInsurance && lawfulSubsidy && (municipalGov || countyLevelGov)

theorem forestPremiumSubsidyScope_iff
    (municipalGov countyLevelGov forestInsurance lawfulSubsidy : Bool) :
    forestPremiumSubsidyScope municipalGov countyLevelGov forestInsurance lawfulSubsidy = true ↔
      forestInsurance = true ∧ lawfulSubsidy = true ∧
        (municipalGov = true ∨ countyLevelGov = true) := by
  cases municipalGov <;> cases countyLevelGov <;> cases forestInsurance <;>
    cases lawfulSubsidy <;> decide

example : forestPremiumSubsidyScope false true true true = true := by decide
example : forestPremiumSubsidyScope true false true false = false := by decide

end LocalLaw.«河北省».«廊坊市».«廊坊市国土绿化条例»
