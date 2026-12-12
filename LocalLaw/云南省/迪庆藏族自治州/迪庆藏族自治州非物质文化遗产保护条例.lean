import Std

/- 《迪庆藏族自治州非物质文化遗产保护条例》
国家库镜像公布日 2023-08-09，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
本级代表性传承人每人每年传承经费补助不低于上一级代表性传承人补助经费的 50%。仅核对该项比例。
-/

namespace LocalLaw.«云南省».«迪庆藏族自治州».«传承经费补助比例»

/- 原文 · 第三十三条（全文）
第三十三条　自治州、县（市）人民政府补助本级代表性传承人传承经费应当每人每年不低于上一级代表性传承人补助经费的50%；对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。
-/

/-- reference 为上一级补助金额。不对资格、经费核定方法或生活补助作判断。 -/
def meetsShare (reference paid : Nat) : Prop := reference * 50 ≤ paid * 100

theorem minimum_rounded_up (reference paid : Nat) :
    meetsShare reference paid ↔ (reference * 50 + 99) / 100 ≤ paid := by
  unfold meetsShare
  omega

example : meetsShare 100 50 := by unfold meetsShare; decide
example : ¬ meetsShare 101 50 := by unfold meetsShare; decide
example : meetsShare 101 51 := by unfold meetsShare; decide

end LocalLaw.«云南省».«迪庆藏族自治州».«传承经费补助比例»
