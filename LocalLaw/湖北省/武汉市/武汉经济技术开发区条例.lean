import Std

/- 《武汉经济技术开发区条例》
武汉市人民代表大会常务委员会 · 索引公布日 2021-02-25，施行日 2021-02-25
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉经济技术开发区条例»

/- 原文
第二条　  武汉经济技术开发区（以下简称开发区）经中华人民共和国国务院批准设立，位于武汉市蔡甸区东南部的沌口、郭徐岭一带。
-/

/- 设立批准与地理范围。国务院批准设立，位于武汉蔡甸区东南部的沌口、郭徐岭一带 -/
inductive Approver2 where
  | stateCouncil | localGovernment
def matchesEstablishment2 : Approver2 → Bool → Bool
  | .stateCouncil, correctArea => correctArea
  | .localGovernment, _ => false
theorem districtApprovalDoesNotMatch (correctArea : Bool) :
    matchesEstablishment2 .localGovernment correctArea = false := rfl
example : matchesEstablishment2 .stateCouncil true = true := rfl
example : matchesEstablishment2 .stateCouncil false = false := rfl

/- 原文
第五条　  开发区为投资者提供良好的投资环境，不断完善供水、供电、供热、供煤气、排水、通信、道路、仓储、运输、生活服务等基础设施和服务设施。
-/

/- 投资环境及设施范围。开发区持续完善面向投资者的基础和服务设施 -/
def infrastructure5 : List String :=
  ["供水", "供电", "供热", "供煤气", "排水", "通信", "道路", "仓储", "运输"]
def serviceFacilities5 : List String := ["生活服务"]
def enumeratedFacility5 (name : String) : Bool :=
  infrastructure5.contains name || serviceFacilities5.contains name
theorem infrastructureAndServicesCovered :
    enumeratedFacility5 "供水" = true ∧ enumeratedFacility5 "生活服务" = true := by decide
example : enumeratedFacility5 "仓储" = true := by decide
example : enumeratedFacility5 "企业股权" = false := by decide

/- 原文
第二十四条　  对开发区内生产性外商投资企业，减按15％的税率缴纳企业所得税。其中经营期在10年以上的，从开始获利年度起，第一年和第二年免缴企业所得税，第三年至第五年减半缴纳企业所得税。
生产性外商投资企业按前款规定减免企业所得税期满后，凡当年企业出口产品产值达到当年企业产品产值70％以上的，减按10％的税率缴纳企业所得税；属于先进技术企业，可延长3年减按10％的税率缴纳企业所得税。
-/

/- 生产性外商投资企业的档案税率。基准15%，经营期至少十年的从首个获利年度起前两年免税、第三至五年减半，减免期满后适用出口或先进技术条件 -/
def rateBps24 (productive : Bool) (termYears profitYear exportValue totalValue advancedExtensionYear : Nat)
    (reliefExpired advanced : Bool) : Option Nat :=
  if !productive then none
  else if termYears ≥ 10 ∧ profitYear ≥ 1 ∧ profitYear ≤ 2 then some 0
  else if termYears ≥ 10 ∧ profitYear ≥ 3 ∧ profitYear ≤ 5 then some 750
  else if reliefExpired &&
      (decide (totalValue > 0 ∧ 100 * exportValue ≥ 70 * totalValue) ||
       (advanced && decide (advancedExtensionYear ≥ 1 ∧ advancedExtensionYear ≤ 3)))
    then some 1000
  else some 1500
theorem firstProfitYearExempt (term exports total extension : Nat) (expired advanced : Bool)
    (h : term ≥ 10) :
    rateBps24 true term 1 exports total extension expired advanced = some 0 := by
  simp [rateBps24, h]
example : rateBps24 true 10 6 70 100 0 true false = some 1000 := by decide
example : rateBps24 true 9 1 0 100 0 false false = some 1500 := by decide

