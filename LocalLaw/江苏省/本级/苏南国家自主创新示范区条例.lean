import Std

/- 《苏南国家自主创新示范区条例》
江苏省人民代表大会常务委员会 · 索引公布日 2017-12-02，施行日 2018-02-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
-/

namespace LocalLaw.«江苏省».«本级».«苏南国家自主创新示范区条例»

/- 原文
第二十八条　示范区内利用财政性资金设立的科技计划项目，可以按照国家和省规定的比例在项目经费中列支间接费用；间接费用的绩效支出纳入项目承担单位绩效工资总量管理的，不计入绩效工资总额基数。
-/

/- 第二十八条前段。示范区内财政性资金设立的科技计划项目，可以按国家和省规定的比例列支间接费用 -/
def indirectCostsAllowed (inZone publiclyFunded sciencePlan : Prop)
    (claimed regulatorLimit : Nat) : Prop :=
  inZone ∧ publiclyFunded ∧ sciencePlan ∧ claimed ≤ regulatorLimit

theorem indirectCostsDeniedAboveLimit (inZone publiclyFunded sciencePlan : Prop)
    (claimed regulatorLimit : Nat) (above : regulatorLimit < claimed) :
    ¬ indirectCostsAllowed inZone publiclyFunded sciencePlan claimed regulatorLimit :=
  fun allowed => Nat.not_lt_of_ge allowed.2.2.2 above

example : indirectCostsAllowed True True True 20 20 :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ indirectCostsAllowed True True True 21 20 :=
  indirectCostsDeniedAboveLimit True True True 21 20 (by decide)

/- 原文
第三十九条　政府设立的高等院校、研究开发机构等事业单位科研人员可以按照规定离岗创业，在示范区内创办科技型企业或者到企业从事科技成果转化，离岗期间保留人事关系和职称，三年内可以在原单位按照规定正常申报职称，其创业或者兼职期间工作业绩作为职称评审的依据。
-/

/- 第三十九条职称申报。符合规定离岗创业且在示范区从事所列活动的事业单位科研人员，可在三年内按规定在原单位正常申报职称 -/
def mayApplyAtOriginalUnit (eligibleResearcher compliantLeave compliantFiling
    inZone startedTechCompany transfersResults atOriginalUnit withinThreeYears : Prop) : Prop :=
  eligibleResearcher ∧ compliantLeave ∧ compliantFiling ∧ inZone ∧
    atOriginalUnit ∧ withinThreeYears ∧ (startedTechCompany ∨ transfersResults)

theorem eitherActivityQualifiesWithinWindow
    (eligibleResearcher compliantLeave compliantFiling inZone startedTechCompany
      transfersResults atOriginalUnit withinThreeYears : Prop)
    (researcher : eligibleResearcher) (leave : compliantLeave) (filing : compliantFiling)
    (location : inZone) (unit : atOriginalUnit) (time : withinThreeYears) :
    (startedTechCompany → mayApplyAtOriginalUnit eligibleResearcher compliantLeave
      compliantFiling inZone startedTechCompany transfersResults atOriginalUnit withinThreeYears) ∧
    (transfersResults → mayApplyAtOriginalUnit eligibleResearcher compliantLeave
      compliantFiling inZone startedTechCompany transfersResults atOriginalUnit withinThreeYears) :=
  ⟨fun company => ⟨researcher, leave, filing, location, unit, time, Or.inl company⟩,
   fun transfer => ⟨researcher, leave, filing, location, unit, time, Or.inr transfer⟩⟩

example : mayApplyAtOriginalUnit True True True True False True True True := by
  unfold mayApplyAtOriginalUnit
  decide

example : ¬ mayApplyAtOriginalUnit True True True True True True True False := by
  unfold mayApplyAtOriginalUnit
  decide

end LocalLaw.«江苏省».«本级».«苏南国家自主创新示范区条例»
