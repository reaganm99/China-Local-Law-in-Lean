import Std

/- 《浙江省钱塘江管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
-/

namespace LocalLaw.«浙江省».«本级».«浙江省钱塘江管理条例»

/- 原文
第十一条　钱塘江河道建设、河口治理应当严格按照综合规划和河道建设规划、河口治理规划等专业规划实施。
-/

/- 钱塘江河道建设与河口治理。模型按工程类别选择对应专业规划，并同时核对综合规划 -/
inductive QiantangWork where
  | channelConstruction
  | estuaryManagement

def followsQiantangPlans (work : QiantangWork)
    (comprehensive construction estuary : Prop) : Prop :=
  comprehensive ∧
    match work with
    | .channelConstruction => construction
    | .estuaryManagement => estuary

theorem estuaryWorkRequiresBothPlans (comprehensive construction estuary : Prop)
    (h : followsQiantangPlans .estuaryManagement comprehensive construction estuary) :
    comprehensive ∧ estuary := h

example : followsQiantangPlans .channelConstruction True True False :=
  ⟨trivial, trivial⟩

example : ¬ followsQiantangPlans .estuaryManagement True True False :=
  fun h => h.2

/- 原文
第二十一条　平湖金丝娘桥与慈溪庵东连线以外的钱塘江河口段，省水行政主管部门、省自然资源主管部门应当会同有关部门和有关设区的市、县(市、区)加强规划、科研和管理。
-/

/- 平湖金丝娘桥与慈溪庵东连线以外的钱塘江河口段。模型核对两个省级主管部门及有关部门、地方是否参与规划、科研和管理三项工作 -/
structure EstuaryCoordination where
  waterAuthority : Prop
  naturalResourcesAuthority : Prop
  relatedDepartments : Prop
  relatedLocalGovernments : Prop
  planning : Prop
  research : Prop
  management : Prop

def outerEstuaryCoordination (outsideLine : Prop) (work : EstuaryCoordination) : Prop :=
  outsideLine →
    work.waterAuthority ∧ work.naturalResourcesAuthority ∧
    work.relatedDepartments ∧ work.relatedLocalGovernments ∧
    work.planning ∧ work.research ∧ work.management

theorem outerEstuaryRequiresResearchAndManagement (work : EstuaryCoordination)
    (outside : Prop) (hOutside : outside) (h : outerEstuaryCoordination outside work) :
    work.research ∧ work.management :=
  (h hOutside).2.2.2.2.2

example : outerEstuaryCoordination True ⟨True, True, True, True, True, True, True⟩ :=
  fun _ => ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩

example : ¬ outerEstuaryCoordination True ⟨True, True, True, False, True, True, True⟩ :=
  fun h => (h trivial).2.2.2.1

end LocalLaw.«浙江省».«本级».«浙江省钱塘江管理条例»
