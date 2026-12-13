import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第四条（节选）　统一规划
办事时间与组织方式的限定
-/
def qualifiedEvent_39abc3102604_4 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "规划" && verified e "统一" == some true
theorem rule_39abc3102604_4 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_39abc3102604_4 i [e] b a v = true ↔
      b e i = true ∧ a e = "规划" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_39abc3102604_4, and_assoc]
example : qualifiedEvent_39abc3102604_4 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "规划")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_39abc3102604_4 5 [1,2] (fun e _ => e == 1) (fun _ => "规划")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_39abc3102604_4 5 [1] (fun _ _ => true) (fun _ => "规划") (fun _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第十二条（节选）　统一管理
办事时间与组织方式的限定
-/
def qualifiedEvent_1ea174deb3c7_12 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "管理" && verified e "统一" == some true
theorem rule_1ea174deb3c7_12 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_1ea174deb3c7_12 i [e] b a v = true ↔
      b e i = true ∧ a e = "管理" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_1ea174deb3c7_12, and_assoc]
example : qualifiedEvent_1ea174deb3c7_12 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "管理")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_1ea174deb3c7_12 5 [1,2] (fun e _ => e == 1) (fun _ => "管理")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_1ea174deb3c7_12 5 [1] (fun _ _ => true) (fun _ => "管理") (fun _ _ => none) = false := by decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第五十一条（节选）　定期召开
办事时间与组织方式的限定
-/
def qualifiedEvent_af4a7468d5b3_51 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "召开" && verified e "定期" == some true
theorem rule_af4a7468d5b3_51 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_af4a7468d5b3_51 i [e] b a v = true ↔
      b e i = true ∧ a e = "召开" ∧ v e "定期" = some true := by
  simp [qualifiedEvent_af4a7468d5b3_51, and_assoc]
example : qualifiedEvent_af4a7468d5b3_51 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "召开")
    (fun _ k => some (k == "定期")) = true := by decide
example : qualifiedEvent_af4a7468d5b3_51 5 [1,2] (fun e _ => e == 1) (fun _ => "召开")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_af4a7468d5b3_51 5 [1] (fun _ _ => true) (fun _ => "召开") (fun _ _ => none) = false := by decide

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第十六条（节选）　集中行使行政许可权
办事时间与组织方式的限定
-/
def qualifiedEvent_b978bc9677f3_16 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "行使行政许可权" && verified e "集中" == some true
theorem rule_b978bc9677f3_16 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_b978bc9677f3_16 i [e] b a v = true ↔
      b e i = true ∧ a e = "行使行政许可权" ∧ v e "集中" = some true := by
  simp [qualifiedEvent_b978bc9677f3_16, and_assoc]
example : qualifiedEvent_b978bc9677f3_16 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "行使行政许可权")
    (fun _ k => some (k == "集中")) = true := by decide
example : qualifiedEvent_b978bc9677f3_16 5 [1,2] (fun e _ => e == 1) (fun _ => "行使行政许可权")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_b978bc9677f3_16 5 [1] (fun _ _ => true) (fun _ => "行使行政许可权") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
