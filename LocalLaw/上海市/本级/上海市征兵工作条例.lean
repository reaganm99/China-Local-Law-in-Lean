import Std

/- 《上海市征兵工作条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285b6f3d1ac4
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
-/

namespace LocalLaw.«上海市».«本级».«上海市征兵工作条例»

/- 原文
第八条　征兵工作所需经费，由同级财政列支。
各单位自行解决征兵工作以及兵役登记所需经费。
-/

/- 全文。征兵工作财政经费由同级承担，单位自行承担征兵和兵役登记工作经费。 -/
def recruitmentExpenditure8 (governmentRecruitment sameLevelBudget unitWork recruitment registration ownFunds : Bool) : Bool := (governmentRecruitment && sameLevelBudget) || (unitWork && (recruitment || registration) && ownFunds)
theorem recruitmentExpenditure8Positive : recruitmentExpenditure8 false false true false true true = true := rfl
example : recruitmentExpenditure8 false false true false true true = true := rfl
example : recruitmentExpenditure8 false false true false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市征兵工作条例»
