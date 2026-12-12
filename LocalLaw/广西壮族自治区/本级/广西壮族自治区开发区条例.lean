import Std

/- 《广西壮族自治区开发区条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2020-07-24，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区开发区条例»

/- 原文
第十九条　支持具备发展优势和潜力，符合升级相关条件，对地方经济社会带动作用明显，所在县级行政区域内尚无自治区级以上开发区的设区的市级、县级产业园区升级为自治区级开发区。
设区的市、县级产业园区升级为自治区级开发区按照设立自治区级开发区的程序审批。
-/

/- 产业园区升级。以四项条件判断本条支持范围，并区分支持与程序要求。 -/
def upgradeSupported (developmentPotential meetsUpgradeConditions strongLocalImpact
    noExistingHigherZone : Bool) : Bool :=
  developmentPotential && meetsUpgradeConditions && strongLocalImpact && noExistingHigherZone

theorem existingZoneExcludesSupport (potential conditions impact : Bool) :
    upgradeSupported potential conditions impact false = false := by
  simp [upgradeSupported]

example : upgradeSupported true true true true = true := by decide
example : upgradeSupported true true false true = false := by decide

/- 原文
第三十四条　禁止在开发区建设下列项目：
（一）采用国家和自治区明令淘汰的落后工艺技术、装备的；
（二）生产国家和自治区明令淘汰产品的；
（三）国家和自治区明令禁止的其他项目。
-/

/- 开发区建设项目。三类法定禁止情形任一满足即触发建设禁止。 -/
def constructionBarred (eliminatedProcessOrEquipment eliminatedProduct
    otherwiseExpresslyProhibited : Bool) : Bool :=
  eliminatedProcessOrEquipment || eliminatedProduct || otherwiseExpresslyProhibited

theorem eliminatedProductBarsConstruction (process other : Bool) :
    constructionBarred process true other = true := by
  simp [constructionBarred]

example : constructionBarred false false true = true := by decide
example : constructionBarred false false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区开发区条例»
