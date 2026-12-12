import Std

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
国家库镜像公布日 2020-10-29，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
州级代表性传承人每人每年传承经费补助不低于省级代表性传承人补助经费的 60%。仅核对该项比例。
-/

namespace LocalLaw.«云南省».«怒江傈僳族自治州».«传承经费补助比例»

/- 原文 · 第三十七条（全文）
第三十七条　州、县（市）人民政府要履行非物质文化遗产代表性项目和代表性传承人的保护和管理职责。
州人民政府应当补助州级非物质文化遗产代表性项目的代表性传承人传承经费每人每年不低于省级代表性传承人补助经费的60%。对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。
县（市）级代表性传承人的传承补助标准由本级人民政府参照执行。
非物质文化遗产代表性项目的代表性传承人因年老、疾病等而丧失传承能力，难以履行传承义务者，经文化行政主管部门核实后，重新认定该项目的代表性传承人，原代表性传承人继续保留有关待遇。
-/

/-- reference 为省级补助金额。不对资格、经费核定方法或生活补助作判断。 -/
def meetsShare (reference paid : Nat) : Prop := reference * 60 ≤ paid * 100

theorem minimum_rounded_up (reference paid : Nat) :
    meetsShare reference paid ↔ (reference * 60 + 99) / 100 ≤ paid := by
  unfold meetsShare
  omega

example : meetsShare 100 60 := by unfold meetsShare; decide
example : ¬ meetsShare 101 60 := by unfold meetsShare; decide
example : meetsShare 101 61 := by unfold meetsShare; decide

end LocalLaw.«云南省».«怒江傈僳族自治州».«传承经费补助比例»
