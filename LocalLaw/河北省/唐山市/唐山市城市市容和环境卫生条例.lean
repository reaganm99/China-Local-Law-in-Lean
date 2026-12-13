import Std

/- 《唐山市城市市容和环境卫生条例》
唐山市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市城市市容和环境卫生条例»

/- 原文
第二条　本市行政区域内县级以上人民政府所在地的城区市容和环境卫生管理活动，适用本条例。
市政府派出机构所辖区域的城市市容和环境卫生管理活动参照本条例执行。
建制镇城区，可以参照本条例执行。
-/

/- 三类区域的市容和环境卫生管理活动。本市县级以上政府所在地城区直接适用；市政府派出机构所辖区域参照执行；建制镇城区可以参照 -/
inductive ManagementArea where
  | countyLevelOrHigherSeat | cityAgencyJurisdiction | designatedTown
  deriving DecidableEq

inductive ApplicationRule where
  | direct | byReference | optionalReference
  deriving DecidableEq

def applicationRule : ManagementArea → ApplicationRule
  | .countyLevelOrHigherSeat => .direct
  | .cityAgencyJurisdiction => .byReference
  | .designatedTown => .optionalReference

theorem distinctApplicationRules :
    applicationRule .countyLevelOrHigherSeat = .direct ∧
    applicationRule .cityAgencyJurisdiction = .byReference ∧
    applicationRule .designatedTown = .optionalReference := by decide

example : applicationRule .designatedTown = .optionalReference := by decide
example : applicationRule .cityAgencyJurisdiction ≠ .optionalReference := by decide

/- 原文
第三十七条　土地出让前，自然资源和规划主管部门应当按照详细规划，在规划条件中注明应当设置的环境卫生设施。
新建、改建、扩建项目，由开发建设单位按照标准配套建设环境卫生设施。
-/

/- 新建、改建、扩建项目的配建设施。开发建设单位应按标准配套建设环境卫生设施 -/
inductive ProjectKind where
  | newConstruction | renovation | expansion | other
  deriving DecidableEq

def requiresStandardFacilities : ProjectKind → Bool
  | .newConstruction | .renovation | .expansion => true
  | .other => false

theorem listedProjectsRequireFacilities (project : ProjectKind)
    (listed : project ≠ .other) : requiresStandardFacilities project = true := by
  cases project <;> simp_all [requiresStandardFacilities]

example : requiresStandardFacilities .expansion = true := by decide
example : requiresStandardFacilities .other = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市城市市容和环境卫生条例»


/- 《唐山市城市市容和环境卫生条例》
唐山市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市城市市容和环境卫生条例».Extra30

/- 原文
第三十条　垃圾和粪便处理，逐步采用先进技术和科学管理办法，消灭废弃物中的病菌、病毒、寄生虫卵，防止蚊蝇孳生和鼠类繁殖。综合利用时防止产生二次污染。
-/

/- 垃圾粪便综合利用责任。处理须逐步采用先进管理实现卫生目标，综合利用时防止二次污染。 -/
def municipalWasteReuseCompliance (comprehensiveReuse secondaryPollutionPrevented : Bool) : Bool :=
  !(comprehensiveReuse) || (secondaryPollutionPrevented)
theorem municipalWasteReuseComplianceRequired (secondaryPollutionPrevented : Bool) :
    municipalWasteReuseCompliance true secondaryPollutionPrevented = true ↔ secondaryPollutionPrevented = true := by
  simp [municipalWasteReuseCompliance]
example : municipalWasteReuseCompliance true true = true := by decide
example : municipalWasteReuseCompliance true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市城市市容和环境卫生条例».Extra30
