import Std

/- 《云浮市生活垃圾分类管理条例》
云浮市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市生活垃圾分类管理条例»

/- 原文
第二十一条　农村生活垃圾收集点的建设，由村民委员会根据村民聚居区的分布情况和农村生活垃圾分类收集的实际需要等情况，按照生活垃圾分类标准和就近便利原则提出有害垃圾专门收集点、体积较大废弃物品专门收集点和厨余垃圾、其他垃圾收集点等的设置方案，由县（市、区）人民政府环境卫生主管部门和生活垃圾分类投放管理责任人按照相关规划、国家和省的有关技术标准和要求科学合理设置。
-/

/- 农村生活垃圾收集点的设点程序。区分村民委员会提出方案与县级环境卫生主管部门、投放管理责任人设置收集点。 -/
def villageSiteProposal (villageCommittee hazardous bulky foodWaste otherWaste : Bool) : Bool :=
  villageCommittee && hazardous && bulky && foodWaste && otherWaste

def compliantRuralSiteSetup (proposal sanitationDepartment responsibleManager planning standards : Bool) : Bool :=
  proposal && sanitationDepartment && responsibleManager && planning && standards

theorem villageProposalWithRequiredPointTypes (sanitationDepartment responsibleManager planning standards : Bool) :
    compliantRuralSiteSetup (villageSiteProposal true true true true true)
      sanitationDepartment responsibleManager planning standards =
        (sanitationDepartment && responsibleManager && planning && standards) := rfl

example : compliantRuralSiteSetup (villageSiteProposal true true true true true) true true true true = true := rfl
example : compliantRuralSiteSetup (villageSiteProposal true true false true true) true true true true = false := rfl
example : compliantRuralSiteSetup (villageSiteProposal true true true true true) true false true true = false := rfl

end LocalLaw.«广东省».«云浮市».«云浮市生活垃圾分类管理条例»
