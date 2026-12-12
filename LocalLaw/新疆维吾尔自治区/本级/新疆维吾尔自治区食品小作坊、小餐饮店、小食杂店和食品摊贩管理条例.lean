import Std

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例»

/- 原文
第十三条　食品小作坊、小餐饮店、小食杂店实行登记管理，登记证应当载明经营者姓名、商号名称、地址、经营项目、投诉举报电话等信息，登记证有效期为三年。
食品摊贩实行备案管理，备案卡应当载明经营者姓名、经营项目、区域、投诉举报电话等信息，备案卡有效期为一年。
发放登记证、备案卡，不得收取费用。
-/

/- 登记证、备案卡有效期和发放收费。登记证有效期三年，备案卡有效期一年，发放均不得收费。 -/
def issuanceComplies (registration : Bool) (years fee : Nat) : Prop :=
  years = (if registration then 3 else 1) ∧ fee = 0

theorem positiveFeePreventsCompliantIssuance (registration : Bool) (years fee : Nat)
    (positive : 0 < fee) : ¬ issuanceComplies registration years fee :=
  fun compliant => Nat.ne_of_gt positive compliant.2

example : issuanceComplies true 3 0 := by unfold issuanceComplies; decide
example : ¬ issuanceComplies false 3 0 := by unfold issuanceComplies; decide

/- 原文
第二十二条　县（市、区）市场监督管理部门应当对收到的材料进行审查，对符合条件的，应当予以登记，并提供便捷服务，在五个工作日内核发登记证；不符合条件的，不予登记，并在五个工作日内向当事人书面说明理由。
需要进行现场核查的，应当自收到材料之日起二十个工作日内进行核查，符合条件的，予以登记并核发登记证。
县（市、区）市场监督管理部门应当将登记信息通报食品小作坊、小餐饮店、小食杂店所在地的乡（镇）人民政府或者街道办事处。
-/

/- 无需现场核查且符合条件的发证时限。无需现场核查且符合条件的，市场监督管理部门应当在五个工作日内核发登记证。 -/
def ordinaryIssuanceTimely (eligible needsInspection : Bool) (days : Nat) : Prop :=
  eligible = true ∧ needsInspection = false ∧ days ≤ 5

theorem overFiveMissesOrdinaryIssuanceDeadline (eligible needsInspection : Bool)
    (days : Nat) (late : 5 < days) :
    ¬ ordinaryIssuanceTimely eligible needsInspection days :=
  fun timely => Nat.not_le_of_gt late timely.2.2

example : ordinaryIssuanceTimely true false 5 := by unfold ordinaryIssuanceTimely; decide
example : ¬ ordinaryIssuanceTimely true false 6 := by unfold ordinaryIssuanceTimely; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例»
