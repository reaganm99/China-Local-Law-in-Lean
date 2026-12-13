import Std

/- 《大连市风景名胜区条例》
大连市人民代表大会常务委员会 · 索引公布日 2011-08-11，施行日 2011-09-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市风景名胜区条例»

/- 原文
第十六条　风景名胜区主管部门或者管理机构应当做好护林防火工作，实行责任制，划定防火区，规定防火期。
任何单位和个人都不得在防火区和防火期内吸烟、燃放烟花爆竹及野外用火。
-/

/- 第二款的防火行为禁令。防火区与防火期同时成立时，禁止吸烟、燃放烟花爆竹及野外用火 -/
def prohibitedFireActivity (inFireZone duringFirePeriod smoking settingOffFireworks
    usingFireOutdoors : Bool) : Bool :=
  inFireZone && duringFirePeriod && (smoking || settingOffFireworks || usingFireOutdoors)

theorem fireBanDoesNotApplyOutsideFirePeriod (zone smoking fireworks outdoorFire : Bool) :
    prohibitedFireActivity zone false smoking fireworks outdoorFire = false := by
  simp [prohibitedFireActivity]

example : prohibitedFireActivity true true false false true = true := by decide
example : prohibitedFireActivity true false false false true = false := by decide

/- 原文
第二十七条　违反本条例，涉及其他行政管理部门职权的，由有关部门依照法律、法规的规定处理。
-/

/- 涉及其他行政管理部门职权的处理。行为违反本条例且涉及其他行政管理部门职权时，由有关部门依法处理 -/
def handledByOtherDepartment (violatesRegulation withinOtherDepartmentAuthority : Bool) : Bool :=
  violatesRegulation && withinOtherDepartmentAuthority

theorem otherDepartmentHandlesIffViolationWithinAuthority (violation authority : Bool) :
    handledByOtherDepartment violation authority = true ↔
      violation = true ∧ authority = true := by
  cases violation <;> cases authority <;> decide

example : handledByOtherDepartment true true = true := by decide
example : handledByOtherDepartment true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市风景名胜区条例»


/- 《大连市风景名胜区条例》
大连市人民代表大会常务委员会 · 索引公布日 2011-08-11，施行日 2011-09-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市风景名胜区条例».Extra14

/- 原文
第十四条　风景名胜区内军事设施的保护和管理，按《中华人民共和国军事设施保护法》和国家有关规定执行。
风景名胜区内部队的非军事设施的新建、改建和扩建，按本条例执行。
-/

/- 军队非军事设施的条例适用。风景名胜区内军队非军事设施的新改扩建按本条例 -/
def scenicAreaNonMilitaryProjects (insideScenicArea militaryUnitProject nonMilitaryFacility newConstruction alteration expansion : Bool) : Bool :=
  insideScenicArea && militaryUnitProject && nonMilitaryFacility && (newConstruction || alteration || expansion)

theorem scenicAreaNonMilitaryProjectsBoundary :
    scenicAreaNonMilitaryProjects true true true true true true = true ∧ scenicAreaNonMilitaryProjects true true false true true true = false := by decide

example : scenicAreaNonMilitaryProjects true true true true true true = true := by decide
example : scenicAreaNonMilitaryProjects true true false true true true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市风景名胜区条例».Extra14
