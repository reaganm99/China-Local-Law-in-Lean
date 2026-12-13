import Std

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
漳州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市市容和环境卫生“门前三包”责任区管理若干规定»

/- 原文
第十五条　县（区）人民政府确定的城市管理主管部门应当加强对责任人落实市容和环境卫生“门前三包”责任区管理情况的监督检查，及时处置违反市容和环境卫生“门前三包”责任区管理规定的行为。
县（区）人民政府确定的城市管理主管部门应当每季度会同街道办事处、镇人民政府，对责任人落实市容和环境卫生“门前三包”责任区管理情况进行监督检查。
-/

/- 第二款季度会同检查。县（区）政府确定的城市管理主管部门每季度会同街道办事处、镇人民政府检查责任落实情况。 -/
def quarterlyInspection (withSubdistrict withTown checkedThisQuarter : Bool) : Prop :=
  withSubdistrict = true ∧ withTown = true ∧ checkedThisQuarter = true

theorem jointQuarterlyInspection (s t c : Bool)
    (hs : s = true) (ht : t = true) (hc : c = true) :
    quarterlyInspection s t c := ⟨hs, ht, hc⟩

example : quarterlyInspection true true true := by unfold quarterlyInspection; decide
example : ¬ quarterlyInspection true false true := by unfold quarterlyInspection; decide

/- 原文
第十六条　市、县（区）人民政府应当建立市容和环境卫生“门前三包”责任区管理实施情况考评制度，考评结果纳入绩效考核内容，对落实市容和环境卫生“门前三包”责任成绩突出的单位和个人给予奖励。
-/

/- 成绩突出者的奖励。市、县（区）人民政府对责任落实成绩突出的单位和个人给予奖励。 -/
def rewardRequirement (outstanding rewarded : Bool) : Prop :=
  outstanding = true → rewarded = true

theorem outstandingUnrewarded (outstanding rewarded : Bool)
    (ho : outstanding = true) (hr : rewarded = false) :
    ¬ rewardRequirement outstanding rewarded := by
  intro compliant
  have awarded := compliant ho
  rw [hr] at awarded
  cases awarded

example : rewardRequirement true true := by unfold rewardRequirement; decide
example : ¬ rewardRequirement true false := by unfold rewardRequirement; decide

end LocalLaw.«福建省».«漳州市».«漳州市市容和环境卫生“门前三包”责任区管理若干规定»
