import Std

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
天津市人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-07-30
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
-/

namespace LocalLaw.«天津市».«天津市人民代表大会常务委员会联系市人民代表大会代表办法»

/- 原文
第十条　常务委员会应当建立健全常务委员会组成人员联系代表制度。
常务委员会组成人员每人重点联系三至六名基层代表，每年至少开展一次同代表面对面交流活动，听取代表的意见和建议，并做好代表意见和建议的反馈工作。
常务委员会组成人员应当通过走访、座谈、调研、信函、电话等方式，加强同代表的联系。
常务委员会办事机构、工作机构应当做好常务委员会组成人员联系代表的相关服务工作。
-/

/- 常委会组成人员每年联系代表的数量、面对面交流及反馈要求。重点联系三至六名基层代表，每年至少开展一次面对面交流，并做好意见建议反馈。 -/
def memberContactMeetsRequirements (representatives exchanges : Nat) (feedback : Bool) : Bool :=
  decide (3 ≤ representatives ∧ representatives ≤ 6 ∧ 1 ≤ exchanges) && feedback

theorem sevenRepresentativesExceedsRange (exchanges : Nat) (feedback : Bool) :
    memberContactMeetsRequirements 7 exchanges feedback = false := by
  simp [memberContactMeetsRequirements]

example : memberContactMeetsRequirements 3 1 true = true := by decide
example : memberContactMeetsRequirements 6 0 true = false := by decide
example : memberContactMeetsRequirements 6 1 false = false := by decide

end LocalLaw.«天津市».«天津市人民代表大会常务委员会联系市人民代表大会代表办法»
