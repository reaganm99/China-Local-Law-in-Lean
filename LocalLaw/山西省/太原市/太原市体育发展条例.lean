import Std

/- 《太原市体育发展条例》
太原市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
-/

namespace LocalLaw.«山西省».«太原市».«太原市体育发展条例»

/- 原文
第四十五条　市、县（市、区）人民政府应当打造或者引进国际、国内、区域性知名品牌赛事。积极举办太原马拉松赛、环太原国际公路自行车赛、太原汾河龙舟公开赛等体现本市特色的体育赛事。发挥“全国篮球城市”等品牌作用，举办或者承办相关体育赛事。
-/

/- 第一款品牌赛事。用赛事知名度、地域层级及政府打造或引进的方式判定该赛事是否属于第一款所指品牌赛事工作 -/
inductive BrandEventReach where
  | international | domestic | regional | other
  deriving DecidableEq

def brandEventWork (reach : BrandEventReach)
    (recognized creates introduces : Bool) : Bool :=
  decide (reach ≠ .other) && recognized && (creates || introduces)

theorem eitherMethodForEligibleEvent (reach : BrandEventReach) (h : reach ≠ .other)
    (creates introduces : Bool) :
    brandEventWork reach true creates introduces = (creates || introduces) := by
  simp [brandEventWork, h]

example : brandEventWork .regional true false true = true := by decide
example : brandEventWork .international false true false = false := by decide
example : brandEventWork .domestic true false false = false := by decide

/- 原文
第四十八条　市、县（市、区）人民政府体育行政部门鼓励社会力量组建体育职业俱乐部，支持其举办或者参加各类职业体育联赛，促进职业体育市场化发展。
-/

/- 职业体育联赛支持对象和活动。体育行政部门支持社会力量组建的职业俱乐部举办或者参加职业体育联赛 -/
def professionalLeagueSupport (sociallyFormedProfessionalClub professionalLeague
    organizes participates : Bool) : Bool :=
  sociallyFormedProfessionalClub && professionalLeague && (organizes || participates)

theorem eitherRoleForSocialClub (organizes participates : Bool) :
    professionalLeagueSupport true true organizes participates =
      (organizes || participates) := rfl

example : professionalLeagueSupport true true false true = true := by decide
example : professionalLeagueSupport true false true false = false := by decide
example : professionalLeagueSupport false true true true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市体育发展条例»
