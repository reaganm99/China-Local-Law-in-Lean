import Std

/- 《娄底市农村住房建设管理条例》
娄底市人民代表大会常务委员会 · 索引公布日 2026-10-22，施行日 2026-10-22
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
-/

namespace LocalLaw.«湖南省».«娄底市».«娄底市农村住房建设管理条例»

/- 原文
第二十条　未经批准和定位放线，村民不得建设住房。
未经批准建设住房的，供水、供电、供气单位不得提供用水、用电、用气服务。
农村建筑工匠或者建筑施工企业应当严格按照定位放线位置、设计图纸、施工技术标准和操作规程施工，做好施工记录，保留施工资料。
-/

/- 第一款，村民建房前置条件。村民建设住房须经批准及定位放线。 -/
def article20Ready (approved settingOutComplete : Bool) : Bool :=
  approved && settingOutComplete

theorem article20_both_prerequisites (approved positioned : Bool) :
    article20Ready approved positioned = true ↔ approved = true ∧ positioned = true := by
  cases approved <;> cases positioned <;> decide

example : article20Ready true true = true := by decide
example : article20Ready true false = false := by decide

/- 原文
第二十六条　除依法不得拆除的情形外，村民原址改建住房的，应当在入住新房后六个月内拆除超出批准用地面积的原有住房；异地新建住房或者已经享受政府安置的，应当在入住新房后六个月内拆除原有住房。
-/

/- 异地新建或享受政府安置时原有住房拆除。除依法不得拆除情形外，自入住新房起六个月内拆除原有住房。 -/
def article26Compliant
    (prohibitedToDemolish relocated governmentResettled demolished : Bool)
    (monthsFromMoveIn : Nat) : Bool :=
  prohibitedToDemolish || !(relocated || governmentResettled) ||
    (demolished && decide (monthsFromMoveIn ≤ 6))

theorem article26_month_six_is_in_time :
    article26Compliant false true false true 6 = true := by decide

example : article26Compliant true true false false 7 = true := by decide
example : article26Compliant false false true true 7 = false := by decide

/- 原文
第二十七条　下列原有宅基地，除依法不得拆除旧房的情形外，集体经济组织应当依法予以收回：
（一）已经异地新建住房的；
（二）已经享受政府安置的；
（三）住房已经灭失且宅基地使用权人已经死亡的；
（四）依法应当收回的其他情形。
-/

/- 原有宅基地收回第一至三项。依法不得拆除旧房时适用例外。第三项须住房已灭失且使用权人已死亡。 -/
def article27RecoveryRequired
    (protectedHouse relocated governmentResettled houseLost holderDeceased : Bool) : Bool :=
  !protectedHouse && (relocated || governmentResettled || (houseLost && holderDeceased))

theorem article27_loss_and_death (lost deceased : Bool) :
    article27RecoveryRequired false false false lost deceased = (lost && deceased) := by rfl

example : article27RecoveryRequired false false false true true = true := by decide
example : article27RecoveryRequired true true true true true = false := by decide

end LocalLaw.«湖南省».«娄底市».«娄底市农村住房建设管理条例»
