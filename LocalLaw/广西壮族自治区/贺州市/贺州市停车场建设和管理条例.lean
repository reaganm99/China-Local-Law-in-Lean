import Std

/- 《贺州市停车场建设和管理条例》
贺州市人民代表大会常务委员会 · 索引公布日 2018-12-06，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市停车场建设和管理条例»

/- 原文
第二十五条　由政府投资建设的公共停车场，按照公共资源市场配置的有关规定确定经营管理主体；由社会资本投资建设的公共停车场，按照“谁投资、谁建设、谁经营、谁受益”的原则确定经营管理主体。
-/

/- 公共停车场经营管理主体。政府投资依公共资源市场配置规定确定主体，社会资本投资依投资、建设、经营、受益主体一致原则确定。 -/
def article25SelectionConforms (governmentFunded allocatedUnderRules
    investorBuilds investorOperates investorBenefits : Bool) : Bool :=
  if governmentFunded then allocatedUnderRules
  else investorBuilds && investorOperates && investorBenefits

theorem article25_socialCapitalRequiresOperatorAndBeneficiary
    (allocated builds operates benefits : Bool)
    (h : article25SelectionConforms false allocated builds operates benefits = true) :
    operates = true ∧ benefits = true := by
  cases builds <;> cases operates <;> cases benefits <;>
    simp_all [article25SelectionConforms]

example : article25SelectionConforms true true false false false = true := by decide
example : article25SelectionConforms true false true true true = false := by decide
example : article25SelectionConforms false false true true true = true := by decide
example : article25SelectionConforms false true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市停车场建设和管理条例»


/- 《贺州市停车场建设和管理条例》
贺州市人民代表大会常务委员会 · 索引公布日 2018-12-06，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市停车场建设和管理条例».Extra23

/- 原文
第二十三条　利用人民防空工程设置停车场，不得影响其防空效能。
-/

/- 利用人防工程设停车场的限制。只有利用人防工程设置停车场且已认定影响防空效能时，才命中本条禁止情形。影响与否须另行确认，未确认时保留未知结果。 -/
def prohibitedParkingUse (civilDefenceWorks establishesParking : Bool)
    (impairsFunction : Option Bool) : Option Bool :=
  if civilDefenceWorks && establishesParking then impairsFunction else some false

theorem parkingImpactUnknown : prohibitedParkingUse true true none = none := rfl
example : prohibitedParkingUse true true (some true) = some true := rfl
example : prohibitedParkingUse true true (some false) = some false := rfl
example : prohibitedParkingUse false true (some true) = some false := rfl

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市停车场建设和管理条例».Extra23
