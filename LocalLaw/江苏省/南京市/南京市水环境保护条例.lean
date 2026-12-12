import Std

/- 《南京市水环境保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
-/

namespace LocalLaw.«江苏省».«南京市».«南京市水环境保护条例»

/- 原文
第十三条　建设项目按照规定应当征求公众意见的，建设单位应当采取调查、咨询、论证、听证等方式公开征求公众意见，按照规定单独编制公众参与开展情况文件，存档备查。
-/

/- 建设项目公众意见征求和文件留存。依规定应当征求公众意见的建设项目，建设单位应公开征求意见，按规定单独编制公众参与开展情况文件并存档备查。 -/
def participationProcedureMet (required publicConsultation separateRecord archived : Bool) : Bool :=
  !required || (publicConsultation && separateRecord && archived)

theorem separate_record_required (publicConsultation archived : Bool) :
    participationProcedureMet true publicConsultation false archived = false := by
  cases publicConsultation <;> rfl

example : participationProcedureMet true true true true = true := by decide
example : participationProcedureMet true true true false = false := by decide

/- 原文
第十四条　新设、改设、扩大入河排污口，应当按国家和省有关规定，报生态环境主管部门同意。新设、改设、扩大可能影响防洪、供水、堤防安全、河势稳定的入河排污口的，审批时应当征求水务主管部门或者有关流域管理机构的意见。
入河排污口的责任主体应当加强源头治理、排污通道巡查维护和入河排污口整治、规范化建设、维护管理等。无单位认领的排污口应当予以封堵。
-/

/- 入河排污口审批时征求意见的触发条件。新设、改设或者扩大入河排污口，可能影响防洪、供水、堤防安全或河势稳定时，审批应当征求水务主管部门或者有关流域管理机构的意见。 -/
def outletConsultationRequired
    (newOutlet modified expanded floodControl waterSupply leveeSafety riverStability : Bool) : Bool :=
  (newOutlet || modified || expanded) && (floodControl || waterSupply || leveeSafety || riverStability)

theorem expansion_affecting_supply_requires_consultation
    (newOutlet modified floodControl leveeSafety riverStability : Bool) :
    outletConsultationRequired newOutlet modified true floodControl true leveeSafety riverStability = true := by
  cases newOutlet <;> cases modified <;> cases floodControl <;> rfl

example : outletConsultationRequired false true false false false true false = true := by decide
example : outletConsultationRequired true false false false false false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市水环境保护条例»
