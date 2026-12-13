import Std

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市乌梁素海流域生态保护条例»

/- 原文
第三十八条　流域内实行重点污染物排放总量控制制度。除国家确定的重点污染物外，对自治区人民政府确定的其他重点污染物排放实行总量控制。
-/

/- 重点污染物排放总量控制。流域内国家或自治区人民政府确定的重点污染物排放纳入总量控制 -/
def subjectToTotalControl (inBasin nationalDesignation regionalDesignation : Bool) : Bool :=
  inBasin && (nationalDesignation || regionalDesignation)

theorem regionalDesignation_sufficesInBasin :
    subjectToTotalControl true false true = true := by decide

example : subjectToTotalControl true true false = true := by decide
example : subjectToTotalControl true false false = false := by decide
example : subjectToTotalControl false true true = false := by decide

/- 原文
第五十四条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 既有处罚规定适用。违反条例的行为已有法律法规具体处罚规定时，从该规定 -/
def usesExistingPenalty (violatesOrdinance hasSpecificPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificPenalty

theorem usesExistingPenalty_iff (violatesOrdinance hasSpecificPenalty : Bool) :
    usesExistingPenalty violatesOrdinance hasSpecificPenalty = true ↔
      violatesOrdinance = true ∧ hasSpecificPenalty = true := by
  cases violatesOrdinance <;> cases hasSpecificPenalty <;> decide

example : usesExistingPenalty true true = true := by decide
example : usesExistingPenalty true false = false := by decide
example : usesExistingPenalty false true = false := by decide

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市乌梁素海流域生态保护条例»
