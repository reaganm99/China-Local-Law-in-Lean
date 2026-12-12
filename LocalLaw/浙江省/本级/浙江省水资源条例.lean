import Std

/- 《浙江省水资源条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
-/

namespace LocalLaw.«浙江省».«本级».«浙江省水资源条例»

/- 原文
第八条　编制水资源总体规划应当根据规划层级，突出规划重点，遵循下列原则：
（一）符合国民经济和社会发展规划、国土空间规划，符合流域综合规划、区域综合规划和上一级水资源总体规划；
（二）注重区域内水库建设和改造提升，加强河道疏浚贯通，推进水库联网互通和供水联网联供，注重将再生水、集蓄雨水、淡化海水等非常规水纳入水资源配置，提升水资源安全保障能力；
（三）保障城乡居民生活用水，兼顾农业、工业、生态环境用水，明确节约用水的目标、任务和要求，落实水资源消耗总量和强度控制制度。
省水资源总体规划期限一般为十五年，设区的市和县（市、区）水资源总体规划期限一般为五年。
-/

/- 第二款的一般规划期限。省规划一般为十五年，设区的市和县（市、区）规划一般为五年 -/
inductive WaterPlanLevel where
  | province
  | cityWithDistricts
  | countyLevel

def ordinaryWaterPlanYears : WaterPlanLevel → Nat
  | .province => 15
  | .cityWithDistricts => 5
  | .countyLevel => 5

theorem countyAndCityTermsMatchAndProvinceTriples :
    ordinaryWaterPlanYears .countyLevel = ordinaryWaterPlanYears .cityWithDistricts ∧
    ordinaryWaterPlanYears .province = 3 * ordinaryWaterPlanYears .countyLevel := by
  exact ⟨rfl, rfl⟩

example : ordinaryWaterPlanYears .countyLevel = 5 := by decide
example : ordinaryWaterPlanYears .province ≠ 5 := by decide

/- 原文
第三十三条　水污染防治、饮用水水源保护、地下水资源保护、水域保护、水利工程安全管理、水土保持、防汛防台抗旱、水文管理等与水资源开发、利用、节约、保护相关的其他事项，按照有关法律、法规的规定执行。
-/

/- 按照有关法律法规执行的剩余事项。与水资源开发、利用、节约或保护相关且属于条文所称其他事项的，按有关法律法规执行 -/
def referToOtherWaterLaw
    (otherMatter development use conservation protection : Bool) : Bool :=
  otherMatter && (development || use || conservation || protection)

theorem referralRequiresAtLeastOneWaterConnection (otherMatter : Bool) :
    referToOtherWaterLaw otherMatter false false false false = false := by
  cases otherMatter <;> rfl

example : referToOtherWaterLaw true false false true false = true := by decide
example : referToOtherWaterLaw false false true false false = false := by decide
example : referToOtherWaterLaw true false false false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省水资源条例»
