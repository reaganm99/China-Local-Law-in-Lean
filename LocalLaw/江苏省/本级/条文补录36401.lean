import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第三十九条（节选）　集中查验
办事时间与组织方式的限定
-/
def qualifiedEvent_3add263d9e0c_39 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "查验" && verified e "集中" == some true
theorem rule_3add263d9e0c_39 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_3add263d9e0c_39 i [e] b a v = true ↔
      b e i = true ∧ a e = "查验" ∧ v e "集中" = some true := by
  simp [qualifiedEvent_3add263d9e0c_39, and_assoc]
example : qualifiedEvent_3add263d9e0c_39 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "查验")
    (fun _ k => some (k == "集中")) = true := by decide
example : qualifiedEvent_3add263d9e0c_39 5 [1,2] (fun e _ => e == 1) (fun _ => "查验")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_3add263d9e0c_39 5 [1] (fun _ _ => true) (fun _ => "查验") (fun _ _ => none) = false := by decide

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第三十二条（节选）　同时送交
办事时间与组织方式的限定
-/
def qualifiedEvent_e2fabd448f96_32 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "送交" && verified e "同时" == some true
theorem rule_e2fabd448f96_32 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_e2fabd448f96_32 i [e] b a v = true ↔
      b e i = true ∧ a e = "送交" ∧ v e "同时" = some true := by
  simp [qualifiedEvent_e2fabd448f96_32, and_assoc]
example : qualifiedEvent_e2fabd448f96_32 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "送交")
    (fun _ k => some (k == "同时")) = true := by decide
example : qualifiedEvent_e2fabd448f96_32 5 [1,2] (fun e _ => e == 1) (fun _ => "送交")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_e2fabd448f96_32 5 [1] (fun _ _ => true) (fun _ => "送交") (fun _ _ => none) = false := by decide

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第二十四条（节选）　自行确定
办事时间与组织方式的限定
-/
def qualifiedEvent_59e9445b233c_24 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "确定" && verified e "自行" == some true
theorem rule_59e9445b233c_24 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_59e9445b233c_24 i [e] b a v = true ↔
      b e i = true ∧ a e = "确定" ∧ v e "自行" = some true := by
  simp [qualifiedEvent_59e9445b233c_24, and_assoc]
example : qualifiedEvent_59e9445b233c_24 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "确定")
    (fun _ k => some (k == "自行")) = true := by decide
example : qualifiedEvent_59e9445b233c_24 5 [1,2] (fun e _ => e == 1) (fun _ => "确定")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_59e9445b233c_24 5 [1] (fun _ _ => true) (fun _ => "确定") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
