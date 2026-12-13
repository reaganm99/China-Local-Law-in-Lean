import Std

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2020-05-14，施行日 2020-05-15
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
-/

namespace LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国村民委员会组织法》办法»

/- 原文
第一条　根据《中华人民共和国村民委员会组织法》，结合本市实际，制定本办法。
-/

/- 条文所列条件。依据村民委员会组织法并结合本市实际制定办法 -/
def villageLegislativeBasis (groundedInOrganicLaw considersLocalConditions : Bool) : Bool :=
  groundedInOrganicLaw && considersLocalConditions

theorem villageLegislativeBasisCriterion (groundedInOrganicLaw considersLocalConditions : Bool) :
    villageLegislativeBasis groundedInOrganicLaw considersLocalConditions = true ↔ groundedInOrganicLaw = true ∧ considersLocalConditions = true := by
  cases groundedInOrganicLaw <;> cases considersLocalConditions <;> decide

example : villageLegislativeBasis true true = true := by decide
example : villageLegislativeBasis false true = false := by decide

/- 原文
第三条　中国共产党在农村的基层组织，按照中国共产党章程进行工作，发挥领导核心作用，领导和支持村民委员会行使职权；依照宪法和法律，支持和保障村民开展自治活动、直接行使民主权利。
-/

/- 条文所列条件。农村党的基层组织依法支持村民自治及直接行使民主权利 -/
def localAutonomySupport (supportsAutonomy supportsDirectRights : Bool) : Bool :=
  supportsAutonomy && supportsDirectRights

theorem localAutonomySupportCriterion (supportsAutonomy supportsDirectRights : Bool) :
    localAutonomySupport supportsAutonomy supportsDirectRights = true ↔ supportsAutonomy = true ∧ supportsDirectRights = true := by
  cases supportsAutonomy <;> cases supportsDirectRights <;> decide

example : localAutonomySupport true true = true := by decide
example : localAutonomySupport true false = false := by decide

/- 原文
第十二条　村民小组组长主持召开村民小组会议，执行村民小组会议的决定，办理本组相关事项，向村民委员会反映本组村民的意见、要求和提出建议，向本组村民传达村民委员会的有关决定，协助村民委员会办理本村的公共事务和公益事业，完成村民委员会布置的任务。
-/

/- 条文所列条件。小组组长主持会议并执行会议决定 -/
def groupMeetingDuties (chairsMeetings executesDecisions : Bool) : Bool :=
  chairsMeetings && executesDecisions

theorem groupMeetingDutiesCriterion (chairsMeetings executesDecisions : Bool) :
    groupMeetingDuties chairsMeetings executesDecisions = true ↔ chairsMeetings = true ∧ executesDecisions = true := by
  cases chairsMeetings <;> cases executesDecisions <;> decide

example : groupMeetingDuties true true = true := by decide
example : groupMeetingDuties false true = false := by decide

/- 原文
第二十条　制定和修改村民自治章程、村规民约，应当广泛征求村民的意见，经村民会议讨论通过后报乡、镇人民政府备案。
村民自治章程一般包括制定章程的目的和依据，村民会议和村民代表会议的会议制度，村民委员会的成员分工、工作制度和下设工作机构，村民小组的划分，村民的权利和义务，村干部和村民的行为规范等内容。
村规民约一般针对村民福利、房屋管理、租赁管理、环境卫生、社会治安、精神文明建设、奖惩措施等事项逐一约定。
-/

/- 条文所列条件。制定修改自治章程或村规民约时广泛征求意见，由村民会议讨论通过后向乡镇政府备案 -/
def villageRulesProcedure (broadConsultation meetingApproval filedAfterApproval : Bool) : Bool :=
  broadConsultation && meetingApproval && filedAfterApproval

theorem villageRulesProcedureCriterion (broadConsultation meetingApproval filedAfterApproval : Bool) :
    villageRulesProcedure broadConsultation meetingApproval filedAfterApproval = true ↔ broadConsultation = true ∧ meetingApproval = true ∧ filedAfterApproval = true := by
  cases broadConsultation <;> cases meetingApproval <;> cases filedAfterApproval <;> decide

example : villageRulesProcedure true true true = true := by decide
example : villageRulesProcedure true true false = false := by decide

/- 原文
第三十六条　村民委员会纳入乡、镇网格化综合管理体系，加强与乡、镇网格化管理的协同联动，协助乡、镇人民政府对影响农村秩序和妨碍公共管理、公共安全的违法行为实施综合治理。
-/

/- 条文所列条件。村民委员会纳入乡镇网格化综合管理体系并加强协同联动 -/
def gridCoordination (includedInTownshipGrid coordinatesWithTownship : Bool) : Bool :=
  includedInTownshipGrid && coordinatesWithTownship

theorem gridCoordinationCriterion (includedInTownshipGrid coordinatesWithTownship : Bool) :
    gridCoordination includedInTownshipGrid coordinatesWithTownship = true ↔ includedInTownshipGrid = true ∧ coordinatesWithTownship = true := by
  cases includedInTownshipGrid <;> cases coordinatesWithTownship <;> decide

example : gridCoordination true true = true := by decide
example : gridCoordination true false = false := by decide

/- 原文
第四十五条　本办法有关乡、镇人民政府职责的规定，适用于辖区内设村的街道办事处。
-/

/- 条文所列条件。乡镇职责规定扩及辖区内设村的街道办事处 -/
def subdistrictDutyExtension (subdistrictOffice hasVillage : Bool) : Bool :=
  subdistrictOffice && hasVillage

theorem subdistrictDutyExtensionCriterion (subdistrictOffice hasVillage : Bool) :
    subdistrictDutyExtension subdistrictOffice hasVillage = true ↔ subdistrictOffice = true ∧ hasVillage = true := by
  cases subdistrictOffice <;> cases hasVillage <;> decide

example : subdistrictDutyExtension true true = true := by decide
example : subdistrictDutyExtension true false = false := by decide

end LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国村民委员会组织法》办法»
