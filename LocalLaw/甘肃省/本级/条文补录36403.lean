import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第五条（节选）　同时使用
办事时间与组织方式的限定
-/
def qualifiedEvent_8ea3a0226edc_5 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "使用" && verified e "同时" == some true
theorem rule_8ea3a0226edc_5 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_8ea3a0226edc_5 i [e] b a v = true ↔
      b e i = true ∧ a e = "使用" ∧ v e "同时" = some true := by
  simp [qualifiedEvent_8ea3a0226edc_5, and_assoc]
example : qualifiedEvent_8ea3a0226edc_5 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "使用")
    (fun _ k => some (k == "同时")) = true := by decide
example : qualifiedEvent_8ea3a0226edc_5 5 [1,2] (fun e _ => e == 1) (fun _ => "使用")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_8ea3a0226edc_5 5 [1] (fun _ _ => true) (fun _ => "使用") (fun _ _ => none) = false := by decide

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第三十条（节选）　分别组建
办事时间与组织方式的限定
-/
def qualifiedEvent_02d3bc83e797_30 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "组建" && verified e "分别" == some true
theorem rule_02d3bc83e797_30 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_02d3bc83e797_30 i [e] b a v = true ↔
      b e i = true ∧ a e = "组建" ∧ v e "分别" = some true := by
  simp [qualifiedEvent_02d3bc83e797_30, and_assoc]
example : qualifiedEvent_02d3bc83e797_30 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "组建")
    (fun _ k => some (k == "分别")) = true := by decide
example : qualifiedEvent_02d3bc83e797_30 5 [1,2] (fun e _ => e == 1) (fun _ => "组建")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_02d3bc83e797_30 5 [1] (fun _ _ => true) (fun _ => "组建") (fun _ _ => none) = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第三条（节选）　统一编制
办事时间与组织方式的限定
-/
def qualifiedEvent_42a50e4b00ba_3 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "编制" && verified e "统一" == some true
theorem rule_42a50e4b00ba_3 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_42a50e4b00ba_3 i [e] b a v = true ↔
      b e i = true ∧ a e = "编制" ∧ v e "统一" = some true := by
  simp [qualifiedEvent_42a50e4b00ba_3, and_assoc]
example : qualifiedEvent_42a50e4b00ba_3 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "编制")
    (fun _ k => some (k == "统一")) = true := by decide
example : qualifiedEvent_42a50e4b00ba_3 5 [1,2] (fun e _ => e == 1) (fun _ => "编制")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_42a50e4b00ba_3 5 [1] (fun _ _ => true) (fun _ => "编制") (fun _ _ => none) = false := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第二十九条（节选）　集中开展
办事时间与组织方式的限定
-/
def qualifiedEvent_42a50e4b00ba_29 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "集中" == some true
theorem rule_42a50e4b00ba_29 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_42a50e4b00ba_29 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "集中" = some true := by
  simp [qualifiedEvent_42a50e4b00ba_29, and_assoc]
example : qualifiedEvent_42a50e4b00ba_29 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "集中")) = true := by decide
example : qualifiedEvent_42a50e4b00ba_29 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_42a50e4b00ba_29 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
