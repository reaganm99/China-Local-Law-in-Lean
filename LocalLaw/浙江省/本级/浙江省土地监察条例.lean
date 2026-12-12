import Std

/- 《浙江省土地监察条例》
浙江省人民代表大会常务委员会 · 索引公布日 2001-11-02
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
-/

namespace LocalLaw.«浙江省».«本级».«浙江省土地监察条例»

/- 原文
第十九条　县级土地管理部门管辖本行政区域内的土地违法案件。本条例第十七条、第十八条规定的除外。
对农村居民未经批准或采取欺骗手段骗取批准，占用土地建住宅的违法案件，由县级以上人民政府土地管理部门责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋。
-/

/- 县级土地管理部门的一般案件管辖。一般由县级土地管理部门管辖本行政区域内的土地违法案件，第十七条或第十八条规定的案件除外。 -/
def ordinaryCountyJurisdiction (localCase article17 article18 : Bool) : Bool :=
  localCase && !(article17 || article18)

theorem exceptionExcludesCountyJurisdiction (localCase article17 article18 : Bool)
    (h : (article17 || article18) = true) :
    ordinaryCountyJurisdiction localCase article17 article18 = false := by
  simp [ordinaryCountyJurisdiction, h]

example : ordinaryCountyJurisdiction true false false = true := rfl
example : ordinaryCountyJurisdiction true false true = false := rfl

/- 原文
第二十一条　土地管理部门发现土地违法行为或接到土地违法行为的举报后，应及时进行调查，经调查有违反土地管理法律、法规的事实，需要依法处理的，应予以立案，不得采用任何方式推诿不办。
-/

/- 土地违法案件调查后立案。发现土地违法行为或接到举报后应及时调查，经调查查明违反土地管理法律法规的事实且需要依法处理的，应予立案。 -/
def mustInvestigate (discovered reported : Bool) : Bool :=
  discovered || reported

def mustOpenCase (discovered reported confirmed needsAction : Bool) : Bool :=
  mustInvestigate discovered reported && confirmed && needsAction

theorem discoverySufficesWithoutReport :
    mustOpenCase true false true true = true := rfl

example : mustOpenCase false true true true = true := rfl
example : mustOpenCase true true true false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省土地监察条例»
