import Std

/- 《忻州市户外广告设施和招牌设置管理条例》
忻州市人民代表大会常务委员会 · 索引公布日 2023-08-02，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市户外广告设施和招牌设置管理条例»

/- 原文
第十二条　在禁设区范围内，禁止设置户外广告设施，但下列情况除外：
（一）在城市道路及公园景区等公共区域所属范围内，利用交通护栏、路灯杆等公共设施，结合城市风貌适度设置的公益广告；
（二）商业、商务办公、居住建筑的附属商业（底商）设置的橱窗广告；
（三）城市道路规划红线内设置的公交候车亭广告；
（四）市人民政府根据公共利益需要特别批准设置的广告。
-/

/- 禁设区例外。分别检查四类例外的构成条件 -/
def zoneException (publicArea publicFixture fittedPublicService shopWindow roadRedLine
    busShelter publicInterest specialApproval : Bool) : Bool :=
  (publicArea && publicFixture && fittedPublicService) || shopWindow ||
    (roadRedLine && busShelter) || (publicInterest && specialApproval)

def zoneProhibited (inZone exceptionApplies : Bool) : Bool :=
  inZone && !exceptionApplies

theorem exception_prevents_zone_prohibition (inZone : Bool) :
    zoneProhibited inZone true = false := by
  cases inZone <;> rfl

example : zoneProhibited true (zoneException true true true false false false false false) = false := rfl
example : zoneProhibited true (zoneException true true false false true false true false) = true := rfl

/- 原文
第二十二条　户外广告设施版面空置期间，设置人应当通过发布公益广告对空置位置进行覆盖。各类户外广告设施上公益广告刊播比例应当达到30%以上。
-/

/- 空置覆盖与最低刊播比例。空置位置须以公益广告覆盖并满足最低刊播比例 -/
def adDutyMet (vacant covered : Bool) (publicServicePercent : Nat) : Prop :=
  (vacant = true → covered = true) ∧ 30 ≤ publicServicePercent

theorem threshold_requires_vacancy_cover (covered : Bool) :
    adDutyMet true covered 30 ↔ covered = true := by
  simp [adDutyMet]

example : adDutyMet true true 30 := by simp [adDutyMet]
example : ¬ adDutyMet false false 29 := by simp [adDutyMet]

end LocalLaw.«山西省».«忻州市».«忻州市户外广告设施和招牌设置管理条例»
