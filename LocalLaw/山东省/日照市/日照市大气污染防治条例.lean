import Std

/- 《日照市大气污染防治条例》
日照市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
-/

namespace LocalLaw.«山东省».«日照市».«日照市大气污染防治条例»

/- 原文
第九条　按照国务院生态环境主管部门制订并公布的排污许可分类管理名录，加强排污许可的监督管理。
-/

/- 排污许可监督管理。按照国务院生态环境主管部门制订并公布的分类管理名录加强监督。 -/
def a9CatalogBasis (preparedByCompetentDepartment published : Bool) : Bool :=
  preparedByCompetentDepartment && published

theorem a9_requires_publication (preparedByCompetentDepartment : Bool) :
    a9CatalogBasis preparedByCompetentDepartment false = false := by
  cases preparedByCompetentDepartment <;> decide

example : a9CatalogBasis true true = true := by decide
example : a9CatalogBasis false true = false := by decide

/- 原文
第二十五条　化工、制药、生物发酵、油脂、饲料加工等向大气排放恶臭污染物的排污单位以及垃圾处理厂、污水处理厂、城区垃圾中转站，应当按照规定设定合理的防护距离，安装净化装置或者采取其他措施，有效防止恶臭污染物排放。
-/

/- 恶臭污染防治。所列排污单位和处理设施应按规定设定防护距离并采取有效防止恶臭排放的措施，措施可为净化装置或其他措施。 -/
def a25RequirementsMet (properDistance purifier otherMeasures effective : Bool) : Bool :=
  properDistance && (purifier || otherMeasures) && effective

theorem a25_other_measures_can_satisfy :
    a25RequirementsMet true false true true = true := by decide

example : a25RequirementsMet true true false true = true := by decide
example : a25RequirementsMet false false true true = false := by decide

/- 原文
第三十二条　调整港口水路、公路、铁路运输结构，提高公路转铁路、公路转水路运输比例。
港口企业应当按照规定禁止使用不符合排放标准的港内短倒车和港口作业机械。
机动船舶在港区水域内使用垃圾焚烧炉或者进行清舱、驱气、油漆等作业，应当遵守有关法律、法规、标准和操作规程，落实安全和防治污染措施，并依法向海事管理机构报告。
-/

/- 港口运输及船舶作业。港口调整运输结构并提高两类公路转运比例。港口企业禁止使用不符合标准的指定设备，机动船舶在港区水域开展列举作业时须遵规、落实措施并报告。 -/
def a32EquipmentProhibited (coveredEquipment meetsEmissionStandard : Bool) : Bool :=
  coveredEquipment && !meetsEmissionStandard

def a32TransferTargets (roadToRailIncreases roadToWaterIncreases : Bool) : Bool :=
  roadToRailIncreases && roadToWaterIncreases

def a32VesselDutiesMet (coveredVesselOperation followsRules safety pollutionControl reported : Bool) : Bool :=
  !coveredVesselOperation || (followsRules && safety && pollutionControl && reported)

theorem a32_requires_maritime_report :
    a32VesselDutiesMet true true true true false = false := by decide

example : a32VesselDutiesMet true true true true true = true := by decide
example : a32EquipmentProhibited true false = true := by decide
example : a32TransferTargets true false = false := by decide

/- 原文
第四十条　从事畜禽养殖、屠宰生产经营活动的单位和个人，应当对畜禽养殖、屠宰产生的污水、废弃物进行及时收集、贮存、处理、处置和综合利用，防止对周边环境造成恶臭影响。
在居民住宅区、医院、学校、幼儿园、养老院等区域及其周边，禁止建设畜禽养殖场、屠宰场（厂），禁止从事烘干、晾晒畜禽粪便等活动。
-/

/- 畜禽养殖与屠宰污染防治。经营者须及时管理生产污水和废弃物，防止恶臭影响。特定区域及周边禁止建设养殖场或屠宰场并禁止所列粪便处理活动。 -/
inductive A40Activity where
  | buildFarm | buildSlaughterhouse | dryManure | other

def a40Prohibited (protectedAreaOrSurroundings : Bool) (activity : A40Activity) : Bool :=
  protectedAreaOrSurroundings &&
    match activity with
    | .buildFarm | .buildSlaughterhouse | .dryManure => true
    | .other => false

def a40WasteDutiesMet (collection storage treatment disposal reuse odorPrevention : Bool) : Bool :=
  collection && storage && treatment && disposal && reuse && odorPrevention

theorem a40_school_surroundings_prohibit_slaughterhouse :
    a40Prohibited true .buildSlaughterhouse = true := by decide

example : a40Prohibited true .dryManure = true := by decide
example : a40Prohibited false .buildFarm = false := by decide
example : a40WasteDutiesMet true true true true true false = false := by decide

end LocalLaw.«山东省».«日照市».«日照市大气污染防治条例»
