import Std

/- 《防城港市城市市容和环境卫生管理条例》
防城港市人民代表大会常务委员会 · 索引公布日 2017-12-12，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«防城港市城市市容和环境卫生管理条例»

/- 原文
第三条　市容和环境卫生工作实行统一领导、属地负责、专业管理、公众参与的原则。
-/

/- 市容和环境卫生工作的原则。统一领导、属地负责、专业管理和公众参与共同适用 -/
def followsSanitationPrinciples (unified localResponsibility professional publicParticipation : Bool) : Bool :=
  unified && localResponsibility && professional && publicParticipation

theorem sanitationPrinciplesIncludeParticipation (unified localResponsibility professional : Bool) :
    followsSanitationPrinciples unified localResponsibility professional false = false := by
  simp [followsSanitationPrinciples]

example : followsSanitationPrinciples true true true true = true := by decide
example : followsSanitationPrinciples true false true true = false := by decide

/- 原文
第三十二条　商品交易市场的所有权人或者管理者应当保持交易场所环境整洁，按照垃圾产生量设置垃圾收集容器，做到每日清理。
-/

/- 商品交易市场环境保洁。市场所有权人或者管理者应保持环境整洁，按垃圾量配置容器并每日清理 -/
def marketSanitationFulfilled (cleanSite containersMatchVolume dailyCleaning : Bool) : Bool :=
  cleanSite && containersMatchVolume && dailyCleaning

theorem marketSanitationRequiresDailyCleaning (cleanSite containersMatchVolume : Bool) :
    marketSanitationFulfilled cleanSite containersMatchVolume false = false := by
  simp [marketSanitationFulfilled]

example : marketSanitationFulfilled true true true = true := by decide
example : marketSanitationFulfilled true false true = false := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«防城港市城市市容和环境卫生管理条例»
