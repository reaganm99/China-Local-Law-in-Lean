import Std

/- 《广西壮族自治区个体工商户条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区个体工商户条例»

/- 原文
第十条　个体工商户的生产经营权益受法律保护，禁止任何组织和个人向个体工商户摊派。
个体工商户有权拒绝不出具财政部门统一印（监）制票据的收费和罚款，并向有关行政主管部门举报。
-/

/- 不出具指定票据的收费和罚款。个体工商户可拒绝没有财政部门统一印（监）制票据的收费或罚款，并向有关行政主管部门举报。 -/
def mayRefuseAndReport (fee fine uniformReceipt : Bool) : Bool :=
  (fee || fine) && !uniformReceipt

theorem mayRefuseAndReport_of_undocumentedCharge (fee fine uniformReceipt : Bool)
    (charge : fee = true ∨ fine = true) (receiptMissing : uniformReceipt = false) :
    mayRefuseAndReport fee fine uniformReceipt = true := by
  rcases charge with h | h
  · simp [mayRefuseAndReport, h, receiptMissing]
  · simp [mayRefuseAndReport, h, receiptMissing]

example : mayRefuseAndReport false true false = true := by decide
example : mayRefuseAndReport true false true = false := by decide

/- 原文
第十四条　个体工商户应当与其雇请的员工、招收的学徒依法签订书面劳动合同，缴纳社会保险费。不得向员工、学徒收取押金和扣押居民身份证等有效证件，不得以其他非法方式强制保持或者解除劳动关系。
-/

/- 雇员和学徒的劳动合同及社会保险。个体工商户应依法与雇请的员工、招收的学徒签订书面劳动合同并缴纳社会保险费。 -/
def laborObligationsMet (employee apprentice writtenContract insurancePaid : Bool) : Bool :=
  !(employee || apprentice) || (writtenContract && insurancePaid)

theorem laborObligations_requireBoth (employee apprentice writtenContract insurancePaid : Bool)
    (covered : employee = true ∨ apprentice = true) :
    laborObligationsMet employee apprentice writtenContract insurancePaid = true ↔
      writtenContract = true ∧ insurancePaid = true := by
  rcases covered with h | h
  · simp [laborObligationsMet, h]
  · simp [laborObligationsMet, h]

example : laborObligationsMet false true true true = true := by decide
example : laborObligationsMet true false true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区个体工商户条例»
