import Std

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5b96c128b4c016d712751092d4a
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国工会法》办法»

/- 原文
第十六条　工会主席、副主席应当依法履行职责，自觉接受职工群众的监督。三分之一以上会员认为主席、副主席不履行职责的，有权向会员（代表）大会提出罢免案，经会员（代表）大会表决通过并报上一级工会批准，依法予以罢免。
工会主席、副主席离任，应当按规定对其进行经济责任审计。
-/

/- 工会主席、副主席不履行职责时的会员提案和罢免程序。达到会员总数三分之一的会员认为主席或副主席不履行职责时，有权提案，罢免还须经会员或会员代表大会表决通过，并报上一级工会批准。 -/
def memberRecallProcedure
    (members allegingNonperformance : Nat) (assemblyPassed upperUnionApproved : Bool) : Bool :=
  decide (members ≤ 3 * allegingNonperformance) && assemblyPassed && upperUnionApproved

theorem belowOneThirdFailsRecallProcedure
    {members allegingNonperformance : Nat} (assemblyPassed upperUnionApproved : Bool)
    (below : 3 * allegingNonperformance < members) :
    memberRecallProcedure members allegingNonperformance assemblyPassed upperUnionApproved = false := by
  simp [memberRecallProcedure, Nat.not_le_of_lt below]

example : memberRecallProcedure 12 4 true true = true := by decide
example : memberRecallProcedure 12 3 true true = false := by decide
example : memberRecallProcedure 12 4 true false = false := by decide

/- 原文
第二十九条　企业、事业单位以及其他组织无正当理由拖延、少缴或者拒不拨缴工会经费的，基层工会、上级工会应当催缴；经催缴仍不缴纳的，可以向人民法院申请支付令或者依法提起诉讼。
-/

/- 用人组织无正当理由拖延、少缴或拒不拨缴工会经费后的司法救济。发生无正当理由的拖延、少缴或拒不拨缴时应催缴，催缴后仍不缴纳时可申请支付令或依法起诉。 -/
def unionFundsCourtRemedy
    (delayed underpaid refused justCause paymentDemanded stillUnpaid : Bool) : Bool :=
  (delayed || underpaid || refused) && !justCause && paymentDemanded && stillUnpaid

theorem unionFundsCourtRemedyRequiresDemand
    (delayed underpaid refused justCause stillUnpaid : Bool) :
    unionFundsCourtRemedy delayed underpaid refused justCause false stillUnpaid = false := by
  simp [unionFundsCourtRemedy]

example : unionFundsCourtRemedy false true false false true true = true := by decide
example : unionFundsCourtRemedy false true false false false true = false := by decide
example : unionFundsCourtRemedy false true false true true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国工会法》办法»
