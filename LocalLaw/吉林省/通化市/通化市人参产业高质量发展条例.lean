import Std

/- 《通化市人参产业高质量发展条例》
通化市人民代表大会常务委员会 · 索引公布日 2024-06-03，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
-/

namespace LocalLaw.«吉林省».«通化市».«通化市人参产业高质量发展条例»

/- 原文
第十一条　市、县两级农业农村主管部门应当依托科研院所、高等院校开展人参种质资源收集、精准鉴定、核心种质研究和优质资源的保护利用工作；对人参良种选育、种苗繁育、标准化种植等进行指导服务。
-/

/- 农业农村主管部门分工。市、县两级农业农村主管部门承担条文所列指导服务。 -/
inductive GinsengDepartmentLevel where
  | city | county | township
def article11GuidanceLevel : GinsengDepartmentLevel → Bool
  | .city | .county => true
  | .township => false

theorem article11_county_department : article11GuidanceLevel .county = true := by decide

example : article11GuidanceLevel .city = true := by decide
example : article11GuidanceLevel .township = false := by decide

/- 原文
第十四条　市、县两级农业农村、林业主管部门应当指导人参生产经营者掌握人参重大病、虫、鼠、冻等危害的特点和规律，落实防控措施，提升防控水平。
人参生产经营者应当按照相关规定，合理使用投入品，科学开展人参病虫害防治。
-/

/- 主管部门指导分工。市、县两级农业农村和林业主管部门承担条文所列指导职责。 -/
inductive GinsengAuthorityLevel where
  | city | county | township
inductive GinsengAuthoritySector where
  | agriculture | forestry | transport
def article14Guidance (level : GinsengAuthorityLevel) (sector : GinsengAuthoritySector) : Bool :=
  match level, sector with
  | .township, _ | _, .transport => false
  | _, _ => true

theorem article14_county_forestry : article14Guidance .county .forestry = true := by decide

example : article14Guidance .city .agriculture = true := by decide
example : article14Guidance .county .transport = false := by decide

/- 原文
第十六条　积极推进人参药食同源科技研发，鼓励、支持企业和个人与科研机构、高等院校联合研究新技术、新工艺，开发以人参为原料的药品、保健食品、食品、化妆品等产品，延长人参产业链，增加人参产品附加值。
-/

/- 联合研究的合作主体。条例鼓励、支持企业和个人与科研机构或高等院校联合研究。 -/
inductive GinsengApplicant where
  | enterprise | individual | publicAuthority
inductive GinsengResearchPartner where
  | researchInstitute | university | tradeAssociation
def article16Collaboration (applicant : GinsengApplicant) (partner : GinsengResearchPartner) : Bool :=
  match applicant, partner with
  | .publicAuthority, _ | _, .tradeAssociation => false
  | _, _ => true

theorem article16_individual_university : article16Collaboration .individual .university = true := by decide

example : article16Collaboration .enterprise .researchInstitute = true := by decide
example : article16Collaboration .enterprise .tradeAssociation = false := by decide

/- 原文
第二十六条　市、县两级人民政府对为通化人参产业高质量发展做出突出贡献的单位和人员，依法授予荣誉称号，给予相应的奖励。
-/

/- 荣誉称号与奖励。市、县两级政府依法向突出贡献的单位或人员授予荣誉并给予奖励。 -/
inductive GinsengAwardAuthority where
  | city | county | township
def article26Reward (level : GinsengAwardAuthority) (outstandingContribution : Bool) : Bool :=
  match level with
  | .city | .county => outstandingContribution
  | .township => false

theorem article26_county_reward : article26Reward .county true = true := by decide

example : article26Reward .city true = true := by decide
example : article26Reward .county false = false := by decide

end LocalLaw.«吉林省».«通化市».«通化市人参产业高质量发展条例»
