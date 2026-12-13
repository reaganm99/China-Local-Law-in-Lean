import Std

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区建设国家重要农畜产品生产基地促进条例»

/- 原文
第三十八条　旗县级以上人民政府应当发挥政府引导、市场主导、企业主体作用，建立健全品牌创建、运营管理和保护机制，推动品种培优、品质提升、品牌打造和标准化生产，打造地域特色明显、带动能力突出、产品特征鲜明的区域公用品牌、企业品牌、产品品牌，构建标准化生产、产业化运营、品牌化营销、融合化发展的品牌农牧业发展新格局。
-/

/- 旗县级以上人民政府品牌机制。品牌创建、运营管理及保护为三项机制要素。 -/
def brandMechanisms (creation operation protection : Bool) : Bool :=
  creation && operation && protection

theorem missingProtection (creation operation : Bool) :
    brandMechanisms creation operation false = false := by
  cases creation <;> cases operation <;> decide

example : brandMechanisms true true true = true := by decide
example : brandMechanisms true true false = false := by decide

/- 原文
第五十七条　旗县级以上人民政府应当创新产销对接机制，充分发挥政府的服务作用和龙头企业的引领作用，实施“数商兴农”和“互联网+”农畜产品出村进城工程，鼓励发展农畜产品电商直采、定制生产等模式，推动农畜产品直播电商基地建设，建立健全自主终端销售网络平台，以销促产、产销联动，形成稳定的农畜产品输出渠道。
-/

/- 旗县级以上人民政府产销对接。分别记录两项工程的实施。 -/
def salesProjects (digitalCommerce internetAccess : Bool) : Bool :=
  digitalCommerce && internetAccess

theorem missingProject (digitalCommerce : Bool) :
    salesProjects digitalCommerce false = false := by
  cases digitalCommerce <;> decide

example : salesProjects true true = true := by decide
example : salesProjects false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区建设国家重要农畜产品生产基地促进条例»
