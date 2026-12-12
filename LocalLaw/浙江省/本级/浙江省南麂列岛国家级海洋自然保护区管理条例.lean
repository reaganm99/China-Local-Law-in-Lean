import Std

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2017-11-30，施行日 2017-11-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
-/

namespace LocalLaw.«浙江省».«本级».«浙江省南麂列岛国家级海洋自然保护区管理条例»

/- 原文
第二条　南麂列岛国家级海洋自然保护区（以下简称保护区），位于北纬27°24′30″至北纬27°30′00″，东经120°56′30″至东经121°08′30″之间的南麂列岛及其附近海域，总面积为二百零一点零六平方公里。
-/

/- 经纬度界限。以总角秒表示条文所列纬度和经度区间，仅核对坐标界限。 -/
def insideCoordinateBounds (latitude longitude : Nat) : Prop :=
  98670 ≤ latitude ∧ latitude ≤ 99000 ∧ 435390 ≤ longitude ∧ longitude ≤ 436110

theorem latitudeControlsWithinLongitude (latitude longitude : Nat)
    (west : 435390 ≤ longitude) (east : longitude ≤ 436110) :
    insideCoordinateBounds latitude longitude ↔ (98670 ≤ latitude ∧ latitude ≤ 99000) := by
  constructor
  · intro h
    exact ⟨h.1, h.2.1⟩
  · intro h
    exact ⟨h.1, h.2, west, east⟩

example : insideCoordinateBounds 98670 436110 := by unfold insideCoordinateBounds; decide
example : ¬ insideCoordinateBounds 98670 436111 := by unfold insideCoordinateBounds; decide

/- 原文
第五条　保护区管理机构的主要职责是：
（一）执行国家和省有关保护区的法律、法规和规定；
（二）负责保护区总体规划的编制和报批，并组织实施；
（三）制定保护区的各项管理制度；
（四）监督协调有关部门设在保护区的机构的工作；
（五）设置和维护各种保护设施和标志；
（六）组织并管理在保护区内的科学研究活动和生态环境的监测监视工作；
（七）开展有关海洋自然资源和生态环境保护的宣传教育活动；
（八）组织开展参观、旅游等活动；
（九）法律、法规、规章和省人民政府规定的其他管理职能。
-/

/- 管理机构总体规划职责。总体规划职责覆盖编制、报批和组织实施三个环节。 -/
def planningDutiesCompleted (prepared submitted implemented : Bool) : Bool :=
  prepared && submitted && implemented

theorem noSubmissionLeavesPlanningIncomplete (prepared implemented : Bool) :
    planningDutiesCompleted prepared false implemented = false := by
  cases prepared <;> cases implemented <;> decide

example : planningDutiesCompleted true true true = true := by decide
example : planningDutiesCompleted true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省南麂列岛国家级海洋自然保护区管理条例»
