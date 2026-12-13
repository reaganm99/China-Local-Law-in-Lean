import Std

/- 《上海市职业病防治条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285c7f741bc0
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
-/

namespace LocalLaw.«上海市».«本级».«上海市职业病防治条例»

/- 原文
第十一条　禁止将有害作业转移给没有相应防护设施的单位。
-/

/- 全文。禁止向无相应防护设施的单位转移有害作业。 -/
def hazardousWorkTransferBan11 (hazardousWork transferToUnit appropriateSafeguards : Bool) : Bool := hazardousWork && transferToUnit && !appropriateSafeguards
theorem hazardousWorkTransferBan11Positive : hazardousWorkTransferBan11 true true false = true := rfl
example : hazardousWorkTransferBan11 true true false = true := rfl
example : hazardousWorkTransferBan11 true true true = false := rfl

end LocalLaw.«上海市».«本级».«上海市职业病防治条例»
