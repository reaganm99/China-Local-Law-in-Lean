import Std

/- 《三明市城市园林绿化管理条例》
三明市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
-/

namespace LocalLaw.«福建省».«三明市».«三明市城市园林绿化管理条例»

/- 原文
第八条　编制和修改城市绿地系统规划应当按照国家有关规定，划定各类城市绿地范围控制线（以下简称“绿线”），绿线管理的具体办法由市人民政府制定。
-/

/- 城市绿地系统规划编制和修改。编制或修改时，应按国家规定划定各类城市绿地的绿线。 -/
def greenLineRequirement (drafting revising allCategoriesDelimitedAccordingToNationalRules : Bool) : Prop :=
  (drafting = true ∨ revising = true) → allCategoriesDelimitedAccordingToNationalRules = true

theorem modification_requires_green_lines (drafting revising delimited : Bool)
    (hRevision : revising = true) (hCompliant : greenLineRequirement drafting revising delimited) :
    delimited = true :=
  hCompliant (Or.inr hRevision)

example : greenLineRequirement false true true := by
  unfold greenLineRequirement
  decide

example : ¬ greenLineRequirement false true false := by
  unfold greenLineRequirement
  decide

end LocalLaw.«福建省».«三明市».«三明市城市园林绿化管理条例»
