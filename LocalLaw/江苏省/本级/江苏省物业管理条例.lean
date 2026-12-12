import Std

/- 《江苏省物业管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
-/

namespace LocalLaw.«江苏省».«本级».«江苏省物业管理条例»

/- 原文
第十三条　符合下列条件之一的，应当召开首次业主大会或者业主代表大会（以下统称业主大会）会议：
（一）物业管理区域内房屋出售并交付使用的建筑面积达到百分之五十以上的；
（二）物业管理区域内业主已入住户数的比例达到百分之五十以上的。
-/

/- 物业管理区域内首次业主大会会议，两类比例以非零分母计算。已出售并交付的建筑面积比例或业主已入住户数比例达到百分之五十，任一项成立即应当召开。 -/
def article13RequiresFirstMeeting
    (soldAndDeliveredArea totalArea occupiedHouseholds totalHouseholds : Nat) : Bool :=
  (decide (0 < totalArea) && decide (totalArea ≤ 2 * soldAndDeliveredArea)) ||
    (decide (0 < totalHouseholds) && decide (totalHouseholds ≤ 2 * occupiedHouseholds))

theorem article13ExactHalfAreaSuffices (soldAndDeliveredArea occupiedHouseholds totalHouseholds : Nat)
    (positive : 0 < 2 * soldAndDeliveredArea) :
    article13RequiresFirstMeeting soldAndDeliveredArea (2 * soldAndDeliveredArea)
      occupiedHouseholds totalHouseholds = true := by
  simp [article13RequiresFirstMeeting, positive]

example : article13RequiresFirstMeeting 49 100 50 100 = true := by decide
example : article13RequiresFirstMeeting 49 100 49 100 = false := by decide

/- 原文
第三十二条　  住宅物业的建设单位，应当通过招投标的方式选聘物业服务企业。
投标人少于三个或者住宅规模建筑面积小于三万平方米的，经物业所在地的县（市、区）物业管理行政主管部门批准，可以采用协议方式选聘物业服务企业。
建设单位应当提供前期物业管理开办费，用于购买物业办公设备等固定资产。所购资产归全体业主所有，由物业服务企业使用。
-/

/- 住宅物业建设单位选聘物业服务企业的协议方式例外。投标人少于三人或住宅规模建筑面积小于三万平方米，且经物业所在地主管部门批准，可以协议选聘。 -/
def article32AllowsSelectionByAgreement
    (bidders : Nat) (residentialAreaBelow30000SquareMeters localAuthorityApproved : Bool) : Bool :=
  (decide (bidders < 3) || residentialAreaBelow30000SquareMeters) && localAuthorityApproved

theorem article32ExactThresholdsRequireBidding (localAuthorityApproved : Bool) :
    article32AllowsSelectionByAgreement 3 false localAuthorityApproved = false := by
  simp [article32AllowsSelectionByAgreement]

example : article32AllowsSelectionByAgreement 4 true true = true := by decide
example : article32AllowsSelectionByAgreement 2 false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省物业管理条例»
