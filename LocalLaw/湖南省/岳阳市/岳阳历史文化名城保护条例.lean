import Std

/- 《岳阳历史文化名城保护条例》
岳阳市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳历史文化名城保护条例»

/- 原文
第十二条　符合下列条件之一且未被确定为历史文化街区的区域，市人民政府可以确定为历史风貌保护区进行保护：
（一）历史建筑集中成片，具有一定规模的；
（二）空间布局、景观形态、建筑形式等较完整地体现岳阳某一历史时期地域文化特点的。
-/

/- 历史风貌保护区的认定裁量。未被确定为历史文化街区的区域，达到成片历史建筑规模条件或较完整体现岳阳特定历史时期地域文化特点的，市人民政府可以认定为历史风貌保护区。 -/
def mayDesignateHistoricCharacterArea
    (historicBlock clusteredAtScale representative : Bool) : Bool :=
  !historicBlock && (clusteredAtScale || representative)

theorem historic_block_exclusion (clusteredAtScale representative : Bool) :
    mayDesignateHistoricCharacterArea true clusteredAtScale representative = false := by
  cases clusteredAtScale <;> cases representative <;> rfl

example : mayDesignateHistoricCharacterArea false false true = true := by decide
example : mayDesignateHistoricCharacterArea false false false = false := by decide

/- 原文
第二十六条　历史建筑的所有权人或者使用人应当合理使用建筑，负责建筑物的保养和安全防范，保持建筑的原有风貌，接受有关部门的指导、检查和监督。
历史建筑的维护和修缮由所有权人负责，维护和修缮应当按市住房和城乡建设部门会同文物主管部门审定的保护方案实施。
-/

/- 历史建筑维护和修缮。历史建筑维护和修缮由所有权人负责，工程应当依据市住建部门会同文物主管部门审定的保护方案实施。 -/
def compliantHistoricRepair (ownerResponsible jointlyReviewedPlan followsPlan : Bool) : Bool :=
  ownerResponsible && jointlyReviewedPlan && followsPlan

theorem repair_requires_reviewed_plan (ownerResponsible followsPlan : Bool) :
    compliantHistoricRepair ownerResponsible false followsPlan = false := by
  cases ownerResponsible <;> cases followsPlan <;> rfl

example : compliantHistoricRepair true true true = true := by decide
example : compliantHistoricRepair true true false = false := by decide

end LocalLaw.«湖南省».«岳阳市».«岳阳历史文化名城保护条例»
