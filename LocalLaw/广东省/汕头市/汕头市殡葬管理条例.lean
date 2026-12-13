import Std

/- 《汕头市殡葬管理条例》
汕头市人民代表大会常务委员会 · 索引公布日 2010-12-15
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市殡葬管理条例»

/- 原文
第十五条　提供殡葬服务收取的运尸费、火化费、骨灰寄存费等应根据实际服务项目收取，并按市、县物价部门核定的标准执行。收费标准应予公布。
-/

/- 殡葬服务收费。按实际服务项目及市、县物价部门核定标准收费，并公布收费标准。 -/
def serviceChargeComplies (actualService approvedRate ratePublished : Bool) : Bool :=
  ratePublished && actualService && approvedRate

theorem serviceChargeCompliesRule (actualService approvedRate : Bool) : serviceChargeComplies actualService approvedRate false = false := by
  rfl

example : serviceChargeComplies true true true = true := by decide
example : serviceChargeComplies false true true = false := by decide

/- 原文
第二十二条　严格限制公墓墓穴的占地面积。埋葬骨灰的单人墓穴或者双人合葬墓穴占地面积不得超过一平方米；埋葬遗体的，单人墓穴占地面积不得超过四平方米，双人合葬墓穴占地面积不得超过六平方米。
-/

/- 公墓墓穴占地面积上限。骨灰单人墓及双人合葬墓均至多一平方米，遗体单人墓至多四平方米，遗体双人合葬墓至多六平方米。面积以平方厘米输入。 -/
def graveAreaComplies (ashes jointGrave : Bool) (areaSqCm : Nat) : Bool :=
  decide (areaSqCm ≤ if ashes then 10000 else if jointGrave then 60000 else 40000)

theorem graveAreaCompliesRule (areaSqCm : Nat) : graveAreaComplies true true areaSqCm = graveAreaComplies true false areaSqCm := by
  rfl

example : graveAreaComplies false true 60000 = true := by decide
example : graveAreaComplies false false 40001 = false := by decide

/- 原文
第四十一条　本条例所称的"丧事承办人"，是指死者的继承人或生前所在单位；死者没有继承人的，其遗赠扶养人或者生前所在单位或者临终居住地的居（村）民委员会是其丧事承办人。
本条例中所称的"以上"、"以下"罚款，均包括本数。
-/

/- 丧事承办人认定。继承人或死者生前所在单位符合定义；无继承人时，遗赠扶养人和临终居住地居村民委员会也符合。 -/
def isFuneralOrganizer (formerEmployer heir noHeirs supportBenefactor localCommittee : Bool) : Bool :=
  formerEmployer || heir || (noHeirs && (supportBenefactor || localCommittee))

theorem isFuneralOrganizerRule (heir noHeirs supportBenefactor localCommittee : Bool) : isFuneralOrganizer true heir noHeirs supportBenefactor localCommittee = true := by
  rfl

example : isFuneralOrganizer false false true false true = true := by decide
example : isFuneralOrganizer false false false true true = false := by decide

end LocalLaw.«广东省».«汕头市».«汕头市殡葬管理条例»
