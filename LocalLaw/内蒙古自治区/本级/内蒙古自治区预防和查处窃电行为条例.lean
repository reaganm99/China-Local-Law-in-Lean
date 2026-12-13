import Std

/- 《内蒙古自治区预防和查处窃电行为条例》
内蒙古自治区人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612846ab3005c6
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区预防和查处窃电行为条例»

/- 原文
第六条　旗县级以上人民政府电力行政管理部门，负责本行政区域内的供用电监督管理工作。
公安、工商行政管理、质量技术监督等部门按照各自职责，依法维护供用电秩序，保护供电企业和电力用户的合法权益。
-/

/- 本行政区域内的供用电监督管理。将旗县级以上政府电力行政管理部门的职责限定为本行政区域内。 -/
def electricitySupervisionApplies (countyLevelOrAbove withinTerritory : Bool) : Bool :=
  countyLevelOrAbove && withinTerritory

theorem electricitySupervisionRequiresRankAndTerritory
    (countyLevelOrAbove withinTerritory : Bool) :
    electricitySupervisionApplies countyLevelOrAbove withinTerritory = true ↔
      countyLevelOrAbove = true ∧ withinTerritory = true := by
  cases countyLevelOrAbove <;> cases withinTerritory <;> decide

example : electricitySupervisionApplies true true = true := by decide
example : electricitySupervisionApplies true false = false := by decide

/- 原文
第十二条　用电安全检查人员在检查中发现用户有窃电行为或者有窃电嫌疑的，由供电企业提请电力行政管理部门调查处理或者向公安机关报案。
用电安全检查人员对于现场发现的窃电行为，应当制止，保存证据，并制作用电安全检查笔录。
-/

/- 检查发现窃电或者窃电嫌疑后的报请处理。发现行为或者嫌疑时，供电企业提请电力行政管理部门调查处理或者向公安机关报案。 -/
def referralRequired (theftFound suspicionFound : Bool) : Bool :=
  theftFound || suspicionFound

theorem findingOrSuspicionTriggersReferral (theftFound suspicionFound : Bool) :
    referralRequired theftFound suspicionFound = true ↔
      theftFound = true ∨ suspicionFound = true := by
  cases theftFound <;> cases suspicionFound <;> decide

example : referralRequired false true = true := by decide
example : referralRequired false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区预防和查处窃电行为条例»
