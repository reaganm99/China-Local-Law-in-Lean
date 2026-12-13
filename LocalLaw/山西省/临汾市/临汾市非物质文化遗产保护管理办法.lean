import Std

/- 《临汾市非物质文化遗产保护管理办法》
临汾市人民代表大会常务委员会 · 索引公布日 2017-10-01，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市非物质文化遗产保护管理办法»

/- 原文
第十五条　市、县(市、区)人民政府文化主管部门对非物质文化遗产代表性项目实行下列保护措施：
（一）对濒危的非物质文化遗产代表性项目，应当制定具体保护方案，采用文字、录音、录像等方式进行完整记录，征集、收购项目的相关资料、实物等，进行抢救性保护；
（二）对具有市场潜能和商业开发价值的非物质文化遗产代表性项目，应当资助建立非物质文化遗产保护基地，通过培育和开发市场，完善和创新产品或者服务等形式，开展生产性保护；
（三）对涉及到非物质文化遗产代表性项目知识产权的，应当针对项目特点进行知识产权保护；
（四）对客观存续条件基本消失的非物质文化遗产代表性项目，应当组织调查，收集相关实物资料，建立文字、图片、音像等资料档案，实行记录性保护；
（五）对传承基础较好的非物质文化遗产代表性项目，应当根据需要，开展授徒、传艺、交流等活动，实行传承性保护。
-/

/- 第二项生产性保护。文化主管部门对具有市场潜能和商业开发价值的代表性项目采取生产性保护 -/
def productiveProtection (representative marketPotential commercialValue : Bool) : Bool :=
  representative && marketPotential && commercialValue

theorem productiveProtectionNeedsCommercialValue (representative marketPotential : Bool) :
    productiveProtection representative marketPotential false = false := by
  simp [productiveProtection]

example : productiveProtection true true true = true := by decide
example : productiveProtection true false true = false := by decide

/- 原文
第十七条　市、县(市、区)人民政府文化主管部门对非物质文化遗产代表性项目传承人实行下列保护措施：
（一）扶持和资助濒危的非物质文化遗产代表性项目的代表性传承人；
（二）制定非物质文化遗产代表性传承人的考核制度，每年对考核合格的代表性项目传承人进行资助；
（三）推荐具有专业技术水平的非物质文化遗产代表性传承人申报专业技术职称；
（四）组织非物质文化遗产代表性传承人进入高等院校、职业技术学校或者研究机构进行研修和培训。
-/

/- 第二项年度资助。文化主管部门每年资助经考核合格的代表性项目传承人 -/
def annualFunding (representativeInheritor passedAssessment : Bool) : Bool :=
  representativeInheritor && passedAssessment

theorem annualFundingRequiresAssessment (representativeInheritor : Bool) :
    annualFunding representativeInheritor false = false := by
  simp [annualFunding]

example : annualFunding true true = true := by decide
example : annualFunding false true = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市非物质文化遗产保护管理办法»
