import Std

/- 《昆明市村务公开条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e5e3132500
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市村务公开条例»

/- 原文
第十七条　村务公开监督小组和民主理财小组成员报酬经村民代表会议讨论确定。
-/

/- 全文。村务公开监督及民主理财组报酬由村民代表会议讨论确定。 -/
def villageGroupCompensation17 (publicAffairsOversightMember democraticFinanceMember villageRepresentativesMeeting deliberationDeterminesPay : Bool) : Bool := (publicAffairsOversightMember || democraticFinanceMember) && villageRepresentativesMeeting && deliberationDeterminesPay
theorem villageGroupCompensation17Positive : villageGroupCompensation17 false true true true = true := rfl
example : villageGroupCompensation17 false true true true = true := rfl
example : villageGroupCompensation17 false true false true = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市村务公开条例»
