import Std

/- 《眉山市优化营商环境条例》
眉山市人民代表大会常务委员会
国家库索引 2024-07-31 公布，2024-10-01 施行
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市优化营商环境条例»

/- 原文 · 第十六条（第一款节选）
第十六条　市、县（区）人民政府及其有关部门，应当严格执行涉企行政事业性收费、政府性基金、涉企保证金、实行政府定价或者政府指导价的经营服务性收费目录清单。清单之外的前述收费和保证金一律不得收取，市场主体有权拒绝缴纳。
-/

/- 适用于第一款所列收费或保证金。清单状态由当时适用的目录确定。返回两项
规则是否触发。清单内的项目仍须符合其他收费要求。 -/
def collectionProhibited (listed : Bool) : Bool := !listed

def mayRefuseUnderArticle16 (listed : Bool) : Bool := !listed

theorem unlisted_collection (listed : Bool) :
    (collectionProhibited listed = true ∧ mayRefuseUnderArticle16 listed = true) ↔
      listed = false := by
  cases listed <;> decide

example : collectionProhibited false = true ∧ mayRefuseUnderArticle16 false = true := by decide
example : collectionProhibited true = false ∧ mayRefuseUnderArticle16 true = false := by decide

end LocalLaw.«四川省».«眉山市».«眉山市优化营商环境条例»
