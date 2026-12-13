import Std

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区建设我国北方重要生态安全屏障促进条例»

/- 原文
第十三条　旗县级以上人民政府应当严格落实草原征占用审核审批制度，重点保障基础设施、公共事业和民生工程建设项目使用草原需求，严禁不符合主体功能定位的各类建设项目和高耗能、高排放项目占用草原。
严格控制矿产资源开发项目外排土场占用草原，严格控制矿区范围外布局的进场道路、工业广场、尾矿库等生产辅助设施占用草原。
-/

/- 第一款所列草原占用禁项。不符合主体功能定位或者属于高耗能、高排放组别的建设项目，落入第一款所列草原占用禁项。 -/
def grasslandOccupationBannedByListedGrounds
    (fitsFunctionalDesignation highEnergyAndEmissions : Bool) : Bool :=
  !fitsFunctionalDesignation || highEnergyAndEmissions

theorem listedGroundsForGrasslandBan (fitsFunctionalDesignation highEnergyAndEmissions : Bool) :
    grasslandOccupationBannedByListedGrounds fitsFunctionalDesignation highEnergyAndEmissions = true ↔
      fitsFunctionalDesignation = false ∨ highEnergyAndEmissions = true := by
  cases fitsFunctionalDesignation <;> cases highEnergyAndEmissions <;> decide

example : grasslandOccupationBannedByListedGrounds true true = true := rfl
example : grasslandOccupationBannedByListedGrounds true false = false := rfl
example : grasslandOccupationBannedByListedGrounds false false = true := rfl

/- 原文
第十八条　自治区对公益林实施严格保护。
旗县级以上人民政府林业主管部门应当有计划地组织公益林经营者对公益林中生态功能低下的疏林、残次林、低质低效林等实施改造，对中幼林实施森林抚育，提高公益林的质量和生态保护功能。
-/

/- 第二款组织经营者改造、抚育的列明对象。旗县级以上林业主管部门有计划地组织经营者改造公益林中列举的生态功能低下林分，对中幼林组织森林抚育。 -/
inductive ListedForestCategory where
  | lowFunctionSparse | lowFunctionDegraded | lowFunctionLowQualityEfficiency | youngOrMiddleAged

inductive ForestWork where
  | improve | tend
  deriving DecidableEq

def organizedForestWork : ListedForestCategory → ForestWork
  | .lowFunctionSparse | .lowFunctionDegraded | .lowFunctionLowQualityEfficiency => .improve
  | .youngOrMiddleAged => .tend

theorem listedPublicBenefitForestWork (forest : ListedForestCategory) :
    organizedForestWork forest = .tend ↔ forest = .youngOrMiddleAged := by
  cases forest <;> simp [organizedForestWork]

example : organizedForestWork .lowFunctionDegraded = .improve := rfl
example : organizedForestWork .youngOrMiddleAged ≠ .improve := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区建设我国北方重要生态安全屏障促进条例»
