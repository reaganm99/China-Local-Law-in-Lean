import Std

/- 《岳阳市扬尘污染防治条例》
岳阳市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市扬尘污染防治条例»

/- 原文
第三十五条　根据《湖南省城市综合管理条例》有关规定，经市、县（市、区）人民政府确定应当由城市管理主管部门综合执法的，从其规定。
-/

/- 城市管理主管部门综合执法的确定程序。依省城市综合管理条例，经市或县级政府确定由城市管理主管部门综合执法时，适用该确定。 -/
def followsIntegratedEnforcementDesignation
    (underProvincialRegulation cityGovernmentDecision countyLevelGovernmentDecision : Bool) : Bool :=
  underProvincialRegulation && (cityGovernmentDecision || countyLevelGovernmentDecision)

theorem designatedEnforcementRequiresGovernmentDecision (underProvincialRegulation : Bool) :
    followsIntegratedEnforcementDesignation underProvincialRegulation false false = false := by
  cases underProvincialRegulation <;> rfl

example : followsIntegratedEnforcementDesignation true false true = true := rfl
example : followsIntegratedEnforcementDesignation false true false = false := rfl

end LocalLaw.«湖南省».«岳阳市».«岳阳市扬尘污染防治条例»
