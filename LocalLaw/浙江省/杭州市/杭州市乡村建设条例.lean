import Std

/- 《杭州市乡村建设条例》
杭州市人民代表大会常务委员会 · 索引公布日 2023-06-02，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市乡村建设条例»

/- 原文
第二十条　乡镇人民政府应当采取措施推进农村公共厕所和户内厕所改造，在污水管网覆盖的地区应当建设下水道式水冲厕所，在污水管网尚未覆盖的地区应当设置生态厕所；推进农村厕所改造与生活污水处理的有效衔接，实现农村厕所污物无害化处理和资源化利用。
-/

/- 农村厕所改造中的选型。按污水管网覆盖情况区分下水道式水冲厕所和生态厕所 -/
inductive RuralToilet where
  | sewerFlush | ecological
  deriving DecidableEq

def requiredRuralToilet (sewerNetworkCoversArea : Bool) : RuralToilet :=
  if sewerNetworkCoversArea then .sewerFlush else .ecological

theorem coverageDeterminesRequiredToilet :
    requiredRuralToilet false = .ecological ∧ requiredRuralToilet true = .sewerFlush :=
  ⟨rfl, rfl⟩

example : requiredRuralToilet true = .sewerFlush := rfl
example : requiredRuralToilet false ≠ .sewerFlush := by decide

/- 原文
第三十一条　建房村民应当与建筑施工企业或者乡村建设工匠订立施工合同，明确双方的权利、义务，约定农村住房保修期限和保修责任；法律、法规对保修期限和保修责任另有规定的，从其规定。
鼓励建筑施工企业、乡村建设工匠投保农村住房质量保险，由保险公司按照约定承担农村住房质量保修责任。建筑施工企业、乡村建设工匠投保农村住房质量保险的，可以不约定农房质量保修金。
-/

/- 第二款的质量保修金。在投保农房质量保险时，本款允许不约定质量保修金 -/
def secondParagraphDepositOption (qualityInsurance depositAgreed : Bool) : Bool :=
  qualityInsurance || depositAgreed

theorem housingInsuranceAllowsOmittingDeposit (depositAgreed : Bool) :
    secondParagraphDepositOption true depositAgreed = true := rfl

example : secondParagraphDepositOption true false = true := rfl
example : secondParagraphDepositOption false false = false := rfl
example : secondParagraphDepositOption false true = true := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市乡村建设条例»


/- 《杭州市乡村建设条例》
杭州市人民代表大会常务委员会 · 索引公布日 2023-06-02，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市乡村建设条例».Extra28

/- 原文
第二十八条　农村住房建设用地计划指标在年度土地利用计划中单列安排，专项保障农村住房建设用地。
-/

/- 年度住房建设用地指标单列。农村住房建设用地指标在年度土地利用计划单列，并专项保障住房建设用地 -/
def ruralHousingLandQuotaEarmark (annualLandUsePlan separateRuralHousingQuota earmarkedForRuralHomes : Bool) : Bool :=
  annualLandUsePlan && separateRuralHousingQuota && earmarkedForRuralHomes

theorem ruralHousingLandQuotaEarmarkBoundary :
    ruralHousingLandQuotaEarmark true true true = true ∧ ruralHousingLandQuotaEarmark true true false = false := by decide

example : ruralHousingLandQuotaEarmark true true true = true := by decide
example : ruralHousingLandQuotaEarmark true true false = false := by decide

/- 原文
第三十八条　农村集体经济组织根据危险房屋解危治理、文物保护、历史建筑保护等需要，可以与通过继承、受遗赠等取得农村住房所有权的非本集体经济组织成员订立协议，采用购买、置换等方式取得农村住房所有权。
-/

/- 集体经济组织协议取得农村住房。因解危文物历史建筑保护等需要，集体可与继承或受遗赠取得住房的非成员订约购买置换 -/
def collectiveHouseAcquisitionAgreement (ruralCollectiveOrganization coveredProtectionNeed nonmemberInheritedOrReceivedByBequest agreement purchase exchange : Bool) : Bool :=
  ruralCollectiveOrganization && coveredProtectionNeed && nonmemberInheritedOrReceivedByBequest && agreement && (purchase || exchange)

theorem collectiveHouseAcquisitionAgreementBoundary :
    collectiveHouseAcquisitionAgreement true true true true true true = true ∧ collectiveHouseAcquisitionAgreement true true true false true true = false := by decide

example : collectiveHouseAcquisitionAgreement true true true true true true = true := by decide
example : collectiveHouseAcquisitionAgreement true true true false true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市乡村建设条例».Extra28
