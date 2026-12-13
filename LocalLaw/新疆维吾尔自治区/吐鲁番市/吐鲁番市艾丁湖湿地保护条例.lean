import Std

/- 《吐鲁番市艾丁湖湿地保护条例》
吐鲁番市人民代表大会常务委员会 · 索引公布日 2024-07-31，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市艾丁湖湿地保护条例»

/- 原文
第一条　为了加强艾丁湖湿地的保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国湿地保护法》《新疆维吾尔自治区湿地保护条例》等法律、法规，结合实际，制定本条例。
-/

/- 立法依据。制定条例的依据列举国家湿地保护法和自治区湿地保护条例 -/
inductive WetlandBasis where
  | nationalWetlandLaw | regionalWetlandRegulation | other
  deriving DecidableEq
def isNamedWetlandBasis (basis : WetlandBasis) : Bool :=
  decide (basis = .nationalWetlandLaw ∨ basis = .regionalWetlandRegulation)

theorem namedWetlandBases : isNamedWetlandBasis .nationalWetlandLaw = true ∧ isNamedWetlandBasis .regionalWetlandRegulation = true := by decide

example : isNamedWetlandBasis .regionalWetlandRegulation = true := by decide
example : isNamedWetlandBasis .other = false := by decide

/- 原文
第十五条　高昌区人民政府林业和草原主管部门应当会同农业农村等有关部门，在艾丁湖湿地周边采取季节牧业和分区轮牧、更新种草、封育改良、停止新垦、防治鼠害等措施，防止草场退化；建立沙生植被保护区、有计划地更新沙生植物，防止沙生植被破坏，恢复湿地生态功能；加强对外来物种的监测管理，采取措施预防和遏制外来有害物种的危害。
-/

/- 草场保护的部门分工。高昌区人民政府林业和草原主管部门会同农业农村等有关部门开展湿地周边草场保护 -/
def grazingCoordination (gaoChangForestryLeads agriculturalDepartmentParticipates : Bool) : Bool :=
  gaoChangForestryLeads && agriculturalDepartmentParticipates

theorem grazingCoordinationSatisfied : grazingCoordination true true = true := rfl

example : grazingCoordination true true = true := by decide
example : grazingCoordination true false = false := by decide

/- 原文
第十六条　高昌区人民政府林业和草原主管部门应当加强艾丁湖湿地野生植物病虫害的监测、防治，维护、改善野生植物种群和分布区系；建立健全野生动物救护机制，对受伤、患病或者被困的野生动物采取紧急救护措施。
-/

/- 野生动物救护机制的建立。高昌区人民政府林业和草原主管部门负责建立健全野生动物救护机制 -/
def rescueMechanismArrangement (gaoChangForestryResponsible mechanismEstablished : Bool) : Bool :=
  gaoChangForestryResponsible && mechanismEstablished

theorem rescueMechanismArrangementSatisfied : rescueMechanismArrangement true true = true := rfl

example : rescueMechanismArrangement true true = true := by decide
example : rescueMechanismArrangement true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市艾丁湖湿地保护条例»
