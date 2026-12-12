import Std

/- 《重庆市科学技术普及条例》
重庆市人民代表大会常务委员会 · 索引公布日 2008-12-03
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
-/

namespace LocalLaw.«重庆市».«重庆市科学技术普及条例»

/- 原文
第九条　市、区县（自治县）人民政府应当建立健全由科学技术行政部门和其他有关部门以及社会团体参加的科普工作联席会议制度。科普工作联席会议负责审议科普工作规划和年度计划，统筹协调、研究解决科普工作中的重大问题。
-/

/- 联席会议的参加主体。科学技术行政部门、其他有关部门和社会团体参加科普工作联席会议 -/
def jointMeetingParticipants (scienceAgency otherAgencies socialGroups : Bool) : Bool :=
  scienceAgency && otherAgencies && socialGroups

theorem jointMeetingRequiresAllParticipants (scienceAgency otherAgencies socialGroups : Bool) :
    jointMeetingParticipants scienceAgency otherAgencies socialGroups = true ↔
      scienceAgency = true ∧ otherAgencies = true ∧ socialGroups = true := by
  cases scienceAgency <;> cases otherAgencies <;> cases socialGroups <;> decide

example : jointMeetingParticipants true true true = true := by decide
example : jointMeetingParticipants true true false = false := by decide

/- 原文
第二十四条　市、区县（自治县）人民政府应当将科普经费列入同级财政预算，其年增长幅度应当高于当年同级财政经常性收入的增长幅度。
市人民政府应当对贫困地区和少数民族地区的科普经费予以扶持。
市、区县（自治县）人民政府有关部门应当安排一定的经费用于开展科普活动。
-/

/- 同级科普财政预算及年增长幅度。科普经费列入同级财政预算，年增长幅度严格高于当年同级财政经常性收入的增长幅度 -/
def budgetRequirement (included : Bool) (scienceGrowth revenueGrowth : Int) : Bool :=
  included && decide (revenueGrowth < scienceGrowth)

theorem equalGrowthFailsBudgetRequirement (included : Bool) (growth : Int) :
    budgetRequirement included growth growth = false := by
  simp [budgetRequirement]

example : budgetRequirement true 4 3 = true := by decide
example : budgetRequirement true 3 3 = false := by decide

/- 原文
第二十五条　科普设施建设应当纳入城乡总体规划、土地利用总体规划和投资计划。
-/

/- 科普设施建设规划与投资计划。设施建设应同时纳入城乡总体规划、土地利用总体规划和投资计划 -/
def facilityPlanning (urbanRural landUse investment : Bool) : Bool :=
  urbanRural && landUse && investment

theorem facilityPlanningNeedsInvestmentPlan (urbanRural landUse investment : Bool)
    (h : facilityPlanning urbanRural landUse investment = true) : investment = true := by
  cases investment <;> simp_all [facilityPlanning]

example : facilityPlanning true true true = true := by decide
example : facilityPlanning true true false = false := by decide

/- 原文
第三十二条　擅自拆除、挤占或者挪用财政投资建设的科普设施的，由有关主管部门责令恢复原状或者限期改正，有违法所得的，没收其违法所得；对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
-/

/- 科普设施违规处置时的违法所得没收。擅自拆除、挤占或者挪用财政投资建设的科普设施，且有违法所得的，没收违法所得 -/
def facilityProceedsConfiscation
    (publicFunding unauthorized removed occupied diverted proceeds : Bool) : Bool :=
  publicFunding && unauthorized && (removed || occupied || diverted) && proceeds

theorem confiscationRequiresProceedsAndConduct
    (publicFunding unauthorized removed occupied diverted proceeds : Bool)
    (h : facilityProceedsConfiscation publicFunding unauthorized removed occupied diverted proceeds = true) :
    proceeds = true ∧ (removed = true ∨ occupied = true ∨ diverted = true) := by
  simp only [facilityProceedsConfiscation, Bool.and_eq_true, Bool.or_eq_true] at h
  exact ⟨h.2, h.1.2.elim (fun h' => h'.elim Or.inl (fun hm => Or.inr (Or.inl hm)))
    (fun hd => Or.inr (Or.inr hd))⟩

example : facilityProceedsConfiscation true true false true false true = true := by decide
example : facilityProceedsConfiscation true true false true false false = false := by decide

end LocalLaw.«重庆市».«重庆市科学技术普及条例»
