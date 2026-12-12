import Std

/-!
《福州市城市养犬管理条例》 · 2023年8月29日通过，2023年9月22日福建省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
对照文本 https://rd.fuzhou.gov.cn/fzdfxfg/202311/t20231110_4714902.htm

第18条第一款　养犬登记证或犬牌遗失后，应在十五日内向原登记机关申请补发。

适用于养犬登记证或犬牌已遗失且已提出补发申请的情形。输入为依法计得的日数，以及申请是否向原登记机关提出。
-/

namespace LocalLaw.«福建省».«福州市».«城市养犬»

/- 原文 · 第十八条（全文）
第十八条　养犬登记证或者犬牌遗失的，养犬人应当自遗失之日起十五日内向原登记机关申请补发。
禁止伪造、变造、涂改、冒用、转让、买卖养犬登记证、犬牌、犬只身份识别信息、犬只狂犬病免疫证明。
-/
def timelyReplacement (days : Nat) (originalAuthority : Bool) : Prop :=
  days ≤ 15 ∧ originalAuthority = true

theorem late_replacement_application (days : Nat) (originalAuthority : Bool)
    (late : 15 < days) : ¬ timelyReplacement days originalAuthority := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyReplacement 15 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 16 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 15 false := by unfold timelyReplacement; decide

end LocalLaw.«福建省».«福州市».«城市养犬»
