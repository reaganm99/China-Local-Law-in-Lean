import Std

/- 《江苏省志愿服务条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-01-15，施行日 2021-03-05
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
-/

namespace LocalLaw.«江苏省».«本级».«江苏省志愿服务条例»

/- 原文
第二十九条　志愿服务经费来源包括：
（一）政府财政支持；
（二）社会捐赠、资助；
（三）其他合法来源。
志愿服务经费应当用于开展志愿服务活动，志愿服务运营管理，为志愿者参与志愿服务活动购买人身意外伤害保险以及提供交通、食宿等必要的开支，任何组织和个人不得侵占、私分、挪用。
志愿服务经费的筹集、使用和管理情况应当向社会公开，并接受政府有关部门、捐赠者、资助者、志愿者以及社会的监督。
-/

/- 经费支出用途与禁止行为。活动开展、运营管理、志愿者意外保险和必要开支属于列举用途，经费不得被侵占、私分或挪用 -/
inductive VolunteerExpense where
  | activity | administration | accidentInsurance | necessaryExpense | other
  deriving DecidableEq

def volunteerExpensePermitted (expense : VolunteerExpense)
    (appropriated privatelyDivided diverted : Bool) : Bool :=
  expense != .other && !appropriated && !privatelyDivided && !diverted

theorem diversion_disqualifies_operating_expense (appropriated privatelyDivided : Bool) :
    volunteerExpensePermitted .administration appropriated privatelyDivided true = false := by
  simp [volunteerExpensePermitted]

example : volunteerExpensePermitted .accidentInsurance false false false = true := by decide
example : volunteerExpensePermitted .necessaryExpense false true false = false := by decide

/- 原文
第四十八条　志愿服务组织违反本条例第十一条第二款规定，违背自然人的意愿将其注册为志愿者的，由民政部门予以警告，责令限期改正；情节严重的，责令限期停止活动，并可以向社会和有关单位通报。
国家公职人员违反本条例第十一条第二款规定，违背自然人的意愿将其注册为志愿者的，依法给予处分。
-/

/- 组织违背意愿注册的行政处理。组织违背自然人意愿注册志愿者时应受警告、责令限期改正，情节严重时另须责令限期停止活动，并可通报 -/
def volunteerOrganizationMeasures (involuntary serious : Bool) : Bool × Bool × Bool × Bool :=
  (involuntary, involuntary, involuntary && serious, involuntary && serious)

theorem serious_involuntary_registration_adds_measures :
    (volunteerOrganizationMeasures true true).2.2 = (true, true) := by decide

example : volunteerOrganizationMeasures true false = (true, true, false, false) := by decide
example : volunteerOrganizationMeasures false true = (false, false, false, false) := by decide

end LocalLaw.«江苏省».«本级».«江苏省志愿服务条例»
