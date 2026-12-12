import Std

/- 《杭州市环境噪声管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-10-13，施行日 2026-10-13
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市环境噪声管理条例»

/- 原文
第二条　本条例所称噪声，是指在工业生产、建筑施工、交通运输和社会生活中所产生的干扰周围生活环境的声音。
本条例所称噪声污染，是指超过噪声排放标准或者未依法采取防控措施产生噪声，并干扰他人正常生活、工作和学习的现象。
-/

/- 噪声污染的判定。超标排放或未依法防控产生噪声，还须干扰他人正常生活、工作和学习 -/
def article2NoisePollution (exceedsStandard noLawfulControl interference : Bool) : Bool :=
  (exceedsStandard || noLawfulControl) && interference

theorem article2_interference_required (exceedsStandard noLawfulControl : Bool) :
    article2NoisePollution exceedsStandard noLawfulControl false = false := by
  cases exceedsStandard <;> cases noLawfulControl <;> rfl

example : article2NoisePollution false true true = true := by decide
example : article2NoisePollution false false true = false := by decide

/- 原文
第二十四条　除抢修抢险作业外，禁止在噪声敏感建筑物集中区域内使用夯扩机、蒸汽桩机、锤击桩机等高噪声设备。因特殊地质条件限制确需使用的，不得在法定休息日、节假日的全天以及工作日的十二时至十四时、十八时至次日八时进行作业。
-/

/- 噪声敏感建筑物集中区域内的高噪声设备作业。抢修抢险作业除外，其他作业只有因特殊地质条件限制确需使用且避开法定禁作时段时才符合本条限制 -/
def article24Prohibited
    (inSensitiveArea highNoiseEquipment emergency geologicalNeed restrictedPeriod : Bool) : Bool :=
  inSensitiveArea && highNoiseEquipment && !emergency &&
    (!geologicalNeed || restrictedPeriod)

theorem article24_restricted_period_applies (geologicalNeed : Bool) :
    article24Prohibited true true false geologicalNeed true = true := by
  cases geologicalNeed <;> rfl

example : article24Prohibited true true false false false = true := by decide
example : article24Prohibited true true false true false = false := by decide
example : article24Prohibited true true true false true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市环境噪声管理条例»
