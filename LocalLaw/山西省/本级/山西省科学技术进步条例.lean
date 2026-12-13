import Std

/- 《山西省科学技术进步条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-09-24，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
-/

namespace LocalLaw.«山西省».«本级».«山西省科学技术进步条例»

/- 原文
第十六条　利用财政性资金设立的高等学校、科学技术研究开发机构等单位应当确定专业队伍、委托独立的专业服务机构或者采取其他方式，开展科技成果转化工作。
-/

/- 财政性资金设立单位的科技成果转化。利用财政性资金设立的适用单位，应当通过确定专业队伍、委托独立专业服务机构或者其他方式开展科技成果转化 -/
def fulfillsConversionDuty (publiclyEstablished coveredInstitution conductsConversion
    professionalTeam independentService otherMethod : Bool) : Bool :=
  !(publiclyEstablished && coveredInstitution) ||
    (conductsConversion && (professionalTeam || independentService || otherMethod))

theorem independentServiceMeetsConversionRequirement (professionalTeam otherMethod : Bool) :
    fulfillsConversionDuty true true true professionalTeam true otherMethod = true := by
  cases professionalTeam <;> cases otherMethod <;> rfl

example : fulfillsConversionDuty true true true false false true = true := rfl
example : fulfillsConversionDuty true true true false false false = false := rfl
example : fulfillsConversionDuty true true false true false false = false := rfl

/- 原文
第四十条　县级以上人民政府引导企业和社会组织完善体现知识、技术等创新要素价值的收益分配机制，提高科学技术人员的收入水平和福利待遇，鼓励事业单位性质的科学技术研究开发机构等在核定的绩效工资总量内绩效工资分配向科研人员倾斜。
-/

/- 事业单位性质科研机构等的绩效工资倾斜。鼓励适用的事业单位性质科研机构等在核定的绩效工资总量内向科研人员倾斜 -/
def encouragesResearchPayTilt (coveredPublicInstitution favorsResearchStaff : Bool)
    (distributedTotal approvedTotal : Nat) : Bool :=
  coveredPublicInstitution && favorsResearchStaff && decide (distributedTotal ≤ approvedTotal)

theorem aboveApprovedTotalOutsideEncouragement (distributedTotal approvedTotal : Nat)
    (exceeds : approvedTotal < distributedTotal) :
    encouragesResearchPayTilt true true distributedTotal approvedTotal = false := by
  have outside : ¬ distributedTotal ≤ approvedTotal := Nat.not_le_of_gt exceeds
  simp [encouragesResearchPayTilt, outside]

example : encouragesResearchPayTilt true true 100 100 = true := by decide
example : encouragesResearchPayTilt true true 101 100 = false := by decide
example : encouragesResearchPayTilt true false 80 100 = false := by decide

end LocalLaw.«山西省».«本级».«山西省科学技术进步条例»
