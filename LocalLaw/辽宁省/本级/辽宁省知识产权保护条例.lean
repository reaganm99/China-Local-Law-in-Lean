import Std

/- 《辽宁省知识产权保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-07-28，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省知识产权保护条例»

/- 原文
第三十九条　知识产权领域的违法行为涉嫌犯罪的，知识产权主管部门或者管理部门应当将案件及时移送司法机关。
司法机关对发现的知识产权领域的违法行为，经审查，依法不需要追究刑事责任或者免予刑事处罚，但应当给予行政处罚的，应当及时将案件移送同级有关知识产权主管部门或者管理部门，有关知识产权主管部门或者管理部门应当依法作出处理。
-/

/- 知识产权行政机关的案件移送与处理。知识产权领域涉嫌犯罪案件应及时移送司法机关。经司法审查的逆向移送案件须依法不追究刑责或免予刑事处罚，且应给予行政处罚 -/
def referralToJudiciaryRequired (ipViolation suspectedCrime : Bool) : Bool :=
  ipViolation && suspectedCrime
def referralToPeerAdministrationRequired
    (reviewedIpViolation noCriminalLiability exemptionFromCriminalPunishment administrativePenalty : Bool) : Bool :=
  reviewedIpViolation && (noCriminalLiability || exemptionFromCriminalPunishment) && administrativePenalty
theorem noAdministrativeReferralWithoutPenalty (reviewed noLiability exempt : Bool) :
    referralToPeerAdministrationRequired reviewed noLiability exempt false = false := by
  cases reviewed <;> cases noLiability <;> cases exempt <;> decide
example : referralToJudiciaryRequired true true = true := by decide
example : referralToJudiciaryRequired true false = false := by decide
example : referralToPeerAdministrationRequired true false true true = true := by decide
example : referralToPeerAdministrationRequired true true false false = false := by decide

/- 原文
第四十一条　自然人、法人和非法人组织的下列知识产权失信信息应当纳入公共信用信息归集范围：
（一）在政府投资项目、政府采购和招标投标、政府资金扶持、表彰等活动中被认定侵犯他人知识产权；
（二）被处以知识产权行政处罚，但是依照简易程序作出的行政处罚除外；
（三）其他经具有法律效力的文书认定的应当纳入公共信用信息归集范围的知识产权失信违法信息。
-/

/- 知识产权失信信息归集。列举活动中的侵权认定、非简易程序作出的知识产权行政处罚、具有法律效力的文书认定应归集的信息分别触发归集 -/
def publicCreditCollectionRequired
    (infringementFoundInListedActivity ipAdministrativePenalty simplifiedProcedure effectiveInstrumentRequiresCollection : Bool) : Bool :=
  infringementFoundInListedActivity ||
    (ipAdministrativePenalty && !simplifiedProcedure) || effectiveInstrumentRequiresCollection
theorem simplifiedPenaltyLeavesOtherGrounds (listed instrument : Bool) :
    publicCreditCollectionRequired listed true true instrument = (listed || instrument) := by
  cases listed <;> cases instrument <;> decide
example : publicCreditCollectionRequired false true false false = true := by decide
example : publicCreditCollectionRequired false true true false = false := by decide
example : publicCreditCollectionRequired true true true false = true := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省知识产权保护条例»
