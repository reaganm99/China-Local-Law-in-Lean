import Std

/- 《焦作市四大怀药保护和发展条例》
焦作市人民代表大会常务委员会 · 索引公布日 2025-08-12，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市四大怀药保护和发展条例»

/- 原文
第一条　为了加强对四大怀药的保护，传承怀药文化，促进怀药产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。列明保护四大怀药、传承怀药文化及促进产业高质量发展三项目的。 -/
inductive Purpose where
  | protection | culture | qualityDevelopment | other
def statedPurpose : Purpose → Bool
  | .protection | .culture | .qualityDevelopment => true
  | .other => false
theorem culture_is_purpose : statedPurpose .culture = true := by rfl
example : statedPurpose .qualityDevelopment = true := by decide
example : statedPurpose .other = false := by decide

/- 原文
第二条　本市行政区域内四大怀药的保护管理、产业发展和文化传承等活动，适用本条例。
本条例所称四大怀药（以下简称怀药），是指本市行政区域内生长的怀山药、怀地黄、怀牛膝、怀菊花。
本条例未作规定的，适用有关法律、法规的规定。
-/

/- 地域及事项。本市行政区域内的怀药保护管理、产业发展和文化传承等活动适用条例。 -/
def appliesToActivity (inCity huaiActivity : Bool) : Bool :=
  inCity && huaiActivity
theorem appliesToActivity_requires_inCity (huaiActivity : Bool) : appliesToActivity false huaiActivity = false := by
  rfl
example : appliesToActivity true true = true := by decide
example : appliesToActivity false true = false := by decide

/- 原文
第九条　工业和信息化、科技、农业农村、中医药管理等部门应当按照各自职责，加强对怀药加工的指导和服务，支持怀药生产企业、农民专业合作社、家庭农场、种植户以及从事怀药产地收购、初级加工、销售的生产经营者进行技术改造、设备更新和工艺提升。
鼓励和支持怀药生产经营者运用现代科学技术开展怀药提取、饮片炮制等技术研究，开发以怀药为主的药食同源产品和配方中药制剂等，提升精深加工能力和水平，挖掘怀药食药价值。
-/

/- 加工指导与服务。相关部门依职责对怀药加工提供指导和服务。 -/
def processingGuidanceDuty (withinRemit huaiProcessing : Bool) : Bool :=
  withinRemit && huaiProcessing
theorem processingGuidanceDuty_requires_withinRemit (huaiProcessing : Bool) : processingGuidanceDuty false huaiProcessing = false := by
  rfl
example : processingGuidanceDuty true true = true := by decide
example : processingGuidanceDuty true false = false := by decide

/- 原文
第二十条　鼓励金融机构创新金融产品，改善金融服务，加大对怀药产业发展的信贷支持力度。
鼓励保险机构创新发展怀药地方特色保险，支持怀药生产经营者参加政策性农业保险或者购买商业保险。
-/

/- 产业信贷。鼓励金融机构加大对怀药产业发展的信贷支持。 -/
def creditSupportEncouraged (financialInstitution industryCredit : Bool) : Bool :=
  financialInstitution && industryCredit
theorem creditSupportEncouraged_requires_financialInstitution (industryCredit : Bool) : creditSupportEncouraged false industryCredit = false := by
  rfl
example : creditSupportEncouraged true true = true := by decide
example : creditSupportEncouraged false true = false := by decide

/- 原文
第二十二条　市、县（市）、区人民政府应当支持高等院校、科研单位、怀药生产企业建立实验室、工程技术研究中心、专家工作站等，促进怀药产业关键技术、产品的研发和科技成果转化。
-/

/- 研发平台支持。市、县（市）、区人民政府应支持规定主体建立研发平台。 -/
def researchPlatformSupport (coveredGovernment coveredApplicant researchPlatform : Bool) : Bool :=
  coveredGovernment && coveredApplicant && researchPlatform
theorem researchPlatformSupport_requires_coveredGovernment (coveredApplicant researchPlatform : Bool) : researchPlatformSupport false coveredApplicant researchPlatform = false := by
  rfl
example : researchPlatformSupport true true true = true := by decide
example : researchPlatformSupport true false true = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市四大怀药保护和发展条例»
