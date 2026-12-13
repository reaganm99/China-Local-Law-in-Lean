import Std

/- 《大同市湿地保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
-/

namespace LocalLaw.«山西省».«大同市».«大同市湿地保护条例»

/- 原文
第十条　市、县（区）人民政府应当按照湿地监测、评估或者预警信息等采取措施，预防和控制人为活动对湿地及其生物多样性的不利影响，加强湿地污染防治，减缓人为因素和自然因素导致的湿地退化，维护湿地生态功能稳定。
-/

/- 湿地退化预防与控制。市、县（区）人民政府根据监测、评估或者预警信息采取保护措施。 -/
def wetlandMeasureBasis (monitoring assessment warning : Bool) : Bool :=
  monitoring || assessment || warning

theorem warningSupportsWetlandMeasures :
    wetlandMeasureBasis false false true = true := by decide

example : wetlandMeasureBasis false true false = true := by decide
example : wetlandMeasureBasis false false false = false := by decide

/- 原文
第十四条　在湿地保护范围内从事畜禽、水产养殖、生态旅游、科研教育等活动，应当符合湿地保护规划，保持湿地资源的原貌、地貌。
畜禽、水产养殖应当合理控制养殖的时限、种类、方式、规模，科学投饵和设置网箱、围网养殖，按照有关规定收集、存贮、利用或者处置养殖过程中产生的畜禽养殖排泄物，推广使用标准化水产养殖技术，预防、控制和减少水产养殖造成的水环境污染。
-/

/- 湿地保护范围内的活动。对条文列举的活动核验规划符合性以及湿地资源原貌、地貌的保持情况。 -/
def wetlandActivityConditions (plan originalAppearance landform : Bool) : Bool :=
  plan && originalAppearance && landform

theorem landformRequiredForWetlandActivities :
    wetlandActivityConditions true true false = false := by decide

example : wetlandActivityConditions true true true = true := by decide
example : wetlandActivityConditions false true true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市湿地保护条例»
