import Std

/- 《南京市非物质文化遗产保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2016-12-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
-/

namespace LocalLaw.«江苏省».«南京市».«南京市非物质文化遗产保护条例»

/- 原文
第十八条　对存续状态较好，具有市场潜力和发展优势的代表性项目，实行生产性保护。
文化行政主管部门和保护单位应当在保持其传统工艺流程整体性和核心技艺原真性的前提下，在培育和开发市场、完善和创新产品或者服务方面提供帮助。
被认定为老字号企业的传统技艺和商贸习俗，符合条件的，应当列入代表性项目名录。
-/

/- 第一款的代表性项目生产性保护。代表性项目存续状态较好、具有市场潜力和发展优势时实行生产性保护 -/
def article18ProductiveProtection (representative viable marketPotential developmentAdvantage : Bool) : Bool :=
  representative && viable && marketPotential && developmentAdvantage

theorem article18_developmentAdvantageRequired (representative viable marketPotential : Bool) :
    article18ProductiveProtection representative viable marketPotential false = false := by
  cases representative <;> cases viable <;> cases marketPotential <;> rfl

example : article18ProductiveProtection true true true true = true := by decide
example : article18ProductiveProtection false true true true = false := by decide

/- 原文
第二十七条　鼓励和支持公民、法人和其他组织通过下列方式，参与非物质文化遗产的合理利用与发展：
（一）开发具有地方特色和市场潜力的文化、旅游产品和服务；
（二）开展以弘扬优秀传统文化为主题的文学艺术创作；
（三）开展非物质文化遗产原始文献、典籍、资料的收集、整理、翻译、出版和研究工作。
-/

/- 第一项的文化和旅游产品及服务开发。鼓励支持公民、法人和其他组织开发兼有地方特色和市场潜力的文化或旅游产品及服务 -/
def article27ProductDevelopment (eligibleActor culturalOrTourism localCharacter marketPotential : Bool) : Bool :=
  eligibleActor && culturalOrTourism && localCharacter && marketPotential

theorem article27_marketPotentialRequired (actor sector : Bool) :
    article27ProductDevelopment actor sector true false = false := by
  cases actor <;> cases sector <;> rfl

example : article27ProductDevelopment true true true true = true := by decide
example : article27ProductDevelopment true true false true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市非物质文化遗产保护条例»
