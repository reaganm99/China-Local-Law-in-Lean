import Std

/- 《绵阳市城市市容和环境卫生管理条例》
绵阳市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
-/

namespace LocalLaw.«四川省».«绵阳市».«绵阳市城市市容和环境卫生管理条例»

/- 原文
第六条　本条例规定的行政处罚以及与行政处罚相关的行政强制等职权，除本条例有特别规定的以外，由市容环卫行政主管部门实施。
-/

/- 职权默认归属。对条例规定的处罚及其相关强制等职权，特别规定优先。 -/
def citySanitationDefault (covered special : Bool) : Bool :=
  covered && !special

theorem defaultAuthorityAppliesIff (covered special : Bool) :
    citySanitationDefault covered special = true ↔ covered = true ∧ special = false := by
  cases covered <;> cases special <;> decide

example : citySanitationDefault true false = true := by decide
example : citySanitationDefault true true = false := by decide

end LocalLaw.«四川省».«绵阳市».«绵阳市城市市容和环境卫生管理条例»
