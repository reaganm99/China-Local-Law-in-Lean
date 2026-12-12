import Std

/- 《新疆维吾尔自治区地质环境保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-07-29
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区地质环境保护条例»

/- 原文
第八条　任何单位和个人对破坏地质环境的违法行为，有权向县级以上人民政府自然资源主管部门和其他有关部门举报，接到举报的部门应当及时依法处理。
-/

/- 第八条第二分句，举报受理后的处理。有关部门接到举报后，及时处理与依法处理两项要求同时适用。 -/
def reportHandlingCompliant (timely lawful : Bool) : Bool :=
  timely && lawful

theorem timely_but_unlawful_insufficient :
    reportHandlingCompliant true false = false := rfl

example : reportHandlingCompliant true true = true := rfl
example : reportHandlingCompliant false true = false := rfl

/- 原文
第二十条　采矿权人应当按年度提取矿区生态修复费用，专门用于矿区生态修复。矿区生态修复费用计入成本，除法律另有规定外，矿区生态修复费用不得被查封、冻结或者划拨。
-/

/- 第二十条，矿区生态修复费用的专用与财产处分限制。年度提取、专款专用、计入成本分别核对；查封、冻结或划拨须有法律另行规定方可通过本条的限制检查。 -/
def restorationFundsCompliant
    (annualExtraction exclusiveUse includedInCost legalException : Bool)
    (seized frozen transferred : Bool) : Bool :=
  annualExtraction && exclusiveUse && includedInCost &&
    (legalException || !(seized || frozen || transferred))

theorem freeze_without_exception_fails :
    restorationFundsCompliant true true true false false true false = false := rfl

example : restorationFundsCompliant true true true false false false false = true := rfl
example : restorationFundsCompliant true true true true false true false = true := rfl
example : restorationFundsCompliant true false true true false true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区地质环境保护条例»
