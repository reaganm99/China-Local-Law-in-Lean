import Std

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-07
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市机动车和非道路移动机械排放污染防治条例»

/- 原文
第十一条　机动车排放检验机构应当依法取得资质并遵守下列规定：
（一）按照国家和省规定的联网规范，与生态环境主管部门联网，保证监控设备正常运行，实时传输排放检验数据等信息；
（二）按照规定的排气污染检验方法、技术规范和排放标准进行检验，并且如实出具检验报告；
（三）建立质量、技术管理制度和机动车排气污染检验档案；
（四）法律、法规规定的其他情形。
-/

/- 机动车排放检验机构。以联网、监控设备正常运行和实时传输编码第一项已列义务。 -/
def meetsNetworkDuties (connected operating realTime : Bool) : Bool :=
  connected && operating && realTime

theorem realTimeTransmissionRequired (connected operating realTime : Bool)
    (h : meetsNetworkDuties connected operating realTime = true) : realTime = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : meetsNetworkDuties true true true = true := by decide
example : meetsNetworkDuties true true false = false := by decide

/- 原文
第二十五条　违反本条例规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由市、县（区）人民政府生态环境等主管部门依法予以处罚。
-/

/- 高排放非道路移动机械禁用区域。机械属高排放、实际使用且使用地点位于禁用区时触发本条。 -/
def triggersAreaPenalty (highEmission used inRestrictedArea : Bool) : Bool :=
  highEmission && used && inRestrictedArea

theorem outsideRestrictedArea (highEmission used : Bool) :
    triggersAreaPenalty highEmission used false = false := by
  simp [triggersAreaPenalty]

example : triggersAreaPenalty true true true = true := by decide
example : triggersAreaPenalty true false true = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市机动车和非道路移动机械排放污染防治条例»
