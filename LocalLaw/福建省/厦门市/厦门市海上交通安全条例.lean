import Std

/- 《厦门市海上交通安全条例》
厦门市人民代表大会常务委员会 · 索引公布日 2017-11-30，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市海上交通安全条例»

/- 原文
第十九条　禁止无船名船号、无船舶证书、无船籍港的船舶以及根据国家规定应当强制报废的船舶在海上航行、作业。
-/

/- 船舶在海上航行、作业的禁止情形。船舶缺少船名船号、证书或船籍港，或者依法应强制报废的，禁止在海上航行、作业。 -/
def navigationOrOperationProhibited (hasNameAndNumber hasCertificate hasRegistryPort
    mandatoryScrapping : Bool) : Bool :=
  !hasNameAndNumber || !hasCertificate || !hasRegistryPort || mandatoryScrapping

theorem mandatoryScrappingProhibitsNavigation (hasNameAndNumber hasCertificate hasRegistryPort : Bool) :
    navigationOrOperationProhibited hasNameAndNumber hasCertificate hasRegistryPort true = true := by
  simp [navigationOrOperationProhibited]

example : navigationOrOperationProhibited true false true false = true := by decide
example : navigationOrOperationProhibited true true true false = false := by decide

/- 原文
第六十条　本条例所称休闲旅游船舶，是指核定载运十二人以下的从事海上旅游、观光、娱乐、运动等休闲活动的船舶，包括游艇、快艇、帆船、摩托艇等，但是不包括休闲渔业船舶。
-/

/- 休闲旅游船舶的法定定义。从事海上休闲活动且核定载运不超过十二人的船舶归入该定义，休闲渔业船舶除外。 -/
def leisureTourismVessel (capacity : Nat) (marineLeisure recreationalFishing : Bool) : Prop :=
  capacity ≤ 12 ∧ marineLeisure = true ∧ recreationalFishing = false

theorem recreationalFishingVesselsExcluded (capacity : Nat) (marineLeisure : Bool) :
    ¬ leisureTourismVessel capacity marineLeisure true := by
  intro classification
  cases classification.2.2

example : leisureTourismVessel 12 true false := by unfold leisureTourismVessel; decide
example : ¬ leisureTourismVessel 13 true false := by unfold leisureTourismVessel; decide
example : ¬ leisureTourismVessel 12 true true := by unfold leisureTourismVessel; decide

end LocalLaw.«福建省».«厦门市».«厦门市海上交通安全条例»
