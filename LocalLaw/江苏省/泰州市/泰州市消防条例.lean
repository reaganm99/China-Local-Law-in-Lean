import Std

/- 《泰州市消防条例》
泰州市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市消防条例»

/- 原文
第十八条　对城中村、老旧小区等区域进行更新、改造，应当同步规划、建设公共消防设施。暂未列入改造且公共消防设施不能满足消防安全需要的区域，市、县级市（区）人民政府应当采取下列消防安全措施，改善消防安全条件，提高火灾预防和扑救能力：
（一）开辟消防车通道并保持畅通；
（二）设置消防水源，配备轻便型消防车辆，配置消防水枪、水带和灭火器等消防设施、器材；
（三）更新、改造老旧电气线路、燃气管道，并安装相关安全保护装置；
（四）其他改善消防安全条件的措施。
-/

/- 第二句政府改善职责。对于条文所指暂未列入改造且公共消防设施不足的区域，市、县级市（区）人民政府应当采取改善消防安全条件的措施 -/
def requiresGovernmentFireSafetyImprovements
    (listedGovernment listedArea includedInRenewal facilitiesInsufficient : Bool) : Bool :=
  listedGovernment && listedArea && !includedInRenewal && facilitiesInsufficient

theorem governmentImprovementRequiresBothAreaConditions
    (includedInRenewal facilitiesInsufficient : Bool) :
    requiresGovernmentFireSafetyImprovements true true includedInRenewal facilitiesInsufficient
      = true ↔ includedInRenewal = false ∧ facilitiesInsufficient = true := by
  cases includedInRenewal <;> cases facilitiesInsufficient <;> decide

example : requiresGovernmentFireSafetyImprovements true true false true = true := by decide
example : requiresGovernmentFireSafetyImprovements true true true true = false := by decide

/- 原文
第三十八条　开发区、工业园区、风景名胜区等各类园区的管理机构依照本级人民政府赋予的职责，做好管理区域内的消防工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责。
-/

/- 园区管理机构依法履行消防监督管理职责的授权分支。各类园区管理机构依照本级政府赋予的职责开展辖区消防工作，条文另规定按照授权依法履行消防监督管理职责 -/
def satisfiesAuthorizedParkSupervisionBranch
    (parkManagementBody authorized actsLawfully : Bool) : Bool :=
  parkManagementBody && authorized && actsLawfully

theorem parkSupervisionRequiresAuthorizationAndLegality (authorized actsLawfully : Bool) :
    satisfiesAuthorizedParkSupervisionBranch true authorized actsLawfully = true ↔
      authorized = true ∧ actsLawfully = true := by
  cases authorized <;> cases actsLawfully <;> decide

example : satisfiesAuthorizedParkSupervisionBranch true true true = true := by decide
example : satisfiesAuthorizedParkSupervisionBranch true false true = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市消防条例»
