import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第五十条（节选）　依法开展
办理行为及其法定或书面要求
-/
def qualifiedEvent_731d4972a73f_50 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "开展" && verified e "依法" == some true
theorem rule_731d4972a73f_50 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_731d4972a73f_50 i [e] b a v = true ↔
      b e i = true ∧ a e = "开展" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_731d4972a73f_50, and_assoc]
example : qualifiedEvent_731d4972a73f_50 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "开展")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_731d4972a73f_50 5 [1,2] (fun e _ => e == 1) (fun _ => "开展")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_731d4972a73f_50 5 [1] (fun _ _ => true) (fun _ => "开展") (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第三十六条（节选）　依法实施
办理行为及其法定或书面要求
-/
def qualifiedEvent_296239ff5565_36 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "实施" && verified e "依法" == some true
theorem rule_296239ff5565_36 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_296239ff5565_36 i [e] b a v = true ↔
      b e i = true ∧ a e = "实施" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_296239ff5565_36, and_assoc]
example : qualifiedEvent_296239ff5565_36 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "实施")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_296239ff5565_36 5 [1,2] (fun e _ => e == 1) (fun _ => "实施")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_296239ff5565_36 5 [1] (fun _ _ => true) (fun _ => "实施") (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第二十二条（节选）　书面提出
办理行为及其法定或书面要求
-/
def qualifiedEvent_b10fe4d451d5_22 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "提出" && verified e "书面" == some true
theorem rule_b10fe4d451d5_22 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_b10fe4d451d5_22 i [e] b a v = true ↔
      b e i = true ∧ a e = "提出" ∧ v e "书面" = some true := by
  simp [qualifiedEvent_b10fe4d451d5_22, and_assoc]
example : qualifiedEvent_b10fe4d451d5_22 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "提出")
    (fun _ k => some (k == "书面")) = true := by decide
example : qualifiedEvent_b10fe4d451d5_22 5 [1,2] (fun e _ => e == 1) (fun _ => "提出")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_b10fe4d451d5_22 5 [1] (fun _ _ => true) (fun _ => "提出") (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第六条（节选）　依法设置
办理行为及其法定或书面要求
-/
def qualifiedEvent_66632dc0095a_6 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "设置" && verified e "依法" == some true
theorem rule_66632dc0095a_6 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_66632dc0095a_6 i [e] b a v = true ↔
      b e i = true ∧ a e = "设置" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_66632dc0095a_6, and_assoc]
example : qualifiedEvent_66632dc0095a_6 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "设置")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_66632dc0095a_6 5 [1,2] (fun e _ => e == 1) (fun _ => "设置")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_66632dc0095a_6 5 [1] (fun _ _ => true) (fun _ => "设置") (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第七条（节选）　依法核发
办理行为及其法定或书面要求
-/
def qualifiedEvent_07312b78c923_7 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "核发" && verified e "依法" == some true
theorem rule_07312b78c923_7 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_07312b78c923_7 i [e] b a v = true ↔
      b e i = true ∧ a e = "核发" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_07312b78c923_7, and_assoc]
example : qualifiedEvent_07312b78c923_7 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "核发")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_07312b78c923_7 5 [1,2] (fun e _ => e == 1) (fun _ => "核发")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_07312b78c923_7 5 [1] (fun _ _ => true) (fun _ => "核发") (fun _ _ => none) = false := by decide

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第十四条（节选）　依法行使
办理行为及其法定或书面要求
-/
def qualifiedEvent_8dbf4e1cf7ea_14 (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "行使" && verified e "依法" == some true
theorem rule_8dbf4e1cf7ea_14 (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_8dbf4e1cf7ea_14 i [e] b a v = true ↔
      b e i = true ∧ a e = "行使" ∧ v e "依法" = some true := by
  simp [qualifiedEvent_8dbf4e1cf7ea_14, and_assoc]
example : qualifiedEvent_8dbf4e1cf7ea_14 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "行使")
    (fun _ k => some (k == "依法")) = true := by decide
example : qualifiedEvent_8dbf4e1cf7ea_14 5 [1,2] (fun e _ => e == 1) (fun _ => "行使")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_8dbf4e1cf7ea_14 5 [1] (fun _ _ => true) (fun _ => "行使") (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
