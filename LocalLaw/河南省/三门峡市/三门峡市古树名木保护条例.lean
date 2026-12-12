import Std

/-
《三门峡市古树名木保护条例》 · 2025-12-25公布，自2026-03-01施行
制定机关　三门峡市人民代表大会常务委员会
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市古树名木保护条例»

/- 原文 · 第九条（全文）
第九条　对古树按照下列标准实行分级保护：
（一）树龄五百年以上的，实行一级保护；
（二）树龄三百年以上不满五百年的，实行二级保护；
（三）树龄一百年以上不满三百年的，实行三级保护。
对名木均实行一级保护，不受树龄限制。
-/

inductive ProtectionLevel where
  | first
  | second
  | third
  deriving DecidableEq

-- 适用于已认定的名木，以及评定树龄等级的非名木树木。
-- excludedForestTree 表示属于第三条所排除的人工培育、以生产木材为主要目的的
-- 商品林中的树木；该排除条件仅用于判断古树，不用于判断名木。
def protectionLevel (age : Nat) (notable excludedForestTree : Bool) :
    Option ProtectionLevel :=
  if notable then some .first
  else if excludedForestTree then none
  else if 500 ≤ age then some .first
  else if 300 ≤ age then some .second
  else if 100 ≤ age then some .third
  else none

theorem notableTreeAlwaysFirstLevel (age : Nat) (excludedForestTree : Bool) :
    protectionLevel age true excludedForestTree = some .first := by
  simp [protectionLevel]

example : protectionLevel 99 false false = none := by decide
example : protectionLevel 100 false false = some .third := by decide
example : protectionLevel 299 false false = some .third := by decide
example : protectionLevel 300 false false = some .second := by decide
example : protectionLevel 499 false false = some .second := by decide
example : protectionLevel 500 false false = some .first := by decide
example : protectionLevel 500 false true = none := by decide
example : protectionLevel 25 true false = some .first := by decide

end LocalLaw.«河南省».«三门峡市».«三门峡市古树名木保护条例»
