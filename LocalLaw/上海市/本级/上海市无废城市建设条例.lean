import Std

/- 《上海市无废城市建设条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-03-27，施行日 2024-06-05
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
-/

namespace LocalLaw.«上海市».«上海市无废城市建设条例»

/- 原文
第三十三条　固体废物应当尽可能循环利用。在技术和经济许可的范围内，固体废物可以再利用或者资源化利用的，应当再利用或者资源化利用；不能再利用或者资源化利用但可以进行热回收的，应当进行热回收；不能再利用、资源化利用或者热回收的，应当依照环境保护法律、法规的要求进行妥善处理。
固体废物的再利用和资源化利用应当安全、可靠，不得造成新的环境污染和安全风险。
-/

/- 第一款，技术和经济许可范围内的固体废物利用层级。可再利用或资源化利用时优先采用该层级；二者均不可行时，依热回收可行性确定热回收或依法处理。 -/
inductive WasteRoute where
  | materialUse
  | heatRecovery
  | lawfulDisposal
  deriving DecidableEq

def wasteRoute (reuse resourceUse heatRecovery : Bool) : WasteRoute :=
  if reuse || resourceUse then .materialUse
  else if heatRecovery then .heatRecovery
  else .lawfulDisposal

theorem materialUseTakesPrecedence (reuse resourceUse heatRecovery : Bool)
    (h : (reuse || resourceUse) = true) :
    wasteRoute reuse resourceUse heatRecovery = .materialUse := by
  simp [wasteRoute, h]

example : wasteRoute false true true = .materialUse := by decide
example : wasteRoute false false true = .heatRecovery := by decide
example : wasteRoute false false false = .lawfulDisposal := by decide

end LocalLaw.«上海市».«上海市无废城市建设条例»
