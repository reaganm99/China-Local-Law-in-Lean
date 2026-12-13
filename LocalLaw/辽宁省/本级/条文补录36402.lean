import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第八条（节选）　自行实施
办事时间与组织方式的限定
-/
def qualifiedEvent_5f807ff1a5ba_8 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "实施" && verified e "自行" == some true
theorem rule_5f807ff1a5ba_8 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_5f807ff1a5ba_8 i [e] b a v = true ↔
      b e i = true ∧ a e = "实施" ∧ v e "自行" = some true := by
  simp [qualifiedEvent_5f807ff1a5ba_8, and_assoc]
example : qualifiedEvent_5f807ff1a5ba_8 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "实施")
    (fun _ k => some (k == "自行")) = true := by decide
example : qualifiedEvent_5f807ff1a5ba_8 5 [1,2] (fun e _ => e == 1) (fun _ => "实施")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_5f807ff1a5ba_8 5 [1] (fun _ _ => true) (fun _ => "实施") (fun _ _ => none) = false := by decide

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第八条（节选）　自行决定
办事时间与组织方式的限定
-/
def qualifiedEvent_6d71afaefa2a_8 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "决定" && verified e "自行" == some true
theorem rule_6d71afaefa2a_8 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_6d71afaefa2a_8 i [e] b a v = true ↔
      b e i = true ∧ a e = "决定" ∧ v e "自行" = some true := by
  simp [qualifiedEvent_6d71afaefa2a_8, and_assoc]
example : qualifiedEvent_6d71afaefa2a_8 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "决定")
    (fun _ k => some (k == "自行")) = true := by decide
example : qualifiedEvent_6d71afaefa2a_8 5 [1,2] (fun e _ => e == 1) (fun _ => "决定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_6d71afaefa2a_8 5 [1] (fun _ _ => true) (fun _ => "决定") (fun _ _ => none) = false := by decide

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第四条（节选）　统一监督
办事时间与组织方式的限定
-/
def qualifiedEvent_bed2fa4b6c06_4 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "监督" && verified e "统一" == some true
theorem rule_bed2fa4b6c06_4 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_bed2fa4b6c06_4 i [e] b a v = true ↔
      b e i = true ∧ a e = "监督" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_bed2fa4b6c06_4, and_assoc]
example : qualifiedEvent_bed2fa4b6c06_4 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "监督")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_bed2fa4b6c06_4 5 [1,2] (fun e _ => e == 1) (fun _ => "监督")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_bed2fa4b6c06_4 5 [1] (fun _ _ => true) (fun _ => "监督") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
