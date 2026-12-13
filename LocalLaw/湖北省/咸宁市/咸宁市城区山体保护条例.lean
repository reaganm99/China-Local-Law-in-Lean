import Std

/- 《咸宁市城区山体保护条例》
咸宁市人民代表大会常务委员会 · 索引公布日 2018-12-28，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
-/

namespace LocalLaw.«湖北省».«咸宁市».«咸宁市城区山体保护条例»

/- 原文
第二十六条　对破损山体按照“谁管理谁负责、谁建设谁修复、谁破坏谁治理”的原则进行修复治理。
-/

/- 破损山体修复治理的责任归属。按管理、建设、破坏行为分别确定负责、修复和治理职责。 -/
inductive MountainDuty where
  | manageDamage
  | restore
  | remediate
  deriving DecidableEq

def mountainDuties (damaged manager builder damager : Bool) : List MountainDuty :=
  (if damaged && manager then [.manageDamage] else []) ++
  (if damaged && builder then [.restore] else []) ++
  (if damaged && damager then [.remediate] else [])

theorem builder_and_damager_owes_restoration_and_remediation (manager : Bool) :
    MountainDuty.restore ∈ mountainDuties true manager true true ∧
    MountainDuty.remediate ∈ mountainDuties true manager true true := by
  cases manager <;> decide

example : mountainDuties true true false false = [.manageDamage] := rfl
example : mountainDuties true false false false = [] := rfl
example : mountainDuties false true true true = [] := rfl

end LocalLaw.«湖北省».«咸宁市».«咸宁市城区山体保护条例»
