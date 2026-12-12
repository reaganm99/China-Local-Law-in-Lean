import Std

/- 《南京市大气污染防治条例》
南京市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
-/

namespace LocalLaw.«江苏省».«南京市».«南京市大气污染防治条例»

/- 原文
第十六条　新建、改建、扩建排放重点大气污染物的建设项目，建设单位应当在报批生态环境影响报告书、生态环境影响报告表前，按照规定向生态环境主管部门申请取得重点大气污染物排放总量指标。生态环境主管部门按照减量替代、总量控制的原则核定重点大气污染物排放总量指标。
通过减量替代获得重点大气污染物排放总量指标的建设项目，在替代的排放量未削减完成前，不得投入运行。
-/

/- 第二款。通过减量替代获得排放总量指标且替代排放量尚未削减完成时，不得投入运行 -/
def runningBar (obtainedThroughReplacement reductionCompleted : Bool) : Bool :=
  obtainedThroughReplacement && !reductionCompleted

theorem reductionCompletionLiftsRunningBar :
    runningBar true true = false := rfl

example : runningBar true false = true := rfl
example : runningBar false false = false := rfl

/- 原文
第五十八条　违反本条例第五十四条、第五十六条规定，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。
-/

/- 按日连续处罚的复查触发条件。违反第五十四条或第五十六条并已受罚款及责令改正，复查发现继续违法、拒不改正、拒绝复查或阻挠复查之一时，可以按日连续处罚 -/
def dailyPenaltyOption
    (coveredViolation fined orderedToCorrect continuesViolation refusesCorrection
      refusesInspection obstructsInspection : Bool) : Bool :=
  coveredViolation && fined && orderedToCorrect &&
    (continuesViolation || refusesCorrection || refusesInspection || obstructsInspection)

theorem obstructionTriggersDailyPenaltyOption (continues refuses rejects : Bool) :
    dailyPenaltyOption true true true continues refuses rejects true = true := by
  cases continues <;> cases refuses <;> cases rejects <;> rfl

example : dailyPenaltyOption true true true false false true false = true := rfl
example : dailyPenaltyOption true true false true false false true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市大气污染防治条例»