/- 原文
第二十七条　  外国投资者在中国境内未设立机构、场所，而有来源于开发区内的利润、租金、特许权使用费和其他所得，或者虽设立机构、场所，但上述所得与其机构、场所没有实际联系的，除依法免征所得税的以外，均减按10％的税率缴纳所得税，其中提供资金、设备的条件优惠，或者转让的技术先进，经武汉市人民政府批准，可以给予更多的减免所得税优惠。
-/

/- 开发区来源的外国投资者所得。无境内机构场所或所得与其无实际联系者，除依法免征外按10%，符合特定条件并获市政府批准可更多减免 -/
inductive TaxTreatment27 where
  | outsideArticle | statutoryExemption | rateTen | additionalReliefPossible
  deriving DecidableEq
def treatment27 (zoneSource domesticSite actualConnection statutoryExemption
    favorableCapital favorableEquipment advancedTransfer cityApproval : Bool) : TaxTreatment27 :=
  if !zoneSource || (domesticSite && actualConnection) then .outsideArticle
  else if statutoryExemption then .statutoryExemption
  else if cityApproval && (favorableCapital || favorableEquipment || advancedTransfer)
    then .additionalReliefPossible
  else .rateTen
theorem connectedDomesticSiteExcluded :
    treatment27 true true true false true true true true = .outsideArticle := rfl
example : treatment27 true false false false true false false true = .additionalReliefPossible := rfl
example : treatment27 true false false false true false false false = .rateTen := rfl

/- 原文
第二十八条　  开发区内的外商投资企业的外国投资者从企业分得的利润汇出境外，免征所得税。
-/

/- 利润汇出境外的所得税待遇。开发区内外商投资企业的外国投资者，将从企业分得的利润汇出境外时免征所得税 -/
def exemption28 (zoneEnterprise foreignInvestor distributedProfit outbound : Bool) : Bool :=
  zoneEnterprise && foreignInvestor && distributedProfit && outbound
theorem outboundRemittanceRequired : exemption28 true true true false = false := rfl
example : exemption28 true true true true = true := rfl
example : exemption28 true false true true = false := rfl

/- 原文
第三十五条　  对外商出入境简化手续，给予方便。对企业经常出入境的中方商务人员出入境可按有关规定简化审批手续，实行一次审批一年内多次有效办法。
-/

/- 出入境手续便利。外商享受手续便利；企业经常出入境的中方商务人员可按有关规定实行一次审批一年内多次有效 -/
-- 分别核对外商身份、出入境事项和简化手续的办理记录。
def foreignConvenience35 (foreignBusinessperson borderFormalities simplified : Bool) : Bool :=
  foreignBusinessperson && borderFormalities && simplified

example : foreignConvenience35 true true true = true := rfl
example : foreignConvenience35 true false true = false := rfl
example : foreignConvenience35 true true false = false := rfl

-- 仅在一次审批已经作出并选用该办法时，核对资格与时间范围。
-- elapsedDays 从审批当日起算。periodDays 是按适用历法另核的一年实际天数，测试所用天数不作通用约定。
def repeatedApproval35 (enterpriseChineseBusinessStaff frequent allowedByRules : Bool)
    (elapsedDays periodDays : Nat) : Bool :=
  enterpriseChineseBusinessStaff && frequent && allowedByRules && decide (elapsedDays < periodDays)
theorem frequentTravelRequired (elapsed period : Nat) :
    repeatedApproval35 true false true elapsed period = false := rfl
example : repeatedApproval35 true true true 100 365 = true := by decide
example : repeatedApproval35 true true true 365 365 = false := by decide

/- 原文
第三十七条　  在开发区投资的企业，同时依法享受国家和湖北省、武汉市规定的其他优惠待遇。
-/

/- 其他优惠待遇的适用。开发区投资企业同时依法享受国家、湖北省、武汉市规定的其他优惠 -/
inductive Government37 where
  | national | hubei | wuhan | other
def otherPreference37 (zoneInvestor eligible : Bool) : Government37 → Bool
  | .other => false
  | _ => zoneInvestor && eligible
theorem provincialPreferenceAvailable : otherPreference37 true true .hubei = true := rfl
example : otherPreference37 true true .national = true := rfl
example : otherPreference37 true false .wuhan = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉经济技术开发区条例»
