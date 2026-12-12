import Std

/- 《广西壮族自治区港口条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区港口条例»

/- 原文
第十三条　港口岸线的使用实行深水深用和节约使用的原则，保护和合理利用岸线资源。申请使用港口岸线应当符合下列条件：
（一）符合港口规划；
（二）建设项目具有合理性并符合国家有关技术标准、规范；
（三）岸线使用无争议；
（四）岸线使用不影响周边港口岸线或者航道使用；
（五）法律、法规规定的其他条件。
-/

/- 港口岸线申请。申请使用港口岸线须符合规划、项目合理性、国家技术标准规范、无争议、不影响周边岸线或航道，以及其他法定条件。 -/
def shorelineCriteria (planning reasonable technical undisputed noShorelineImpact noChannelImpact other : Prop) : Prop :=
  planning ∧ reasonable ∧ technical ∧ undisputed ∧ noShorelineImpact ∧ noChannelImpact ∧ other

theorem approvedCriteriaProtectNeighbors
    (h : shorelineCriteria p r t u s c o) : s ∧ c :=
  ⟨h.2.2.2.2.1, h.2.2.2.2.2.1⟩

example : shorelineCriteria True True True True True True True := by
  unfold shorelineCriteria
  decide

example : ¬ shorelineCriteria True True True True True False True := by
  unfold shorelineCriteria
  decide

/- 原文
第十四条　申请使用港口岸线应当提交下列材料：
（一）港口岸线使用申请书；
（二）申请人的相关资信证明；
（三）具有相应资质的单位编制的建设项目工程可行性研究报告；
（四）港口所在地发展改革部门以及海事管理机构的意见，属于内河港口岸线的需附航道管理部门的意见；
（五）港口设施在港口规划图上的相应位置示意图；
（六）法律、法规规定需要提交的其他材料。
-/

/- 港口岸线申请材料。申请材料包括申请书、资信证明、合格编制单位的可研报告、发改和海事部门意见、规划图位置示意图和其他法定材料；内河岸线还需航道管理部门意见。 -/
def shorelineMaterials (inland application credit qualifiedStudy development maritime channel location other : Prop) : Prop :=
  application ∧ credit ∧ qualifiedStudy ∧ development ∧ maritime ∧ location ∧ other ∧ (inland → channel)

theorem inlandApplicationIncludesChannelOpinion
    (h : shorelineMaterials i a c s d m ch l o) (hi : i) : ch :=
  h.2.2.2.2.2.2.2 hi

example : shorelineMaterials False True True True True True False True True := by
  unfold shorelineMaterials
  decide

example : ¬ shorelineMaterials True True True True True True False True True := by
  unfold shorelineMaterials
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区港口条例»
