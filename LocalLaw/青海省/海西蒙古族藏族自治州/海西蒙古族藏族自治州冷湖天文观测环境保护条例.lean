import Std

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
海西蒙古族藏族自治州人民代表大会常务委员会 · 索引公布日 2022-10-13，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州冷湖天文观测环境保护条例»

/- 原文
第九条　冷湖天文观测环境暗夜保护核心区内，严格控制光源种类和亮度，所有户外固定夜间照明设施的照射方向应当低于水平线向下30度。
冷湖天文观测环境暗夜保护缓冲区内，所有户外固定夜间照明设施的照射方向应当控制在水平线以下。
-/

/- 暗夜保护核心区及缓冲区的户外固定夜间照明。以千分之一度为计量单位，水平线为零且向下为正，核心区照射方向须向下超过30度，缓冲区须向下超过0度。 -/
inductive DarkSkyLightingZone where
  | core | buffer

def fixedNightLightDirectionComplies
    (zone : DarkSkyLightingZone) (downwardMillidegrees : Int) : Prop :=
  match zone with
  | .core => 30000 < downwardMillidegrees
  | .buffer => 0 < downwardMillidegrees

theorem coreLightDirectionMeetsBufferThreshold (angle : Int)
    (h : fixedNightLightDirectionComplies .core angle) :
    fixedNightLightDirectionComplies .buffer angle := by
  change (30000 : Int) < angle at h
  change (0 : Int) < angle
  omega

example : fixedNightLightDirectionComplies .core 30001 := by
  unfold fixedNightLightDirectionComplies
  decide

example : ¬ fixedNightLightDirectionComplies .core 30000 := by
  unfold fixedNightLightDirectionComplies
  decide

example : ¬ fixedNightLightDirectionComplies .buffer 0 := by
  unfold fixedNightLightDirectionComplies
  decide

/- 原文
第十条　冷湖天文观测环境暗夜保护核心区内拟规划建设项目应当由项目建设单位组织开展天文观测环境影响专项评价，评价报告应当经自治州科学技术主管部门审批；暗夜保护缓冲区内拟规划建设项目，应当向自治州科学技术主管部门备案。
冷湖天文观测环境暗夜保护核心区内禁止规划建设对当地天文观测环境产生影响的项目，禁止开展影响天文观测环境的活动。
-/

/- 暗夜保护核心区及缓冲区拟规划建设项目。核心区项目由建设单位组织专项评价并取得州科技主管部门对报告的审批，且禁止规划建设影响当地天文观测环境的项目。缓冲区项目须备案。 -/
inductive DarkSkyProjectZone where
  | core | buffer

def meetsObservatoryProjectRequirements
    (zone : DarkSkyProjectZone)
    (assessmentOrganized reportApproved filed affectsObservations : Bool) : Prop :=
  match zone with
  | .core =>
    assessmentOrganized = true ∧ reportApproved = true ∧ affectsObservations = false
  | .buffer => filed = true

theorem approvedCoreProjectFailsIfItAffectsObservations (filed : Bool) :
    ¬ meetsObservatoryProjectRequirements .core true true filed true := by
  simp [meetsObservatoryProjectRequirements]

example : meetsObservatoryProjectRequirements .core true true false false := by
  unfold meetsObservatoryProjectRequirements
  decide

example : meetsObservatoryProjectRequirements .buffer false false true false := by
  unfold meetsObservatoryProjectRequirements
  decide

example : ¬ meetsObservatoryProjectRequirements .buffer true true false false := by
  unfold meetsObservatoryProjectRequirements
  decide

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州冷湖天文观测环境保护条例»


/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
海西蒙古族藏族自治州人民代表大会常务委员会 · 索引公布日 2022-10-13，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州冷湖天文观测环境保护条例».Extra2

/- 原文
第二条　冷湖天文观测环境保护、开发、利用及其管理活动，适用于本条例。
-/

/- 全文。冷湖天文观测环境保护、开发、利用和管理适用本条例。 -/
def observatoryScope2 (lenghuAstronomicalEnvironment protection development use management : Bool) : Bool := lenghuAstronomicalEnvironment && (protection || development || use || management)
theorem observatoryScope2Positive : observatoryScope2 true false false true false = true := rfl
example : observatoryScope2 true false false true false = true := rfl
example : observatoryScope2 false true false true true = false := rfl

/- 原文
第八条　自治州冷湖科技创新产业园区管理委员会（以下简称科创园管委会）在自治州科学技术主管部门指导下负责冷湖天文观测环境保护日常工作。
-/

/- 全文。科创园管委会在自治州科技主管部门指导下承担冷湖天文观测环境保护日常工作。 -/
def observatoryAdministration8 (scienceParkCommittee prefectureScienceAuthorityGuidance dailyProtection workInLenghu : Bool) : Bool := scienceParkCommittee && prefectureScienceAuthorityGuidance && dailyProtection && workInLenghu
theorem observatoryAdministration8Positive : observatoryAdministration8 true true true true = true := rfl
example : observatoryAdministration8 true true true true = true := rfl
example : observatoryAdministration8 true false true true = false := rfl

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州冷湖天文观测环境保护条例».Extra2
