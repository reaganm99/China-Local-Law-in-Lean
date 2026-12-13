import Std

/- 《荆州市养犬管理条例》
荆州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市养犬管理条例»

/- 原文
第九条　任何单位和个人有权对违法违规养犬行为进行劝阻，可以通过12345政务服务便民热线或者直接向有关部门投诉、举报。相关部门接到投诉、举报后应当及时处理，并对投诉人、举报人的相关信息予以保密。
-/

/- 相关部门接到投诉、举报后的义务。投诉与举报任一被接收即触发及时处理和信息保密义务。 -/
def handlingAndConfidentialityRequired (complaint report : Bool) : Bool :=
  complaint || report

theorem reportTriggersDuties (complaint : Bool) :
    handlingAndConfidentialityRequired complaint true = true := by
  cases complaint <;> decide

example : handlingAndConfidentialityRequired true false = true := by decide
example : handlingAndConfidentialityRequired false false = false := by decide

/- 原文
第三十二条　养犬人因违反本条例规定受到两次以上行政处罚或者未采取安全措施造成饲养犬只伤害他人的，对违法行为人五年内不予办理养犬登记。
-/

/- 五年内不予办理养犬登记的事由。计算因违反条例而受罚的次数，并考虑未采取安全措施致犬伤人的独立事由。 -/
def fiveYearRegistrationBar (penalties : Nat) (omittedPrecautions injuryResulted : Bool) : Bool :=
  decide (2 ≤ penalties) || (omittedPrecautions && injuryResulted)

theorem twoPenaltiesTriggerBar (omittedPrecautions injuryResulted : Bool) :
    fiveYearRegistrationBar 2 omittedPrecautions injuryResulted = true := rfl

example : fiveYearRegistrationBar 1 true true = true := by decide
example : fiveYearRegistrationBar 1 true false = false := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市养犬管理条例»
