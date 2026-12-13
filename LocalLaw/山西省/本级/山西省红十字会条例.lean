import Std

/- 《山西省红十字会条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-09-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
-/

namespace LocalLaw.«山西省».«本级».«山西省红十字会条例»

/- 原文
第十七条　县级以上红十字会应当发展红十字志愿服务组织和志愿者，规范志愿者管理与服务，组织开展志愿者培训，为志愿服务活动提供必要的条件和保障，维护志愿者的合法权益。
-/

/- 县级以上红十字会志愿服务职责。仅检验活动必要条件和保障与维护志愿者合法权益两项职责 -/
def meetsVolunteerProtectionDuties (activityGuarantees rightsProtected : Bool) : Bool :=
  activityGuarantees && rightsProtected

theorem guaranteesWithoutRightsAreInsufficient :
    meetsVolunteerProtectionDuties true false = false := rfl

example : meetsVolunteerProtectionDuties true true = true := rfl
example : meetsVolunteerProtectionDuties false true = false := rfl

/- 原文
第二十一条　红十字会财产的主要来源：
（一）红十字会会员缴纳的会费；
（二）境内外组织和个人捐赠的款物；
（三）动产和不动产的收入；
（四）人民政府的拨款；
（五）其他合法收入。
红十字会的财产受法律保护，任何组织和个人不得私分、挪用、截留或者侵占。
-/

/- 第二款财产保护。任何组织和个人对红十字会财产实施私分、挪用、截留或侵占中的任一种均触及禁止 -/
def redCrossPropertyConductProhibited
    (redCrossProperty privateDistribution misuse withholding appropriation : Bool) : Bool :=
  redCrossProperty && (privateDistribution || misuse || withholding || appropriation)

theorem withholdingRedCrossPropertyIsProhibited :
    redCrossPropertyConductProhibited true false false true false = true := rfl

example : redCrossPropertyConductProhibited true false true false false = true := rfl
example : redCrossPropertyConductProhibited false false false true false = false := rfl

end LocalLaw.«山西省».«本级».«山西省红十字会条例»
