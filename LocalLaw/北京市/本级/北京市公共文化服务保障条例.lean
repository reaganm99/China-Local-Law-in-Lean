import Std

/-
《北京市公共文化服务保障条例》 · 2022年9月23日通过，2023年1月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
-/

namespace LocalLaw.«北京市».«公共文化服务保障»

/- 原文
第十六条  新建、改建、扩建居民住宅区，整体进行统一规划、建设的，应当按照有关居住公共服务设施的规定和标准，规划、建设和移交配套公共文化设施。配套公共文化设施应当与居民住宅区的主体工程同步设计、同步施工、同步验收、同步交付使用。
老旧小区更新改造，利用现有房屋和公共空间补充配套设施的，按照本市有关规定执行。
-/

/- 限于第一款规定的整体统一规划、建设的住宅区配套设施。
   四个参数分别记录该环节与主体工程是否同步。 -/
def synchronizedWithMainProject (design construction acceptance handover : Bool) : Bool :=
  design && construction && acceptance && handover

theorem synchronizationRequiresAllStages (d c a h : Bool) :
    synchronizedWithMainProject d c a h = true ↔
      d = true ∧ c = true ∧ a = true ∧ h = true := by
  simp [synchronizedWithMainProject, and_assoc]

example : synchronizedWithMainProject true true true true = true := by decide
example : synchronizedWithMainProject true true false true = false := by decide

/- 原文
第二十三条  公共文化设施应当根据其功能、特点，按照国家有关规定，实行免费或者优惠开放；在满足公共文化服务要求的前提下，可以开展与公共文化服务相关联的收费服务。

公共文化设施开放或者提供服务等收取费用的，由发展改革、财政、文化和旅游等部门按照各自职责批准。收取的费用，应当用于公共文化设施的维护、管理和事业发展，不得挪作他用。
-/

/- 范围为公共文化设施拟开展的收费服务，仅检查本条所列的这三项条件。 -/
def paidServiceConditions (publicRequirementsMet related approvedByCompetentDepartments : Bool) : Bool :=
  publicRequirementsMet && related && approvedByCompetentDepartments

theorem paidServiceRequiresApproval (requirements related approved : Bool) :
    paidServiceConditions requirements related approved = true ↔
      requirements = true ∧ related = true ∧ approved = true := by
  simp [paidServiceConditions, and_assoc]

example : paidServiceConditions true true true = true := by decide
example : paidServiceConditions true true false = false := by decide
example : paidServiceConditions true false true = false := by decide

/- 原文
第二十四条  公共文化设施应当根据其功能、特点以及服务对象的需求，合理确定开放时间。开放时间不得少于国家和本市规定的最低时限。鼓励延时开放、错时开放、夜间开放。
公共文化设施在公休日应当开放，在国家法定节假日和学校寒暑假期间应当适当延长开放时间。
-/

/- 调用方按同一考核周期和同一单位提供实际开放时长及两项适用最低时长。
   本定义仅检查最低时限，公休日开放和假期延时要求另行判断。 -/
def minimumOpeningHoursMet (actual nationalMinimum cityMinimum : Nat) : Prop :=
  nationalMinimum ≤ actual ∧ cityMinimum ≤ actual

theorem openingHoursMeetHigherMinimum (actual nationalMinimum cityMinimum : Nat) :
    minimumOpeningHoursMet actual nationalMinimum cityMinimum ↔
      max nationalMinimum cityMinimum ≤ actual := by
  exact Nat.max_le.symm

example : minimumOpeningHoursMet 42 40 42 := by unfold minimumOpeningHoursMet; decide
example : ¬ minimumOpeningHoursMet 41 40 42 := by unfold minimumOpeningHoursMet; decide

end LocalLaw.«北京市».«公共文化服务保障»


/- 《北京市公共文化服务保障条例》
北京市人民代表大会常务委员会 · 索引公布日 2022-09-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
-/

namespace LocalLaw.«北京市».«本级».«北京市公共文化服务保障条例».Extra35

/- 原文
第三十五条　本市传承古都文化，通过公共文化服务展现和阐释文物、历史建筑、历史文化街区、历史河湖水系、城址遗存等历史文化遗产所承载的文化内涵和时代价值。
-/

/- 公共文化服务展现古都遗产职责。通过公共文化服务呈现文物历史建筑历史街区水系及城址遗存的文化价值 -/
def publicCultureHeritagePresentation (publicCulturalService listedHistoricHeritage interpretsCulturalAndContemporaryValue : Bool) : Bool :=
  publicCulturalService && listedHistoricHeritage && interpretsCulturalAndContemporaryValue

theorem publicCultureHeritagePresentationBoundary :
    publicCultureHeritagePresentation true true true = true ∧ publicCultureHeritagePresentation true true false = false := by decide

example : publicCultureHeritagePresentation true true true = true := by decide
example : publicCultureHeritagePresentation true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市公共文化服务保障条例».Extra35
