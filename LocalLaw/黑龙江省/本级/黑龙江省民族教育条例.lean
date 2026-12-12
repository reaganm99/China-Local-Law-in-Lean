import Std

/- 《黑龙江省民族教育条例》
黑龙江省人民代表大会常务委员会 · 索引公布日 2015-06-19，施行日 2015-06-19
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省民族教育条例»

/- 原文
第九条　民族学校、民族班(以下统称民族学校)的设置、撤并，应当经县级以上人民政府批准，并报省、市(地)人民政府(行署)教育行政部门备案。\
民族学校的名称按照地方名称加民族名称、学校类别名称的顺序组成。\
民族学校的主要行政领导一般应当由相应的少数民族公民担任。\
-/

/- 民族学校和民族班的设置、撤并程序。设置或撤并须有县级以上人民政府批准，并向省与市（地）教育行政部门备案。 -/
def schoolProcedure (countyOrHigherApproval provincialFiling municipalFiling : Bool) : Bool :=
  countyOrHigherApproval && provincialFiling && municipalFiling

theorem school_filing_required (approval provincial municipal : Bool)
    (h : schoolProcedure approval provincial municipal = true) :
    provincial = true ∧ municipal = true := by
  cases approval <;> cases provincial <;> cases municipal <;> simp_all [schoolProcedure]

example : schoolProcedure true true true = true := rfl
example : schoolProcedure true true false = false := rfl

/- 原文
第二十三条　省人民政府每年应当拨出专项资金，用于发展民族教育事业。\
市(地)人民政府(行署)和民族学校较多、民族教育任务较重的县(市、区)人民政府应当设立民族教育专项补助经费，对少数民族教育给予专项扶持。\
-/

/- 市（地）与县（市、区）的民族教育专项补助经费。市（地）政府应设专项补助经费。县级政府在民族学校较多、民族教育任务较重两个条件同时具备时应设立。 -/
def specialSubsidyRequired (isPrefectural manySchools heavyEducationWorkload : Bool) : Bool :=
  isPrefectural || (manySchools && heavyEducationWorkload)

theorem county_subsidy_requires_both (schools workload : Bool) :
    specialSubsidyRequired false schools workload = true ↔
      schools = true ∧ workload = true := by
  cases schools <;> cases workload <;> decide

example : specialSubsidyRequired true false false = true := rfl
example : specialSubsidyRequired false true true = true := rfl
example : specialSubsidyRequired false true false = false := rfl

end LocalLaw.«黑龙江省».«本级».«黑龙江省民族教育条例»
