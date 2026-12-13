import Std

/- 《蚌埠市城市管理条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市城市管理条例»

/- 原文
第三条　城市管理坚持以人为本、服务优先、疏管结合、权责一致、公众参与的原则。
-/

/- 城市管理原则。原则同时包括公众参与和服务优先等五项要求。 -/
def managementPrinciples (people service guidance accountability publicParticipation : Bool) : Bool :=
  people && service && guidance && accountability && publicParticipation
theorem withoutPublicParticipation (people service guidance accountability : Bool) :
    managementPrinciples people service guidance accountability false = false := by
  simp [managementPrinciples]
example : managementPrinciples true true true true true = true := by decide
example : managementPrinciples true false true true true = false := by decide

/- 原文
第四条　城市管理由市人民政府统一领导，实行以市人民政府有关部门和县（区）人民政府为主，乡镇人民政府、街道办事处和社区为基础，属地管理、部门联动、综合执法的管理体制。
-/

/- 城市管理体制。市人民政府统一领导。以有关市级部门和县区政府为主，以乡镇、街道和社区为基础。 -/
def managementStructure (municipalLeadership mainBodies localFoundation territorialManagement jointAction integratedEnforcement : Bool) : Bool :=
  municipalLeadership && mainBodies && localFoundation && territorialManagement &&
    jointAction && integratedEnforcement
theorem requiresUnifiedMunicipalLeadership (mainBodies localFoundation territorialManagement jointAction integratedEnforcement : Bool) :
    managementStructure false mainBodies localFoundation territorialManagement jointAction integratedEnforcement = false := by
  simp [managementStructure]
example : managementStructure true true true true true true = true := by decide
example : managementStructure true true true true false true = false := by decide

/- 原文
第七条　市、县（区）人民政府城市管理行政执法部门相对集中行使城市管理行政处罚权。
高新技术产业开发区管理委员会、经济开发区管理委员会的城市管理行政执法机构，在其区域内集中行使城市管理行政处罚权。
自然资源和规划、住房和城乡建设、生态环境、公安、交通运输、市场监管、民政、农业农村、卫生健康、文化体育旅游等相关行政管理部门，按照各自职责，做好城市管理工作，行使城市管理相关行政处罚权。
-/

/- 开发区行政处罚权的区域限制。高新区、经开区管委会的城市管理行政执法机构在本区域内集中行使城市管理行政处罚权。 -/
def zonePenaltyAuthority (listedEnforcementBody withinZone : Bool) : Bool :=
  listedEnforcementBody && withinZone
theorem outsideDevelopmentZone (listedEnforcementBody : Bool) :
    zonePenaltyAuthority listedEnforcementBody false = false := by simp [zonePenaltyAuthority]
example : zonePenaltyAuthority true true = true := by decide
example : zonePenaltyAuthority false true = false := by decide

/- 原文
第三十三条　噪声敏感建筑物集中区域不得在午间（中午十二时至十四时）和夜间（晚二十二时至晨六时）施工，抢修、抢险或者特殊需要必须连续作业的除外。
-/

/- 噪声敏感建筑物集中区域的午间及夜间施工。以当日分钟表示午间及跨午夜夜间。抢修、抢险和因特殊需要必须连续作业为例外。 -/
def constructionProhibited (sensitiveArea emergencyRepair emergencyResponse necessaryContinuousWork : Bool)
    (minuteOfDay : Fin 1440) : Bool :=
  sensitiveArea &&
    (decide (720 ≤ minuteOfDay.val ∧ minuteOfDay.val < 840) ||
     decide (1320 ≤ minuteOfDay.val ∨ minuteOfDay.val < 360)) &&
    !(emergencyRepair || emergencyResponse || necessaryContinuousWork)
theorem continuousWorkException (sensitiveArea emergencyRepair emergencyResponse : Bool) (minute : Fin 1440) :
    constructionProhibited sensitiveArea emergencyRepair emergencyResponse true minute = false := by
  simp [constructionProhibited]
example : constructionProhibited true false false false 720 = true := by decide
example : constructionProhibited true false false false 840 = false := by decide
example : constructionProhibited true false false false 359 = true := by decide
example : constructionProhibited true false false false 360 = false := by decide

/- 原文
第四十三条　禁止在市、县人民政府划定的禁放区域内出售、燃放烟花爆竹。
-/

/- 政府划定禁放区域的销售禁令。以市、县政府是否划定该区域为前提，表达烟花爆竹销售禁令的适用范围。 -/
def saleProhibited (governmentDesignatedArea sellingFireworks : Bool) : Bool :=
  governmentDesignatedArea && sellingFireworks
theorem saleInDesignatedArea :
    saleProhibited true true = true := by decide
example : saleProhibited true true = true := by decide
example : saleProhibited false true = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市城市管理条例»
