import Std

/- 《太原市城市桥梁管理条例》
太原市人民代表大会常务委员会 · 施行日 2015-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市桥梁管理条例»

/- 原文
第二十八条　城市桥梁垂直投影面下除水面、铁路和道路以外的空间及场地为桥下空间。
使用桥下空间，应当经城市桥梁行政主管部门批准。未经批准，任何单位和个人不得擅自占用桥下空间。
城市桥梁行政主管部门管理桥下空间，可以按照市政特许经营相关法律、法规实施。
-/

/- 第一、二款。垂直投影下排除水面、铁路、道路，属于桥下空间的使用须经主管部门批准 -/
inductive ProjectedSurface where
  | water | railway | road | other

def isUnderBridgeSpace (inProjection : Bool) (surface : ProjectedSurface) : Bool :=
  inProjection && (match surface with
    | .other => true
    | _ => false)

def useProhibitedByArticle28 (inProjection : Bool) (surface : ProjectedSurface)
    (authorityApproved : Bool) : Bool :=
  isUnderBridgeSpace inProjection surface && !authorityApproved

theorem unapprovedUseWithinScope (surface : ProjectedSurface) :
    useProhibitedByArticle28 true surface false = true ↔
      surface = .other := by
  cases surface <;> simp [useProhibitedByArticle28, isUnderBridgeSpace]

example : useProhibitedByArticle28 true .other false = true := by decide
example : useProhibitedByArticle28 true .road false = false := by decide
example : useProhibitedByArticle28 true .other true = false := by decide
example : useProhibitedByArticle28 false .other false = false := by decide

/- 原文
第二十九条　在不影响安全的情况下，桥下空间可以用于停放车辆、设置道班房或者城市绿化。
-/

/- 全条所列用途。桥下空间用于车辆停放、设置道班房或城市绿化，应以不影响安全为条件 -/
inductive UnderBridgeUse where
  | vehicleParking | roadCrewFacility | urbanGreening | other

def meetsArticle29 (affectsSafety : Bool) (use : UnderBridgeUse) : Bool :=
  !affectsSafety && (match use with
    | .vehicleParking | .roadCrewFacility | .urbanGreening => true
    | .other => false)

theorem unsafeUseFailsArticle29 (use : UnderBridgeUse) :
    meetsArticle29 true use = false := rfl

example : meetsArticle29 false .roadCrewFacility = true := by decide
example : meetsArticle29 true .vehicleParking = false := by decide
example : meetsArticle29 false .other = false := by decide

end LocalLaw.«山西省».«太原市».«太原市城市桥梁管理条例»
