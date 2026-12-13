import Std

/- 《宜昌市沮漳河流域保护条例》
宜昌市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
-/

namespace LocalLaw.«湖北省».«宜昌市».«宜昌市沮漳河流域保护条例»

/- 原文
第二十六条　县级以上人民政府农业农村主管部门应当推行农药、化肥等农业投入品减量化使用和农业废弃物资源化利用，开展测土配方施肥，推广有机肥、高效低毒低残留农药的使用，推广生物防治、物理防治等绿色防控技术；开展废旧农用薄膜、农药包装废弃物等的回收和无害化处理，防治农业面源污染。
-/

/- 农业面源污染防治中的废旧农用薄膜管理。县级以上人民政府农业农村主管部门开展废旧农用薄膜的回收和无害化处理。 -/
inductive FilmMeasure where
  | collect
  | renderHarmless
deriving DecidableEq

def filmMeasureRequired (countyOrAbove agricultureDepartment : Bool)
    (measure : FilmMeasure) : Bool :=
  countyOrAbove && agricultureDepartment &&
    (measure == .collect || measure == .renderHarmless)

theorem countyFilmDuties (measure : FilmMeasure) :
    filmMeasureRequired true true measure = true := by
  cases measure <;> decide

example : filmMeasureRequired true true .collect = true := by decide
example : filmMeasureRequired true false .renderHarmless = false := by decide

/- 原文
第四十一条　人民检察院或者法律规定的社会组织对污染沮漳河流域水环境、破坏沮漳河水生态，损害社会公共利益的行为，依法提起环境公益诉讼。
-/

/- 环境公益诉讼的起诉主体及行为条件。人民检察院或者法律规定的社会组织，对污染沮漳河流域水环境或者破坏沮漳河水生态并损害社会公共利益的行为，依法提起环境公益诉讼。 -/
def meetsPublicInterestSuitConditions
    (procuratorate legallyDesignatedOrganization waterPollution ecologicalDamage
      publicInterestHarm : Bool) : Bool :=
  (procuratorate || legallyDesignatedOrganization) &&
    (waterPollution || ecologicalDamage) && publicInterestHarm

theorem publicInterestHarmRequired (p s w e : Bool) :
    meetsPublicInterestSuitConditions p s w e false = false := by
  simp [meetsPublicInterestSuitConditions]

example : meetsPublicInterestSuitConditions true false true false true = true := by decide
example : meetsPublicInterestSuitConditions false true false true true = true := by decide
example : meetsPublicInterestSuitConditions false false true true true = false := by decide

end LocalLaw.«湖北省».«宜昌市».«宜昌市沮漳河流域保护条例»
