import Std

/- 《中国（广西）自由贸易试验区条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2020-09-22，施行日 2020-09-22
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
-/

namespace LocalLaw.«广西壮族自治区».«本级».«中国（广西）自由贸易试验区条例»

/- 原文
第二十二条　自贸试验区内登记设立的市场主体到自贸试验区协同发展区再投资或者开展业务的，可以享受自贸试验区优惠政策，其税收等收益可以由片区与投资地分享。国家另有规定的，从其规定。
-/

/- 第一款。区内登记主体赴协同发展区再投资或开展业务时可适用优惠政策，国家另有规定时依其规定。 -/
def zonePreference (registered reinvests operates nationalOverride : Bool) : Bool :=
  registered && (reinvests || operates) && !nationalOverride

theorem nationalRuleTakesPriority (registered reinvests operates : Bool) :
    zonePreference registered reinvests operates true = false := by
  simp [zonePreference]

example : zonePreference true false true false = true := by decide
example : zonePreference false true false false = false := by decide

/- 原文
第二十三条　自贸试验区内依法保障市场主体进入和退出的自由。市场主体调整在自贸试验区内的投资规模、生产结构或者撤资的，应当依法返还取得的超额财政支持和土地权益，各级各部门应当依法及时办理。对市场主体未能履行投资合同或者协议的，片区管理机构有权按照投资合同或者协议调整给予的优惠政策，收回已配置的资源要素。
-/

/- 第一款第二句。市场主体调整区内投资规模或生产结构，或撤资时，应依法返还所取得的超额财政支持和土地权益。 -/
def investmentReturnTrigger (changesScale changesStructure withdraws : Bool) : Bool :=
  changesScale || changesStructure || withdraws

theorem withdrawalTriggersReturn (changesScale changesStructure : Bool) :
    investmentReturnTrigger changesScale changesStructure true = true := by
  simp [investmentReturnTrigger]

example : investmentReturnTrigger false true false = true := by decide
example : investmentReturnTrigger false false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«中国（广西）自由贸易试验区条例»
