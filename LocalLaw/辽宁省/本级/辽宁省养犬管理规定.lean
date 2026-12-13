import Std

/- 《辽宁省养犬管理规定》
辽宁省人民代表大会常务委员会 · 索引公布日 2014-05-30，施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省养犬管理规定»

/- 原文
第十一条　公安派出所应当对符合条件的犬只，准予登记，并发放《养犬登记证》和犬牌；对不符合条件的，不予登记并书面说明理由。《养犬登记证》和犬牌的样式，由省公安机关统一制定。
各市可以根据实际情况对符合办证条件的犬只植入电子标识。
-/

/- 养犬登记的处理。符合条件时准予登记并发证及犬牌，不符合时不予登记并书面说明理由。 -/
def registrationHandled (eligible approved certificate tag writtenReasons : Bool) : Bool :=
  if eligible then approved && certificate && tag
  else !approved && !certificate && !tag && writtenReasons

theorem ineligibleCannotReceiveCertificate (approved tag writtenReasons : Bool) :
    registrationHandled false approved true tag writtenReasons = false := by
  simp [registrationHandled]

example : registrationHandled true true true true false = true := by decide
example : registrationHandled false false false false false = false := by decide

/- 原文
第二十四条　在市、县人民政府确定的禁止遛犬的公共场所内遛犬的，或者在禁止遛犬的时间内遛犬的，由公安机关责令改正，拒不改正的，处200元罚款；处罚满三次的，强制收容犬只并吊销《养犬登记证》。
-/

/- 禁止遛犬场所或时段的处罚升级。对在禁止场所或时段遛犬且拒不改正的行为处二百元罚款；处罚满三次的，强制收容并吊销登记证。 -/
def walkingFine (prohibitedPlace prohibitedTime refusedCorrection : Bool) : Nat :=
  if (prohibitedPlace || prohibitedTime) && refusedCorrection then 200 else 0

def impoundAndRevoke (penalties : Nat) : Bool := decide (3 ≤ penalties)

theorem thirdPenaltyTriggersEscalation (penalties : Nat) (enough : 3 ≤ penalties) :
    impoundAndRevoke penalties = true := by
  simp [impoundAndRevoke, enough]

example : walkingFine false true true = 200 ∧ impoundAndRevoke 3 = true := by decide
example : walkingFine true false false = 0 ∧ impoundAndRevoke 2 = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省养犬管理规定»
