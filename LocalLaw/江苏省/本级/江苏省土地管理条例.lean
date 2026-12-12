import Std

/- 《江苏省土地管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-01-15，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
-/

namespace LocalLaw.«江苏省».«本级».«江苏省土地管理条例»

/- 原文
第四十二条　征收农用地的土地补偿费、安置补助费标准由区片综合地价确定。
省人民政府制定并公布全省区片综合地价最低标准。设区的市、县（市、区）人民政府制定本行政区域区片综合地价的具体标准，报省人民政府批准。各设区的市、县（市、区）的区片综合地价，不得低于省人民政府规定的最低标准。
区片综合地价至少每三年调整或者重新公布一次，不得连续重新公布。
-/

/- 市、县（市、区）区片综合地价具体标准的最低限与批准要求。将同口径地价以自然数计量，核对具体标准是否达到省定最低标准并已由省人民政府批准。 -/
def localPriceMeetsConditions (localPrice provincialFloor : Nat)
    (provincialApproval : Bool) : Bool :=
  decide (provincialFloor ≤ localPrice) && provincialApproval

theorem approvedPriceAtProvincialFloorMeetsConditions (provincialFloor : Nat) :
    localPriceMeetsConditions provincialFloor provincialFloor true = true := by
  simp [localPriceMeetsConditions]

example : localPriceMeetsConditions 100 100 true = true := by decide
example : localPriceMeetsConditions 99 100 true = false := by decide
example : localPriceMeetsConditions 101 100 false = false := by decide

/- 原文
第五十八条　集体经营性建设用地出让、出租、作价出资（入股）等，应当经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，形成书面决议，并按照国家规定办理相关手续。
集体经营性建设用地出让、出租等，应当以招标、拍卖、挂牌或者协议等方式确定土地使用权人，双方应当签订书面合同，载明交易价格、土地界址、面积、动工期限、使用期限、土地用途、规划条件等内容。
-/

/- 集体经营性建设用地出让、出租及作价出资等的决定程序。以实际采用的表决方式和真实票数检查三分之二门槛，并核对是否形成书面决议、是否按国家规定办理手续。 -/
inductive CollectiveVote where
  | villageMeeting
  | villageRepresentatives
  deriving DecidableEq

def collectiveDecisionReady (_electorate : CollectiveVote) (yesVotes eligible : Nat)
    (writtenResolution nationalProcedures : Bool) : Bool :=
  decide (0 < eligible ∧ yesVotes ≤ eligible ∧ 2 * eligible ≤ 3 * yesVotes) &&
    writtenResolution && nationalProcedures

theorem exactlyTwoThirdsSufficesWithResolutionAndProcedures
    (electorate : CollectiveVote) (yesVotes eligible : Nat)
    (hPositive : 0 < eligible) (hCount : yesVotes ≤ eligible)
    (hThreshold : 2 * eligible = 3 * yesVotes) :
    collectiveDecisionReady electorate yesVotes eligible true true = true := by
  simp [collectiveDecisionReady, hPositive, hCount, hThreshold]

example : collectiveDecisionReady .villageRepresentatives 8 12 true true = true := by decide
example : collectiveDecisionReady .villageMeeting 7 12 true true = false := by decide
example : collectiveDecisionReady .villageMeeting 8 12 false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省土地管理条例»
