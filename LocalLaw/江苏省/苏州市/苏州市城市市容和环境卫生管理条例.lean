import Std

/- 《苏州市城市市容和环境卫生管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市城市市容和环境卫生管理条例»

/- 原文
第十七条　沿街和公共广场周围建（构）筑物内的经营者不得违反市容环卫、道路通行等规定，擅自超出门窗、外墙进行店外占道经营、作业或者展示商品。
县级市（区）人民政府、镇人民政府、街道办事处可以根据需要，确定并公布允许超出门窗、外墙进行店外经营、作业或者展示商品的区域范围、时段、业态，明确经营者的市容环卫责任等管理要求。
-/

/- 第一款。沿街或公共广场周围经营者，违反有关规定并擅自超出门窗、外墙进行店外占道经营、作业或展示商品的，属于本款禁止情形 -/
def unauthorizedStreetUseProhibited
    (inCoveredBuilding violatesRules unauthorizedBeyondBoundary
      occupiesRoadForBusinessWorkOrDisplay : Bool) : Bool :=
  inCoveredBuilding && violatesRules && unauthorizedBeyondBoundary &&
    occupiesRoadForBusinessWorkOrDisplay

theorem streetDisplayTriggersProhibition :
    unauthorizedStreetUseProhibited true true true true = true := by decide

example : unauthorizedStreetUseProhibited true true true true = true := by decide
example : unauthorizedStreetUseProhibited true true false true = false := by decide

/- 原文
第二十五条　户外广告设施应当按照相关专项规划和规定的要求、期限设置，保持安全、整洁、完好。出现损毁、污染、内容显示不完整等影响市容情形以及存在安全隐患的，所有人或者管理人应当及时修复、更换、清洗或者拆除。
户外广告设施设置期满的，所有人或者管理人应当拆除并恢复设置载体原状。
-/

/- 第二款。户外广告设施设置期满后，所有人或者管理人应当拆除并恢复设置载体原状 -/
def expiryDutiesMet (expired removed restored : Bool) : Bool :=
  !expired || (removed && restored)

theorem removalAloneInsufficientAfterExpiry (removed : Bool) :
    expiryDutiesMet true removed false = false := by
  cases removed <;> decide

example : expiryDutiesMet true true true = true := by decide
example : expiryDutiesMet true true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市城市市容和环境卫生管理条例»


/- 《苏州市城市市容和环境卫生管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市城市市容和环境卫生管理条例».Extra3

/- 原文
第三条　市容环卫管理工作坚持以人民为中心，遵循统一领导、分级负责、属地管理、公众参与、社会监督相结合的原则。
-/

/- 市容环卫管理原则。以人民为中心，并结合统一领导、分级负责、属地管理、公众参与和社会监督 -/
def followsManagementPrinciples
    (peopleCentered unifiedLeadership tieredResponsibility territorialManagement
      publicParticipation socialOversight : Bool) : Bool :=
  peopleCentered && unifiedLeadership && tieredResponsibility &&
    territorialManagement && publicParticipation && socialOversight

theorem all_principles_satisfy_management_rule :
    followsManagementPrinciples true true true true true true = true := rfl

example : followsManagementPrinciples true true true true true true = true := rfl
example : followsManagementPrinciples true true true true false true = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市城市市容和环境卫生管理条例».Extra3
