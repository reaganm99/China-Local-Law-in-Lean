import Std

/- 《安庆市天柱山风景名胜区条例》
安庆市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市天柱山风景名胜区条例»

/- 原文
第八条　经依法批准，风景名胜区管理机构可以设立综合执法机构，相对集中行使行政处罚权。
设在风景名胜区内的单位，除业务受上级主管部门领导外，应当服从管理机构的统一管理。
-/

/- 第二款。设在景区内的单位，除受上级主管部门领导的业务外，应服从管理机构统一管理 -/
def unifiedManagementSatisfied (locatedInScenicArea businessUnderSuperior followsManagement : Bool) :
    Bool :=
  !locatedInScenicArea || businessUnderSuperior || followsManagement

theorem unitMustFollowUnifiedManagement (followsManagement : Bool)
    (compliant : unifiedManagementSatisfied true false followsManagement = true) :
    followsManagement = true := by
  simpa [unifiedManagementSatisfied] using compliant

example : unifiedManagementSatisfied true true false = true := by decide
example : unifiedManagementSatisfied true false false = false := by decide

/- 原文
第三十条　在风景名胜区内从事经营活动的单位和个人，应当在指定地点、区域和规定的经营范围内依法经营、文明经营，接受管理机构和有关部门的管理、监督和检查，不得擅自摆摊设点、扩面经营、店外经营，不得帮助游客逃票，不得以强行拦车、驾车尾随、拉客等方式强制游客消费，不得以虚假宣传等方式误导游客消费。
-/

/- 经营地点、区域和范围。景区内经营应符合指定地点、区域与规定经营范围 -/
def scenicOperatingLimitsMet
    (operatesInScenicArea atDesignatedSite inDesignatedZone withinBusinessScope : Bool) : Bool :=
  !operatesInScenicArea || (atDesignatedSite && inDesignatedZone && withinBusinessScope)

theorem scenicOperatorMustRespectBusinessScope
    (atDesignatedSite inDesignatedZone withinBusinessScope : Bool)
    (compliant :
      scenicOperatingLimitsMet true atDesignatedSite inDesignatedZone withinBusinessScope = true) :
    withinBusinessScope = true := by
  cases atDesignatedSite <;> cases inDesignatedZone <;>
    simp [scenicOperatingLimitsMet] at compliant <;> assumption

example : scenicOperatingLimitsMet true true true true = true := by decide
example : scenicOperatingLimitsMet true true true false = false := by decide

end LocalLaw.«安徽省».«安庆市».«安庆市天柱山风景名胜区条例»
