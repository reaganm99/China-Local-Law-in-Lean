import Std

/- 《深圳市实施《中华人民共和国人民调解法》办法》
深圳市人民代表大会常务委员会 · 索引公布日 2012-02-20
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市实施《中华人民共和国人民调解法》办法»

/- 原文
第二十条　本办法所称的区，含光明、坪山、龙华、大鹏新区等管理区。
-/

/- 办法所称区的外延。本办法所称区包括光明、坪山、龙华和大鹏新区等管理区。 -/
inductive MediationArea where
  | district | guangming | pingshan | longhua | dapeng | other
  deriving DecidableEq

def countsAsDistrict (area : MediationArea) (otherManagementArea : Bool) : Bool :=
  match area with
  | .other => otherManagementArea
  | _ => true

theorem listed_management_areas_count_as_districts :
    countsAsDistrict .guangming false = true ∧
    countsAsDistrict .pingshan false = true ∧
    countsAsDistrict .longhua false = true ∧
    countsAsDistrict .dapeng false = true := by decide

example : countsAsDistrict .other true = true := by decide
example : countsAsDistrict .other false = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市实施《中华人民共和国人民调解法》办法»
