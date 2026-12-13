import Std

/- 《济南市社会治安综合治理条例》
济南市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
-/

namespace LocalLaw.«山东省».«济南市».«济南市社会治安综合治理条例»

/- 原文
第三条　社会治安综合治理的任务是动员和组织社会各方面力量，运用政治、法律、行政、经济、文化、教育等手段，惩治和预防违法犯罪，维护社会治安秩序。
-/

/- 治理任务。同时核对社会力量动员组织、多种手段、惩治与预防违法犯罪及秩序维护 -/
def coversGovernanceTasks (mobilization diverseMeans punishment prevention publicOrder : Bool) : Bool :=
  mobilization && diverseMeans && punishment && prevention && publicOrder

theorem governanceTasks (m d p v o : Bool) :
    coversGovernanceTasks m d p v o = true ↔
      m = true ∧ d = true ∧ p = true ∧ v = true ∧ o = true := by
  simp [coversGovernanceTasks, Bool.and_eq_true, and_assoc]

example : coversGovernanceTasks true true true true true = true := by decide
example : coversGovernanceTasks true true true false true = false := by decide

/- 原文
第十六条　生产、储存、运销和使用枪支弹药、易燃易爆、剧毒、贵重物品的单位，应当服从公安机关的管理、检查、监督和指导，确保安全。
-/

/- 依法受公安机关管理。以原条文所列单位为适用前提，抽象核对管理、检查、监督、指导四项义务 -/
def meetsPoliceOversightDuty (inScope management inspection supervision guidance : Bool) : Bool :=
  !inScope || (management && inspection && supervision && guidance)

theorem administrativeCompliance (m i s g : Bool) :
    meetsPoliceOversightDuty true m i s g = true ↔
      m = true ∧ i = true ∧ s = true ∧ g = true := by
  simp [meetsPoliceOversightDuty, Bool.and_eq_true, and_assoc]

example : meetsPoliceOversightDuty true true true true true = true := by decide
example : meetsPoliceOversightDuty true true false true true = false := by decide

/- 原文
第十九条　交通干线、旅游地区、繁华街道、机场、车站、码头等公共场所的治安管理，由公安机关主管，工商、交通、城建、民航、铁路等部门配合。
-/

/- 公共场所行政职责。符合本条范围的公共场所由公安机关主管，相关部门配合 -/
def meetsPublicPlaceDuty (inScope policeLead departmentsAssist : Bool) : Bool :=
  !inScope || (policeLead && departmentsAssist)

theorem publicPlaceCoordination (lead assist : Bool) :
    meetsPublicPlaceDuty true lead assist = true ↔ lead = true ∧ assist = true := by
  simp [meetsPublicPlaceDuty, Bool.and_eq_true]

example : meetsPublicPlaceDuty true true true = true := by decide
example : meetsPublicPlaceDuty true true false = false := by decide

/- 原文
第二十二条　建立健全基层治安保卫委员会、调解委员会、民政委员会，发挥其职能作用，并合理解决工作人员的报酬。
-/

/- 基层委员会及报酬。同时核对三类委员会、职能发挥与合理解决工作人员报酬 -/
def coversGrassrootsDuties (security mediation civilAffairs functions remuneration : Bool) : Bool :=
  security && mediation && civilAffairs && functions && remuneration

theorem grassrootsCommittees (s m c f r : Bool) :
    coversGrassrootsDuties s m c f r = true ↔
      s = true ∧ m = true ∧ c = true ∧ f = true ∧ r = true := by
  simp [coversGrassrootsDuties, Bool.and_eq_true, and_assoc]

example : coversGrassrootsDuties true true true true true = true := by decide
example : coversGrassrootsDuties true true true true false = false := by decide

/- 原文
第三十七条　本条例自山东省人民代表大会常务委员会批准之日起施行。
-/

/- 施行日。题注记载原条例经省人大常委会于一九九三年三月五日批准。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachedCommencement (calendarDay : Nat) : Bool :=
  decide (19930305 ≤ calendarDay)

theorem approvalCommencement :
    reachedCommencement 19930305 = true ∧ reachedCommencement 19930304 = false := by
  decide

example : reachedCommencement 19930306 = true := by decide
example : reachedCommencement 19930304 = false := by decide

end LocalLaw.«山东省».«济南市».«济南市社会治安综合治理条例»
