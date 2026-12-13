import Std

/- 《佛山市河涌水污染防治条例》
佛山市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市河涌水污染防治条例»

/- 原文
第十八条　各区人民政府确定的有关部门或者镇人民政府（街道办事处）组织开展本行政区域内的水面及岸线的保洁工作。
-/

/- 水面及岸线保洁的组织职责。各区人民政府确定的有关部门或者镇人民政府、街道办事处组织本行政区域内的水面和岸线保洁。 -/
inductive CleaningOrganizer where
  | districtDesignatedDepartment | townGovernment | subdistrictOffice | other
  deriving DecidableEq

def organizesRequiredCleaning (organizer : CleaningOrganizer)
    (withinJurisdiction waterSurface bank : Bool) : Bool :=
  (organizer != .other) && withinJurisdiction && waterSurface && bank

theorem townCleaning_requiresBothAreas (waterSurface bank : Bool) :
    organizesRequiredCleaning .townGovernment true waterSurface bank =
      (waterSurface && bank) := by
  rfl

example : organizesRequiredCleaning .districtDesignatedDepartment true true true = true := by decide
example : organizesRequiredCleaning .subdistrictOffice true true false = false := by decide
example : organizesRequiredCleaning .townGovernment false true true = false := by decide

/- 原文
第二十三条　医疗机构、学校、科研院所、企业等单位的实验室、检验室、化验室等产生的有毒有害废水，应当按照有关规定收集处置，不得违法倾倒、排放。
-/

/- 特定来源有毒有害废水的规范收集处置义务和禁止违法倾倒、排放。对本条所指场所产生的有毒有害废水，收集和处置均须符合有关规定，且不得违法倾倒或排放。有关规定及违法事实作为外部输入。 -/
def article23Compliant (coveredWastewater collectedPerRules disposedPerRules
    unlawfulDumping unlawfulDischarge : Bool) : Bool :=
  !coveredWastewater ||
    (collectedPerRules && disposedPerRules && !unlawfulDumping && !unlawfulDischarge)

theorem unlawfulWastewaterDischarge_defeatsCompliance (unlawfulDumping : Bool) :
    article23Compliant true true true unlawfulDumping true = false := by
  cases unlawfulDumping <;> rfl

example : article23Compliant true true true false false = true := by decide
example : article23Compliant true true false false false = false := by decide
example : article23Compliant true true true true false = false := by decide

end LocalLaw.«广东省».«佛山市».«佛山市河涌水污染防治条例»
