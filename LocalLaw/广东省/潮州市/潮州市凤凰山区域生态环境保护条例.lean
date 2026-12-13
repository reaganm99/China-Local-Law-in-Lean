import Std

/- 《潮州市凤凰山区域生态环境保护条例》
潮州市人民代表大会常务委员会 · 索引公布日 2020-10-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
-/

namespace LocalLaw.«广东省».«潮州市».«潮州市凤凰山区域生态环境保护条例»

/- 原文
第四条　市、县（区）人民政府对凤凰山区域生态环境保护工作负责，依照本条例和相关法律、法规的规定，负责本辖区内凤凰山区域生态环境保护的工作：
（一）组织编制凤凰山区域生态环境保护规划；
（二）组织实施凤凰山区域生态环境具体保护措施；
（三）凤凰山区域生态资源的普查、评估、建档等管理工作；
（四）组织建设、维护和管理凤凰山区域重大基础设施和公共设施；
（五）本辖区内公共环境卫生、旅游秩序管理等工作；
（六）组织落实生态补偿等有关制度和措施；
（七）凤凰山区域植树造林、林地保护、森林采伐、野生动植物保护、森林病虫害防治和森林防火等工作；
（八）法律法规或上级人民政府规定的其他职责。
凤凰山区域内的镇级人民政府根据上级人民政府的统一部署，依照本条例和相关法律法规的规定，负责本辖区内凤凰山区域生态环境保护工作。
凤凰山区域内的村（居）民委员会协助人民政府及有关部门做好生态环境保护工作，组织、动员村民、居民参与生态环境保护。
-/

/- 村（居）民委员会的职责。委员会协助政府及有关部门做好保护工作，组织和动员居民参与保护。 -/
def article4Check (assistsGovernmentAndDepartments organizesAndMobilizesResidents : Bool) : Bool :=
  assistsGovernmentAndDepartments && organizesAndMobilizesResidents

theorem communityDutiesIncludeGovernmentAssistance organizesAndMobilizesResidents :
    article4Check false organizesAndMobilizesResidents = false := rfl

example : article4Check true true = true := rfl
example : article4Check false true = false := rfl

/- 原文
第二十四条　市、县（区）人民政府应当组织应急管理、林业、农业农村、水务、自然资源、住房和城乡建设等有关主管部门制定森林火灾、林业农业有害生物灾害、滑坡、泥石流、崩塌等灾害的防治措施及应急预案。
-/

/- 市、县（区）政府组织制定的文件。政府应组织有关主管部门制定灾害防治措施及应急预案。 -/
def article24Check (preventionAndControlMeasures emergencyPlans : Bool) : Bool :=
  preventionAndControlMeasures && emergencyPlans

theorem disasterPreparationIncludesPreventionMeasures emergencyPlans :
    article24Check false emergencyPlans = false := rfl

example : article24Check true true = true := rfl
example : article24Check false true = false := rfl

end LocalLaw.«广东省».«潮州市».«潮州市凤凰山区域生态环境保护条例»
