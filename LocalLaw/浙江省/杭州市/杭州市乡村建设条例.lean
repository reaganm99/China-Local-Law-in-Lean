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
