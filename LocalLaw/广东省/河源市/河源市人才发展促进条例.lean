import Std

/- 《河源市人才发展促进条例》
河源市人民代表大会常务委员会 · 索引公布日 2024-10-21，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
-/

namespace LocalLaw.«广东省».«河源市».«河源市人才发展促进条例»

/- 原文
第十条　鼓励支持高等学校、职业学校（含技工院校）、重点实验室、质量检测机构、工程技术（研究）中心、人力资源服务机构、行业协会、企业等建立产业创新人才联盟（集聚中心），开展重点产业领域人才培育、技术联合攻关和创新成果转化等工作。
-/

/- 产业创新人才联盟工作。鼓励支持联盟开展人才培育、技术联合攻关和创新成果转化 -/
def coversListedTalentAllianceWork (training jointResearch resultsTransfer : Bool) : Bool :=
  training && jointResearch && resultsTransfer

theorem allListedAllianceWorkRequiresTransfer :
    coversListedTalentAllianceWork true true false = false := by decide

example : coversListedTalentAllianceWork true true true = true := by decide
example : coversListedTalentAllianceWork false true true = false := by decide

/- 原文
第十二条　市、县（区）人民政府应当支持企业建立工程师协同创新中心、卓越工程师工作室（实验室），组建以卓越工程师为核心的技术创新团队，承接国家、省、市科技创新和技术攻关项目。
鼓励支持职业学校（含技工院校）和企业共同开展卓越工程师培养，共同设定培养目标、制定培养方案、实施培养项目、评价培养质量。
工业和信息化主管部门应当建立产业集群工程师库，将集聚培育卓越工程师的成效纳入制造业创新中心和企业技术中心建设的重要评价指标。
-/

/- 工业和信息化主管部门职责。建立产业集群工程师库，并将卓越工程师集聚培育成效纳入两类中心建设评价 -/
def fulfillsIndustryDepartmentEngineerDuties
    (engineerRegistry manufacturingCenterEvaluation enterpriseCenterEvaluation : Bool) : Bool :=
  engineerRegistry && manufacturingCenterEvaluation && enterpriseCenterEvaluation

theorem evaluationCoversBothCenterTypes :
    fulfillsIndustryDepartmentEngineerDuties true true false = false := by decide

example : fulfillsIndustryDepartmentEngineerDuties true true true = true := by decide
example : fulfillsIndustryDepartmentEngineerDuties false true true = false := by decide

/- 原文
第二十九条　市、县（区）人民政府应当融入粤港澳大湾区建设，利用粤港澳大湾区对口帮扶机制，定期选派教育、医疗卫生、科技等行业领域的优秀人才到粤港澳大湾区城市参加学术交流、访问进修、实践锻炼等活动，充分借助“反向飞地”人才优势，更好承接产业和科技成果转移。
市、县（区）人民政府应当完善海外人才支持保障机制，鼓励支持高等学校、科研机构、职业学校（含技工院校）以及其他企业事业单位和社会组织通过设立离岸创新创业基地、研发中心和开放实验室等方式吸引海外人才到本市创新创业。
-/

/- 粤港澳大湾区人才交流选派。市和县（区）人民政府利用对口帮扶机制定期选派优秀人才到粤港澳大湾区城市开展交流等活动 -/
inductive TalentDispatchActor where
  | municipalGovernment
  | countyOrDistrictGovernment
  | enterprise

def hasBayAreaDispatchDuty : TalentDispatchActor → Bool
  | .municipalGovernment | .countyOrDistrictGovernment => true
  | .enterprise => false

theorem bothGovernmentLevelsHaveDispatchDuty :
    hasBayAreaDispatchDuty .municipalGovernment = true ∧
    hasBayAreaDispatchDuty .countyOrDistrictGovernment = true := by decide

example : hasBayAreaDispatchDuty .countyOrDistrictGovernment = true := by decide
example : hasBayAreaDispatchDuty .enterprise = false := by decide

end LocalLaw.«广东省».«河源市».«河源市人才发展促进条例»
