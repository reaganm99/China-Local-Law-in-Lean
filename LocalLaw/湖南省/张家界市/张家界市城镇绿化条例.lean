import Std

/- 《张家界市城镇绿化条例》
张家界市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281b52065c70
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
-/

namespace LocalLaw.«湖南省».«张家界市».«张家界市城镇绿化条例»

/- 原文
第二十一条　本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理综合行政执法部门行使的，从其规定。
-/

/- 城镇绿化条例行政处罚的集中行使。对本条例规定的行政处罚，若相关规定要求由城市管理综合行政执法部门行使，则按该规定确定行使部门。 -/
def followsConcentratedEnforcementRule
    (greeningOrdinancePenalty assignedToIntegratedEnforcement : Bool) : Bool :=
  greeningOrdinancePenalty && assignedToIntegratedEnforcement

theorem assignedGreeningPenaltyFollowsRule (greeningOrdinancePenalty : Bool) :
    followsConcentratedEnforcementRule greeningOrdinancePenalty true =
      greeningOrdinancePenalty := by
  cases greeningOrdinancePenalty <;> rfl

example : followsConcentratedEnforcementRule true true = true := by decide
example : followsConcentratedEnforcementRule true false = false := by decide
example : followsConcentratedEnforcementRule false true = false := by decide

end LocalLaw.«湖南省».«张家界市».«张家界市城镇绿化条例»
