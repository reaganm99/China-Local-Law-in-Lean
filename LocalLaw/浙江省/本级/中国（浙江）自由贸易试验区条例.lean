import Std

/- 《中国（浙江）自由贸易试验区条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-03-18，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
-/

namespace LocalLaw.«浙江省».«本级».«中国（浙江）自由贸易试验区条例»

/- 原文
第七条　鼓励和支持自贸试验区就法律、法规未禁止的事项先行先试，对标国际国内先进经验和规则，探索改革创新。
改革创新出现失误，但是符合国家和省确定的改革方向，决策程序符合法律、法规规定，且勤勉尽责、未牟取私利，主动挽回损失、消除不良影响或者有效阻止危害结果发生的，对有关单位和个人不作负面评价，免除相关责任。
-/

/- 第二款改革创新失误的容错。符合改革方向和决策程序，且勤勉尽责、未牟取私利，并满足任一补救条件时，免除相关责任且不作负面评价。 -/
def protectedAfterError (aligned lawful diligent privateGain recovered mitigated prevented : Bool) : Bool :=
  aligned && lawful && diligent && !privateGain && (recovered || mitigated || prevented)

theorem privateGainBlocksProtection (a l d r m p : Bool) :
    protectedAfterError a l d true r m p = false := by
  simp [protectedAfterError]

example : protectedAfterError true true true false false false true = true := by decide
example : protectedAfterError true true true false false false false = false := by decide

/- 原文
第十一条　省、片区所在地设区的市人民政府根据自贸试验区建设的实际需要，依法向片区管理机构授予相关的省级、市级管理权限。
省、片区所在地设区的市人民政府及其有关部门应当根据自贸试验区建设的实际需要，将其管理权限委托片区管理机构或者相关管理部门行使，但法律、行政法规明确规定不能委托行使的除外。
片区管理机构可以根据自贸试验区建设的实际需要，提出授权或者委托事项清单，依照法定程序报有权机关批准后向社会公布。
-/

/- 第二款管理权限委托。根据建设实际需要委托管理权限，但法律或行政法规明确规定不得委托的除外。 -/
def delegationRequired (needed barredByLaw barredByAdministrativeRegulation : Bool) : Bool :=
  needed && !(barredByLaw || barredByAdministrativeRegulation)

theorem administrativeBarBlocksDelegation (needed barredByLaw : Bool) :
    delegationRequired needed barredByLaw true = false := by
  simp [delegationRequired]

example : delegationRequired true false false = true := by decide
example : delegationRequired true true false = false := by decide

end LocalLaw.«浙江省».«本级».«中国（浙江）自由贸易试验区条例»
