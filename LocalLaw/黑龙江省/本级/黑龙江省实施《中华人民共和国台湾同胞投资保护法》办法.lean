import Std

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d259ab11bc
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法»

/- 原文
第十条　对台湾同胞投资企业采取下列保障措施:\
（一）合资、合作的生产型企业所需配套资金，以企业自筹为主，确有困难的，由地方人民政府和有关部门协助筹措;\
（二）企业所需的银行贷款，经开户行审核同意后优先给予解决;\
（三）企业生产经营所需的水、电、热、气和省内运输、通讯等，有关部门应当优先安排;\
（四）企业属于本省鼓励投资的项目，外汇平衡有困难的，经有关部门批准，可以采取综合补偿的办法解决。\
-/

/- 本条第四项所述的台胞投资企业外汇平衡。本省鼓励投资项目出现外汇平衡困难且经有关部门批准时，可采用综合补偿。 -/
def allowsCompensatorySettlement
    (encouragedInProvince foreignExchangeDifficulty departmentApproved : Bool) : Bool :=
  encouragedInProvince && foreignExchangeDifficulty && departmentApproved

theorem compensatorySettlementWithApproval
    (encouragedInProvince foreignExchangeDifficulty departmentApproved : Bool)
    (encouraged : encouragedInProvince = true)
    (difficulty : foreignExchangeDifficulty = true)
    (approved : departmentApproved = true) :
    allowsCompensatorySettlement encouragedInProvince foreignExchangeDifficulty departmentApproved = true := by
  simp [allowsCompensatorySettlement, encouraged, difficulty, approved]

example : allowsCompensatorySettlement true true true = true := by decide
example : allowsCompensatorySettlement true true false = false := by decide
example : allowsCompensatorySettlement false true true = false := by decide

/- 原文
第十二条　台湾同胞投资者在本省省辖市区每投资十万美元的，或者在本省县级市、县城和乡镇每投资五万美元的，可以将其在农村的亲属一人转到企业所在城镇落户，但最多不得超过六人。落户时免收城市社会事业设施增容费。\
-/

/- 台湾同胞投资者将农村亲属迁至企业所在城镇落户的人数上限，金额按整美元计。省辖市区每十万美元对应一人，县级市、县城和乡镇每五万美元对应一人，两类地点均以六人为上限。 -/
def settlementQuota (inProvincialCityDistrict : Bool) (investedUSD : Nat) : Nat :=
  min (investedUSD / (if inProvincialCityDistrict then 100000 else 50000)) 6

theorem settlementQuotaAtMostSix (inProvincialCityDistrict : Bool) (investedUSD : Nat) :
    settlementQuota inProvincialCityDistrict investedUSD ≤ 6 := by
  unfold settlementQuota
  exact Nat.min_le_right _ _

example : settlementQuota true 99999 = 0 := by decide
example : settlementQuota true 100000 = 1 := by decide
example : settlementQuota false 50000 = 1 := by decide
example : settlementQuota false 350000 = 6 := by decide

/- 原文
第二十一条　本省各级对外贸易经济合作主管部门会同同级台湾事务主管部门，负责受理台湾同胞投资者的投拆、依法保护其合法权益。\
有关部门接到投拆后应当及时调查，并在三十日内将处理答复投诉人。\
-/

/- 有关部门接到台湾同胞投资者投诉后的处理答复时限。以接到投诉后经过的日数计算，第三十日仍在答复期限内。 -/
def complaintReplyWithinDeadline (elapsedDaysFromReceipt : Nat) : Bool :=
  decide (elapsedDaysFromReceipt ≤ 30)

theorem complaintReplyDeadlineBoundary :
    complaintReplyWithinDeadline 30 = true ∧ complaintReplyWithinDeadline 31 = false := by
  decide

example : complaintReplyWithinDeadline 29 = true := by decide
example : complaintReplyWithinDeadline 45 = false := by decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法»
