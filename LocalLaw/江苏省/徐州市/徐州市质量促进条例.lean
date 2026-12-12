import Std

/- 《徐州市质量促进条例》
徐州市人民代表大会常务委员会 · 索引公布日 2018-09-28，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市质量促进条例»

/- 原文
第七条　市、县（市）、区人民政府应当加强对质量工作的组织领导，履行下列质量促进工作职责：
（一）将质量促进工作纳入国民经济和社会发展规划，制定质量发展政策、规划和年度工作计划；
（二）建设适应经济社会发展需求的标准、计量、认证认可、检验检测等质量基础设施；
（三）建立质量人才培养、引进和管理的引导机制与支持政策；
（四）建立财政保障和激励机制；
（五）建立和完善质量考评机制；
（六）依法开展其他质量促进工作。
-/

/- 第七条第一至五项所列职责。核对规划与年度计划、基础设施、人才政策、财政激励和考评五组明列事项。 -/
def listedQualityDuties (planning infrastructure talent funding appraisal : Bool) : Bool :=
  planning && infrastructure && talent && funding && appraisal

theorem listedQualityDuties_when_all :
    listedQualityDuties true true true true true = true := by decide

example : listedQualityDuties true true true true true = true := by decide
example : listedQualityDuties true true true false true = false := by decide

/- 原文
第九条　行业协会以及其他组织应当履行下列责任:
（一）开展质量宣传教育，提高行业组织质量意识；
（二）为企事业单位、会员或者组织成员单位提供质量、标准、品牌、人才、信用体系建设等方面的服务；
（三）受理行业内质量投诉，调解质量纠纷；
（四）建立行业经营自律规范、自律公约和职业道德准则，履行社会责任；
（五）法律、法规规定的其他质量工作。
-/

/- 第九条第三项。行业协会等组织在行业内质量争议处理中承担投诉受理与纠纷调解两项责任。 -/
def qualityComplaintDuty (acceptsComplaints mediatesDisputes : Bool) : Bool :=
  acceptsComplaints && mediatesDisputes

theorem qualityComplaintDuty_requires_mediation (acceptsComplaints : Bool) :
    qualityComplaintDuty acceptsComplaints false = false := by
  cases acceptsComplaints <;> decide

example : qualityComplaintDuty true true = true := by decide
example : qualityComplaintDuty false true = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市质量促进条例»
