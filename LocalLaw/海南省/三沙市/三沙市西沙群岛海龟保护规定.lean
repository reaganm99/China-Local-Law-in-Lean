import Std

/- 《三沙市西沙群岛海龟保护规定》
三沙市人民代表大会常务委员会 · 索引公布日 2019-08-20，施行日 2019-08-20
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
-/

namespace LocalLaw.«海南省».«三沙市».«三沙市西沙群岛海龟保护规定»

/- 原文
第十一条　任何组织和个人未经批准不得进入海龟产卵保护区域，不得在外围进行排放噪声、投射灯光等干扰保护区域内海龟产卵繁殖的工程建设、生产经营等活动。
-/

/- 保护区域入内审批。未经批准进入海龟产卵保护区域触发入内禁止。 -/
def entryProhibited (entersProtectedArea approved : Bool) : Bool :=
  entersProtectedArea && !approved
theorem unapprovedEntryProhibited : entryProhibited true false = true := rfl
example : entryProhibited true true = false := rfl
example : entryProhibited false false = false := rfl

/- 原文
第十三条　禁止在海龟产卵保护区域内进行采石、挖砂、砍伐，以及倾倒、弃置、堆放、处理垃圾和其他固体废物等破坏产卵场环境的活动。
-/

/- 保护区域内采石及挖砂。在海龟产卵保护区域内进行采石或挖砂，触发本条相应禁止。 -/
def extractionProhibited (inProtectedArea quarrying sandExcavation : Bool) : Bool :=
  inProtectedArea && (quarrying || sandExcavation)
theorem sandExcavationProhibited (quarrying : Bool) :
    extractionProhibited true quarrying true = true := by
  cases quarrying <;> rfl
example : extractionProhibited true true false = true := rfl
example : extractionProhibited false false true = false := rfl

end LocalLaw.«海南省».«三沙市».«三沙市西沙群岛海龟保护规定»
