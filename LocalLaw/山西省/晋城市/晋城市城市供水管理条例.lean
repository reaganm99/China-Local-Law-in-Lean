import Std

/- 《晋城市城市供水管理条例》
晋城市人民代表大会常务委员会 · 索引公布日 2024-01-30，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市城市供水管理条例»

/- 原文
第七条　市、县（市、区）人民政府应当加强城市公共供水和应急备用水源建设，实现区域统筹、多源互补。
城市供水应当优化水资源配置，优先使用地表水，严格保护地下水，鼓励使用再生水、雨水等非常规水。
城市公共供水管网覆盖范围内，原取用地下水作为自备水源的，除确需保留的热备水源或者不可替代水源外，应当限期关闭并依法注销其取水许可证。
-/

/- 公共供水管网内原有自备地下水水源。原有自备水源在管网覆盖内，且不属确需保留的热备或不可替代水源时，应限期关闭并依法注销取水许可。 -/
def requiresClosureAndCancellation (covered existing necessaryHotStandby irreplaceable : Bool) : Bool :=
  covered && existing && !(necessaryHotStandby || irreplaceable)

theorem groundwaterClosureConditions (covered existing standby irreplaceable : Bool) :
    requiresClosureAndCancellation covered existing standby irreplaceable = true ↔
      covered = true ∧ existing = true ∧ standby = false ∧ irreplaceable = false := by
  cases covered <;> cases existing <;> cases standby <;> cases irreplaceable <;> decide

example : requiresClosureAndCancellation true true false false = true := by decide
example : requiresClosureAndCancellation true true false true = false := by decide

/- 原文
第四十条　居民二次供水设施应当独立设置，不得与消防、非饮用水等设施混用，并设置防倒流污染措施以及其他安全措施。
-/

/- 居民二次供水设施的设置。设施应独立设置，不与消防、非饮用水等设施混用，并具备防倒流污染措施和其他安全措施。 -/
def secondarySupplyComplies (independent mixed backflowProtection otherSafety : Bool) : Bool :=
  independent && !mixed && backflowProtection && otherSafety

theorem secondarySupplyConditions (independent mixed backflowProtection otherSafety : Bool) :
    secondarySupplyComplies independent mixed backflowProtection otherSafety = true ↔
      independent = true ∧ mixed = false ∧ backflowProtection = true ∧ otherSafety = true := by
  cases independent <;> cases mixed <;> cases backflowProtection <;> cases otherSafety <;> decide

example : secondarySupplyComplies true false true true = true := by decide
example : secondarySupplyComplies true true true true = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市城市供水管理条例»
