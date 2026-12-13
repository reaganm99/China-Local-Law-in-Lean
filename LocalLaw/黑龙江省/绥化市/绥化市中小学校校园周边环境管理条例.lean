import Std

/- 《绥化市中小学校校园周边环境管理条例》
绥化市人民代表大会常务委员会 · 索引公布日 2023-01-06，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市中小学校校园周边环境管理条例»

/- 原文
第二十三条　未经中小学校允许，未成年学生不得将手机等智能终端产品带入课堂。学生确有将手机等智能终端产品带入校园需求的，须经学生家长同意、书面提出申请，进校后应将手机等智能终端产品交由学校统一保管。
禁止将手机等智能终端产品计时出租给未成年学生，变相从事互联网上网服务经营活动。
-/

/- 学生携带智能终端进校。确有携带需求的学生须取得家长同意并书面申请，进校后将终端交学校统一保管。 -/
def campusDeviceCompliance
    (genuineNeed parentalConsent writtenApplication handedToSchool : Bool) : Bool :=
  genuineNeed && parentalConsent && writtenApplication && handedToSchool

theorem missing_written_application_excludes_compliance
    (genuineNeed parentalConsent handedToSchool : Bool) :
    campusDeviceCompliance genuineNeed parentalConsent false handedToSchool = false := by
  cases genuineNeed <;> cases parentalConsent <;> rfl

example : campusDeviceCompliance true true true true = true := rfl
example : campusDeviceCompliance true true false true = false := rfl

end LocalLaw.«黑龙江省».«绥化市».«绥化市中小学校校园周边环境管理条例»


/- 《绥化市中小学校校园周边环境管理条例》
绥化市人民代表大会常务委员会 · 索引公布日 2023-01-06，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市中小学校校园周边环境管理条例».Extra18

/- 原文
第十八条　禁止任何单位、个人在中小学校校园边界任意一点向外沿直线延伸二百米范围内燃放烟花爆竹。
-/

/- 禁止燃放的距离边界。单位和个人从中小学校边界任一点向外沿直线二百米范围内燃放烟花爆竹均受该条禁止。距离参数表示到边界某点的向外直线距离。 -/
def schoolFireworksProhibited (outwardFromBoundary : Bool) (metres : Rat) : Prop :=
  outwardFromBoundary = true ∧ 0 ≤ metres ∧ metres ≤ 200

theorem fireworksProhibitedAtBoundaryLimit : schoolFireworksProhibited true 200 := by
  unfold schoolFireworksProhibited
  decide +kernel

example : schoolFireworksProhibited true (399 / 2) := by
  unfold schoolFireworksProhibited
  decide +kernel

example : ¬ schoolFireworksProhibited true (401 / 2) := by
  unfold schoolFireworksProhibited
  decide +kernel

example : ¬ schoolFireworksProhibited false 150 := by
  unfold schoolFireworksProhibited
  decide +kernel

/- 原文
第三十条　中小学校校园周边的食品经营者严禁采购、贮存和销售包装或者标签标识具有色情、暴力、不良诱导形式或者内容的食品。
-/

/- 校园周边食品经营者的采购、贮存和销售禁令。包装或标签标识任一含色情、暴力或不良诱导的形式或内容时，校园周边食品经营者不得采购、贮存或销售该食品。 -/
inductive FoodHandling where
  | purchase | store | sell | other

structure FoodMark where
  sexual : Bool
  violent : Bool
  improperInducement : Bool

def prohibitedFoodMark (mark : FoodMark) : Bool :=
  mark.sexual || mark.violent || mark.improperInducement

def schoolFoodHandlingProhibited (nearbyFoodOperator : Bool) (action : FoodHandling)
    (packaging labelMark : FoodMark) : Bool :=
  nearbyFoodOperator && (prohibitedFoodMark packaging || prohibitedFoodMark labelMark) &&
    match action with
    | .purchase | .store | .sell => true
    | .other => false

theorem labelAloneBarsHandling (packaging labelMark : FoodMark)
    (h : prohibitedFoodMark labelMark = true) :
    schoolFoodHandlingProhibited true .purchase packaging labelMark = true ∧
    schoolFoodHandlingProhibited true .store packaging labelMark = true ∧
    schoolFoodHandlingProhibited true .sell packaging labelMark = true := by
  simp [schoolFoodHandlingProhibited, h]

example : schoolFoodHandlingProhibited true .store ⟨false, true, false⟩
    ⟨false, false, false⟩ = true := by decide
example : schoolFoodHandlingProhibited true .sell ⟨false, false, false⟩
    ⟨false, false, false⟩ = false := by decide
example : schoolFoodHandlingProhibited false .purchase ⟨true, false, false⟩
    ⟨false, false, false⟩ = false := by decide

end LocalLaw.«黑龙江省».«绥化市».«绥化市中小学校校园周边环境管理条例».Extra18
