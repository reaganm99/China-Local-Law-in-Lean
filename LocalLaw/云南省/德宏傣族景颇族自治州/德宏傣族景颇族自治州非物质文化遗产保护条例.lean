import Std

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
国家库镜像公布日 2022-04-02，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
本级代表性传承人每人每年传承经费补助不低于上一级代表性传承人补助经费的 50%。仅核对该项比例。
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«传承经费补助比例»

/- 原文 · 第三十条（全文）
第三十条　自治州、县（市）人民政府应当补助本级非物质文化遗产代表性传承人传承经费每人每年不低于上一级代表性传承人补助经费的50%；对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。
非物质文化遗产代表性传承人因年老、疾病等丧失传承能力，难以履行传承义务者，经文化和旅游行政主管部门核实后，继续保留相关待遇。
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

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«传承经费补助比例»
