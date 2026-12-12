import Std

/- 《无锡市禁止燃放烟花爆竹条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市禁止燃放烟花爆竹条例»

/- 原文
第五条　各级人民政府、各单位、各新闻宣传机构，应当开展禁止燃放烟花爆竹的宣传教育。
学校和家长有义务对青少年进行禁止燃放烟花爆竹的教育。
-/

/- 宣传教育主体与对象。各级人民政府、各单位、各新闻宣传机构负有宣传教育义务，学校和家长负有面向青少年的教育义务。 -/
def publicityEducationDue (government unit newsOrganization school parent youth : Bool) : Bool :=
  government || unit || newsOrganization || ((school || parent) && youth)

theorem youthEducationAppliesWithoutPublicityRole (school parent : Bool) :
    publicityEducationDue false false false school parent true = (school || parent) ∧
    publicityEducationDue false false false school parent false = false := by
  cases school <;> cases parent <;> decide

example : publicityEducationDue false false true false false false = true := by decide
example : publicityEducationDue false false false false true false = false := by decide
example : publicityEducationDue false false false false true true = true := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市禁止燃放烟花爆竹条例»
