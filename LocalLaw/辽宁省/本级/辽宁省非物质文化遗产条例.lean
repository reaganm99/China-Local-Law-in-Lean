import Std

/- 《辽宁省非物质文化遗产条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2014-11-27，施行日 2015-02-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省非物质文化遗产条例»

/- 原文
第二十四条　省、市、县文化主管部门应当运用文字、录音、录像、数字化多媒体等方式开展非物质文化遗产调查，对非物质文化遗产进行真实、系统和全面的记录，建立非物质文化遗产档案和相关数据库。
除依法应当保密的外，非物质文化遗产档案及相关数据信息应当公开，便于公众查阅。
-/

/- 非物质文化遗产档案和相关数据公开。将单位持有的资料是否属于非遗档案及相关数据与是否依法应当保密分别输入。 -/
def archiveDisclosureRequired (heritageArchiveOrRelatedData legalSecrecy : Bool) : Bool :=
  heritageArchiveOrRelatedData && !legalSecrecy

theorem lawfulSecrecyExcludesArchiveDisclosureDuty
    (heritageArchiveOrRelatedData : Bool) :
    archiveDisclosureRequired heritageArchiveOrRelatedData true = false := by
  cases heritageArchiveOrRelatedData <;> decide

example : archiveDisclosureRequired true false = true := by decide
example : archiveDisclosureRequired true true = false := by decide
example : archiveDisclosureRequired false false = false := by decide

/- 原文
第二十五条　对存续良好、具有一定市场潜力和发展优势的代表性项目，可以实行生产性保护。
实施生产性保护，应当在保持传统工艺流程的整体性和核心技艺的真实性的前提下，利用生产、营销、品牌等手段，采取融资、合作、入股等方式，将非物质文化遗产转化为文化产品、旅游产品或者文化服务。
对合理利用代表性项目发展具有地方、民族特色和市场潜力的文化产业，有关部门应当启用文化产业发展专项资金予以扶持，并依法给予税收优惠。对已经转化为文化产品的传统技艺、美术、药物炮制等代表性项目，政府及其有关部门应当给予重点扶持。
-/

/- 生产性保护的适用与实施前提。检验代表性项目的存续、市场潜力、发展优势及实施中的传统工艺和核心技艺保护要求。 -/
def eligibleForProductiveProtection
    (representative viable marketPotential developmentAdvantage : Bool) : Bool :=
  representative && viable && marketPotential && developmentAdvantage

def productiveProtectionPrerequisites
    (eligible processIntegrity techniqueAuthenticity : Bool) : Bool :=
  eligible && processIntegrity && techniqueAuthenticity

theorem productiveProtectionRequiresBothSafeguards
    (processIntegrity techniqueAuthenticity : Bool) :
    productiveProtectionPrerequisites true processIntegrity techniqueAuthenticity = true ↔
      processIntegrity = true ∧ techniqueAuthenticity = true := by
  cases processIntegrity <;> cases techniqueAuthenticity <;> decide

example : productiveProtectionPrerequisites
    (eligibleForProductiveProtection true true true true) true true = true := by decide
example : productiveProtectionPrerequisites
    (eligibleForProductiveProtection true true true true) true false = false := by decide
example : productiveProtectionPrerequisites
    (eligibleForProductiveProtection true true false true) true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省非物质文化遗产条例»
