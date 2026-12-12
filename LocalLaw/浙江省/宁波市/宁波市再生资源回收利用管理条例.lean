import Std

/- 《宁波市再生资源回收利用管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2022-03-29，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市再生资源回收利用管理条例»

/- 原文
第十九条　再生资源回收经营者不得回收下列物品：
（一）公安机关通报寻查的赃物；
（二）有赃物嫌疑的物品；
（三）无合法来源证明的废旧市政公用设施、电力、电信、消防等专用物品；
（四）法律、法规规定禁止回收的其他物品。
再生资源回收经营者发现交售前款规定禁止回收物品的，应当立即向公安机关报告。
-/

/- 禁止回收及报告。将前款四类禁止回收事由建模为析取，交售被发现时触发立即报告义务 -/
def recoveryProhibited (listedStolen suspectedStolen specialItem lawfulSource otherBan : Bool) : Bool :=
  listedStolen || suspectedStolen || (specialItem && !lawfulSource) || otherBan

def immediateReport (offerDiscovered listedStolen suspectedStolen specialItem lawfulSource otherBan : Bool) : Bool :=
  offerDiscovered && recoveryProhibited listedStolen suspectedStolen specialItem lawfulSource otherBan

theorem suspectedStolenOfferRequiresReport (listedStolen specialItem lawfulSource otherBan : Bool) :
    immediateReport true listedStolen true specialItem lawfulSource otherBan = true := by
  cases listedStolen <;> rfl

example : immediateReport true false false true false false = true := by decide
example : immediateReport true false false true true false = false := by decide
example : immediateReport false true false false false false = false := by decide

/- 原文
第三十六条　违反本条例规定受到行政处罚，依照公共信用信息管理相关规定属于不良信息的，应当记入有关个人、单位信用档案。
-/

/- 信用档案记载。将因违反本条例受行政处罚及属于公共信用不良信息作为本条的共同触发条件 -/
def creditFilingRequired (penaltyForViolation adverseCreditInformation : Bool) : Bool :=
  penaltyForViolation && adverseCreditInformation

theorem qualifyingPenaltyRequiresCreditFiling
    (penaltyForViolation adverseCreditInformation : Bool)
    (hPenalty : penaltyForViolation = true) (hAdverse : adverseCreditInformation = true) :
    creditFilingRequired penaltyForViolation adverseCreditInformation = true := by
  simp [creditFilingRequired, hPenalty, hAdverse]

example : creditFilingRequired true true = true := by decide
example : creditFilingRequired true false = false := by decide
example : creditFilingRequired false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市再生资源回收利用管理条例»
