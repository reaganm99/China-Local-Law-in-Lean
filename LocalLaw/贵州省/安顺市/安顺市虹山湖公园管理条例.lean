import Std

/- 《安顺市虹山湖公园管理条例》
安顺市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
-/

namespace LocalLaw.«贵州省».«安顺市».«安顺市虹山湖公园管理条例»

/- 原文
第二十条　虹山湖公园管理机构协助有关行政主管部门，加强虹山湖公园内的造林绿化和病虫害防治工作，保护好植被和野生动植物物种的生长、栖息和繁衍环境。
在虹山湖公园内采集植物物种、标本、植物繁殖材料的，应当经有关行政主管部门审批，在指定的范围、地点限量采集。
-/

/- 第二款的园内采集行政审批和范围限制。园内采集须经有关行政主管部门审批且在指定范围、地点限量开展。 -/
def collectionMeetsAdministrativeConditions
    (approved withinDesignatedScope atDesignatedSite withinQuota : Bool) : Bool :=
  approved && withinDesignatedScope && atDesignatedSite && withinQuota

theorem collectionNeedsApproval (withinDesignatedScope atDesignatedSite withinQuota : Bool) :
    collectionMeetsAdministrativeConditions false withinDesignatedScope
      atDesignatedSite withinQuota = false := rfl

example : collectionMeetsAdministrativeConditions true true true true = true := rfl
example : collectionMeetsAdministrativeConditions true true false true = false := rfl

end LocalLaw.«贵州省».«安顺市».«安顺市虹山湖公园管理条例»
