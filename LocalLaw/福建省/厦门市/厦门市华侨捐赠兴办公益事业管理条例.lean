import Std

/- 《厦门市华侨捐赠兴办公益事业管理条例》
厦门市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612802eeba4490
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市华侨捐赠兴办公益事业管理条例»

/- 原文
第十二条　华侨捐赠兴建公益事业工程项目（以下称侨捐工程）免征城市基础设施配套费和土地使用费。
-/

/- 侨捐工程费用免征。华侨捐赠兴建公益事业工程免征城市基础设施配套费和土地使用费 -/
inductive ProjectFee where
  | infrastructure
  | landUse
  | other
  deriving DecidableEq

def donationProjectExemption (overseasChineseDonation publicWorksConstruction : Bool)
    (fee : ProjectFee) : Bool :=
  overseasChineseDonation && publicWorksConstruction && decide (fee ≠ .other)

theorem eligibleProjectExemptFromLandUseFee :
    donationProjectExemption true true .landUse = true := rfl

example : donationProjectExemption true true .infrastructure = true := rfl
example : donationProjectExemption true false .landUse = false := rfl
example : donationProjectExemption true true .other = false := rfl

end LocalLaw.«福建省».«厦门市».«厦门市华侨捐赠兴办公益事业管理条例»
