import Std

/-
《北京市实施《中华人民共和国渔业法》办法》 · 1990年9月8日通过，1997年4月15日修正，2007年7月27日修订，2007年9月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
-/

namespace LocalLaw.«北京市».«渔业法实施办法»

/- 原文
第十四条
在密云水库、怀柔水库、官厅水库以及其他重要渔业水域从事捕捞作业的单位和个人应当依法申请领取捕捞许可证。区、县渔政监督管理机构具体负责捕捞许可证的办理。

前款规定的其他重要渔业水域由市渔业行政主管部门向社会公布。
-/

-- 仅判断本条对捕捞作业单位或个人的申请义务，不判断许可证办理或核发结果。
@[reducible]
def mustApplyForFishingPermit (fishing namedReservoir announcedImportantWaters : Bool) : Prop :=
  fishing = true ∧ (namedReservoir = true ∨ announcedImportantWaters = true)

theorem announcedImportantWatersRequireApplication (namedReservoir : Bool) :
    mustApplyForFishingPermit true namedReservoir true := by
  simp [mustApplyForFishingPermit]

example : mustApplyForFishingPermit true true false := by decide
example : ¬ mustApplyForFishingPermit true false false := by decide
example : ¬ mustApplyForFishingPermit false true false := by decide

end LocalLaw.«北京市».«渔业法实施办法»
