import Std

/- 《宁波市科学技术普及条例》
宁波市人民代表大会常务委员会 · 索引公布日 2018-12-19，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市科学技术普及条例»

/- 原文
第十四条　对纳入名录的市科普教育基地，市科学技术协会应当设置统一标志，并会同市科学技术、教育等部门组织有关专家每两年一次进行评估。
经评估后发现科普教育基地不再符合本条例第十三条第一款规定条件的，由市科学技术协会将其从名录中删除并撤除相关标志后，向社会公布。
-/

/- 名录基地的周期评估与不合条件后的处置。对纳入名录的市科普教育基地每两年评估一次，经评估发现不再符合条件的，删除名录记录并撤除标志后向社会公布 -/
def biennialEvaluationTriggered (listed : Bool) (elapsedYears : Nat) : Bool :=
  listed && decide (2 ≤ elapsedYears)

def readyToAnnounceRemoval
    (listedBeforeEvaluation failedEvaluation removedFromList signRemoved : Bool) : Bool :=
  listedBeforeEvaluation && failedEvaluation && removedFromList && signRemoved

theorem removalAloneInsufficient (listed failed : Bool) :
    readyToAnnounceRemoval listed failed true false = false := by
  simp [readyToAnnounceRemoval]

example : biennialEvaluationTriggered true 2 = true := by decide
example : biennialEvaluationTriggered true 1 = false := by decide
example : readyToAnnounceRemoval true true true true = true := by decide
example : readyToAnnounceRemoval true true true false = false := by decide

/- 原文
第十八条　每年5月的第三周为宁波科技活动周，每年9月的第三周为宁波科普宣传周。
科普场馆、科普教育基地应当在宁波科技活动周、宁波科普宣传周期间向公众免费或者优惠开放。
科学技术主管部门、科学技术协会应当在宁波科技活动周、宁波科普宣传周期间会同相关部门和单位，组织开展各项公益性、普惠性主题科普活动。
-/

/- 科技活动周和科普宣传周期间的开放。每年五月第三周和九月第三周，科普场馆与科普教育基地应免费或优惠向公众开放 -/
def designatedScienceWeek (month week : Nat) : Bool :=
  decide ((month = 5 ∨ month = 9) ∧ week = 3)

def meetsScienceWeekOpening
    (coveredVenue : Bool) (month week : Nat) (openToPublic free discounted : Bool) : Bool :=
  coveredVenue && designatedScienceWeek month week && openToPublic && (free || discounted)

theorem discountedOpeningInDesignatedWeek (month week : Nat) (free : Bool)
    (scheduled : designatedScienceWeek month week = true) :
    meetsScienceWeekOpening true month week true free true = true := by
  simp [meetsScienceWeekOpening, scheduled]

example : meetsScienceWeekOpening true 5 3 true false true = true := by decide
example : meetsScienceWeekOpening true 9 3 true false false = false := by decide
example : meetsScienceWeekOpening true 9 3 false true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市科学技术普及条例»
