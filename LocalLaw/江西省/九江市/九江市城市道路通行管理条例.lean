import Std

/- 《九江市城市道路通行管理条例》
九江市人民代表大会常务委员会 · 索引公布日 2019-12-18，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
-/

namespace LocalLaw.«江西省».«九江市».«九江市城市道路通行管理条例»

/- 原文
第八条　市、县（市、区）人民政府应当组织住房和城乡建设、自然资源、公安机关交通管理、应急管理等部门，对下列城市建设项目进行交通影响评价。对交通环境可能造成重大不利影响，且无法消除的，不得立项和批准建设。
（一）实施旧城改造、新区建设；
（二）新建、改建、扩建学校、医院和文化、体育场（馆）等大、中型公共建筑以及商业街区、居住区、旅游区；
（三）可能影响交通环境的其他建设项目。
-/

/- 应当进行交通影响评价的城市建设项目。交通环境可能遭受重大不利影响且无法消除时，不得立项和批准建设。 -/
def projectApprovalBarred (covered majorPossible removable : Bool) : Bool :=
  covered && majorPossible && !removable

theorem unavoidableMajorImpactBarsApproval (covered majorPossible removable : Bool)
    (scope : covered = true) (impact : majorPossible = true)
    (unavoidable : removable = false) :
    projectApprovalBarred covered majorPossible removable = true := by
  simp [projectApprovalBarred, scope, impact, unavoidable]

example : projectApprovalBarred true true false = true := by decide
example : projectApprovalBarred true true true = false := by decide

/- 原文
第十五条　因工程建设需要挖掘城市道路的，应当持自然资源部门批准签发的文件和有关设计文件，到城市管理部门和公安机关交通管理部门办理审批手续，方可按照规定挖掘。
新建、改建、扩建的城市道路交付使用后五年内、大修的城市道路竣工后三年内不得挖掘；因特殊情况需要挖掘的，应当经市、县（市、区）人民政府批准。
-/

/- 城市道路工程挖掘的一般手续及保护期。挖掘须具备规定文件并经两部门审批。保护期内因特殊情况挖掘，还须经属地政府批准。 -/
def roadExcavationMeetsRequirements
    (resourceDocument designDocument cityApproval trafficApproval
      protectedPeriod specialNeed governmentApproval : Bool) : Bool :=
  resourceDocument && designDocument && cityApproval && trafficApproval &&
    (!protectedPeriod || (specialNeed && governmentApproval))

theorem protectedRoadRequiresGovernmentApproval
    (resourceDocument designDocument cityApproval trafficApproval
      protectedPeriod specialNeed governmentApproval : Bool)
    (inPeriod : protectedPeriod = true) (missing : governmentApproval = false) :
    roadExcavationMeetsRequirements resourceDocument designDocument cityApproval
      trafficApproval protectedPeriod specialNeed governmentApproval = false := by
  simp [roadExcavationMeetsRequirements, inPeriod, missing]

example : roadExcavationMeetsRequirements true true true true true true true = true := by decide
example : roadExcavationMeetsRequirements true true true true true true false = false := by decide

/- 原文
第四十一条　公安机关交通管理部门及其交通警察，对情节轻微、未影响道路通行的道路交通安全违法行为人，应当指出违法行为，给予口头警告后放行。
-/

/- 轻微且未影响道路通行的道路交通安全违法。对该类违法应指出违法行为并给予口头警告后放行。 -/
def warningAndReleaseRequired (minor affectsTraffic : Bool) : Bool :=
  minor && !affectsTraffic

theorem minorViolationWithoutObstructionRequiresWarning (minor affectsTraffic : Bool)
    (slight : minor = true) (clear : affectsTraffic = false) :
    warningAndReleaseRequired minor affectsTraffic = true := by
  simp [warningAndReleaseRequired, slight, clear]

example : warningAndReleaseRequired true false = true := by decide
example : warningAndReleaseRequired true true = false := by decide

end LocalLaw.«江西省».«九江市».«九江市城市道路通行管理条例»
