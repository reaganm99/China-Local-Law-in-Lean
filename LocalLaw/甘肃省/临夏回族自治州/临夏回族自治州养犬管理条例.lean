import Std

/- 《临夏回族自治州养犬管理条例》
临夏回族自治州人民代表大会常务委员会 · 索引公布日 2021-01-19，施行日 2021-01-19
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州养犬管理条例»

/- 原文
第二十条　公安部门收到单位、个人养犬申请，经审查符合条件的应当在两个工作日内予以办理。需要进一步核实或者有其他特殊情况的，可以延长至五个工作日内办理登记手续，并向养犬人说明理由。
公安部门应当准予登记的，发放养犬登记证；对不予登记的，书面说明理由，并告知申请人十日内将犬只依法自行处置或者送到犬只收容留检场所。申请人应当在十日内，将处置结果反馈至公安部门。
-/

/- 公安部门审查符合条件的养犬申请。通常两个工作日内办理，需核实或其他特殊情况可延至五个工作日并说明理由 -/
def timelyProcessing
    (workingDays : Nat) (needsVerification specialCase explanationGiven : Bool) : Bool :=
  decide (workingDays ≤ 2) ||
    ((needsVerification || specialCase) && explanationGiven && decide (workingDays ≤ 5))

theorem explainedExtensionAllowsFifthDay (specialCase : Bool) :
    timelyProcessing 5 true specialCase true = true := by cases specialCase <;> decide

example : timelyProcessing 2 false false false = true := by decide
example : timelyProcessing 5 true false false = false := by decide
example : timelyProcessing 6 true false true = false := by decide

/- 原文
第四十五条　对违反本条例规定，被处罚三次以上仍不改正的，收容犬只。
-/

/- 违反条例且已受处罚的养犬人。受处罚三次以上仍不改正的收容犬只 -/
def shelterRequired (penalties : Nat) (corrected : Bool) : Bool :=
  decide (3 ≤ penalties) && !corrected

theorem thirdPenaltyTriggersShelter : shelterRequired 3 false = true := by decide

example : shelterRequired 3 false = true := by decide
example : shelterRequired 2 false = false := by decide
example : shelterRequired 4 true = false := by decide

end LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州养犬管理条例»
