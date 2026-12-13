import Std

/- 《六安市文明行为促进条例》
六安市人民代表大会常务委员会 · 索引公布日 2020-10-26，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
-/

namespace LocalLaw.«安徽省».«六安市».«六安市文明行为促进条例»

/- 原文
第二十五条　禁止在医疗服务场所、教育教学活动场所、公共交通工具、公共电梯间和其他禁止吸烟的场所吸烟。
禁止吸烟场所的经营管理单位，应当设置醒目的禁止吸烟标志，对吸烟行为予以劝阻。
-/

/- 禁烟场所经营管理单位的标志设置和劝阻义务。场所属于法定禁烟场所且主体为经营管理单位时，应设置醒目的禁烟标志，并在发生吸烟行为时予以劝阻。 -/
def smokingManagementCompliant
    (prohibitedSite isOperator smokingIncident visibleSign deterred : Bool) : Prop :=
  (prohibitedSite = true ∧ isOperator = true) →
    visibleSign = true ∧ (smokingIncident = true → deterred = true)

theorem smokingIncident_requires_sign_and_deterrence
    {prohibitedSite isOperator smokingIncident visibleSign deterred : Bool}
    (h : smokingManagementCompliant prohibitedSite isOperator smokingIncident visibleSign deterred)
    (hs : prohibitedSite = true) (ho : isOperator = true) (hi : smokingIncident = true) :
    visibleSign = true ∧ deterred = true :=
  ⟨(h ⟨hs, ho⟩).1, (h ⟨hs, ho⟩).2 hi⟩

example : smokingManagementCompliant true true false true false := by
  unfold smokingManagementCompliant
  decide

example : ¬ smokingManagementCompliant true true true true false := by
  unfold smokingManagementCompliant
  decide

end LocalLaw.«安徽省».«六安市».«六安市文明行为促进条例»
