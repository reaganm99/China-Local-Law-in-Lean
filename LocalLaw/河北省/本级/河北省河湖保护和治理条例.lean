import Std

/- 《河北省河湖保护和治理条例》
河北省人民代表大会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
-/

namespace LocalLaw.«河北省».«本级».«河北省河湖保护和治理条例»

/- 原文
第二十八条　本省实行河湖保护名录制度，加强水源地保护和重点河湖专项整治。
县级以上人民政府水行政主管部门组织拟定本行政区域内的河湖保护名录，经上一级人民政府水行政主管部门审查，报本级人民政府批准并向社会公布。
-/

/- 河湖保护名录编制与发布。县级以上水行政主管部门拟定本行政区域内的名录，交上一级水行政主管部门审查，经本级人民政府批准并向社会公布。 -/
def catalogueProcedureComplete (draftedByCountyOrHigherWaterAuthority
    reviewedBySuperiorWaterAuthority approvedBySameLevelGovernment publicized : Bool) : Bool :=
  draftedByCountyOrHigherWaterAuthority && reviewedBySuperiorWaterAuthority &&
    approvedBySameLevelGovernment && publicized

theorem catalogueProcedureRequiresApproval (drafted reviewed published : Bool)
    (h : catalogueProcedureComplete drafted reviewed false published = true) : False := by
  simp [catalogueProcedureComplete] at h

example : catalogueProcedureComplete true true true true = true := by decide
example : catalogueProcedureComplete true false true true = false := by decide
example : catalogueProcedureComplete true true true false = false := by decide

/- 原文
第四十一条　大运河沿线设区的市、县级人民政府应当做好大运河文化保护传承利用、河道水系治理管护、生态保护修复等工作，实施文化遗产保护展示、河道水系资源条件改善、绿色生态廊道建设、文化旅游融合提升等工程，实现大运河沿线区域绿色发展、协调发展、高质量发展。
-/

/- 大运河沿线地方政府的工作职责。大运河沿线设区的市、县级人民政府承担文化保护传承利用、河道水系治理管护和生态保护修复等工作。 -/
inductive CanalGovernment where
  | cityWithDistricts | countyLevel | other

def hasCanalProtectionDuty (government : CanalGovernment) (alongCanal : Bool) : Bool :=
  match government with
  | .cityWithDistricts | .countyLevel => alongCanal
  | .other => false

theorem canalDutyRequiresLocationAlongCanal (alongCanal : Bool)
    (h : hasCanalProtectionDuty .cityWithDistricts alongCanal = true) : alongCanal = true := by
  exact h

example : hasCanalProtectionDuty .countyLevel true = true := by decide
example : hasCanalProtectionDuty .cityWithDistricts false = false := by decide
example : hasCanalProtectionDuty .other true = false := by decide

end LocalLaw.«河北省».«本级».«河北省河湖保护和治理条例»
