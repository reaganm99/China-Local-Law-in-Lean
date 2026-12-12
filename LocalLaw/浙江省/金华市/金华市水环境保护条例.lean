import Std

/- 《金华市水环境保护条例》
金华市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
-/

namespace LocalLaw.«浙江省».«金华市».«金华市水环境保护条例»

/- 原文
第十四条　市、县（市、区）人民政府应当根据功能区水质保护要求，依法划定畜禽养殖禁养区、限养区、宜养区，科学规划和布局畜禽养殖。规模化畜禽养殖场以及畜禽养殖户不得在禁养区从事畜禽养殖活动。
农业农村主管部门应当指导畜禽养殖场（户）采取循环经济模式等科学养殖技术，做好废弃物的综合消纳利用和无害化处理。
本条所称畜禽养殖户，是指畜禽存栏数量未达到省规定的规模标准，从事经营性养殖活动的单位和个人。
-/

/- 畜禽养殖禁养区。规模化畜禽养殖场，以及开展经营性养殖但存栏未达到省规定规模标准的养殖户，在禁养区不得从事畜禽养殖。 -/
def coveredByBreedingBan (inProhibitedZone scaledFarm commercial : Bool)
    (stock provincialThreshold : Nat) : Bool :=
  inProhibitedZone && (scaledFarm || (commercial && decide (stock < provincialThreshold)))

theorem scaledFarmCoveredInProhibitedZone (commercial : Bool) (stock threshold : Nat) :
    coveredByBreedingBan true true commercial stock threshold = true := by
  rfl

example : coveredByBreedingBan true false true 99 100 = true := by decide
example : coveredByBreedingBan false true true 100 100 = false := by decide
example : coveredByBreedingBan true false false 99 100 = false := by decide

/- 原文
第十六条　自然资源主管部门应当科学规划、合理布局本行政区域内制砂场（点），乡（镇）人民政府、街道办事处应当加强日常监管。从事制砂的企业事业单位和其他生产经营者应当建设洗砂废水处理设施，废水经处理后循环利用或者达标排放。
-/

/- 制砂经营者洗砂废水。制砂经营者应建设洗砂废水处理设施，并在废水经处理后循环利用或者达标排放。 -/
def sandWashingRequirements (facility treated recycled compliantDischarge : Bool) : Bool :=
  facility && treated && (recycled || compliantDischarge)

theorem recyclingDoesNotReplaceTreatmentFacility (discharge : Bool) :
    sandWashingRequirements false true true discharge = false := by
  rfl

example : sandWashingRequirements true true false true = true := by decide
example : sandWashingRequirements true true true false = true := by decide
example : sandWashingRequirements true false true false = false := by decide
example : sandWashingRequirements true true false false = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市水环境保护条例»
