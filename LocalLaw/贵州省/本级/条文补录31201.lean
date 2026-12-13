import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第七条（节选）　依法实行
地方分句中的行为和依据核对
-/
def criteria_560d0390d2af_7 : List String := ["法律依据"]
def meets_560d0390d2af_7 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_560d0390d2af_7.all fun key => reviews "实行" key == some true)
theorem rule_560d0390d2af_7 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_560d0390d2af_7 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_560d0390d2af_7, r "实行" k = some true := by
  simp [meets_560d0390d2af_7, List.all_eq_true, and_assoc]
example : meets_560d0390d2af_7 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_560d0390d2af_7 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_560d0390d2af_7 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_560d0390d2af_7 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_560d0390d2af_7 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第十八条（节选）　依法实行
地方分句中的行为和依据核对
-/
def criteria_ad01ba2e01b0_18 : List String := ["法律依据"]
def meets_ad01ba2e01b0_18 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_ad01ba2e01b0_18.all fun key => reviews "实行" key == some true)
theorem rule_ad01ba2e01b0_18 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ad01ba2e01b0_18 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_ad01ba2e01b0_18, r "实行" k = some true := by
  simp [meets_ad01ba2e01b0_18, List.all_eq_true, and_assoc]
example : meets_ad01ba2e01b0_18 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ad01ba2e01b0_18 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ad01ba2e01b0_18 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_ad01ba2e01b0_18 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_ad01ba2e01b0_18 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第五十二条（节选）　依法处置
地方分句中的行为和依据核对
-/
def criteria_8be41f09ca4b_52 : List String := ["法律依据"]
def meets_8be41f09ca4b_52 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处置" == some true &&
    (criteria_8be41f09ca4b_52.all fun key => reviews "处置" key == some true)
theorem rule_8be41f09ca4b_52 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_8be41f09ca4b_52 a s e r = true ↔ a = true ∧ s = true ∧ e "处置" = some true ∧
    ∀ k ∈ criteria_8be41f09ca4b_52, r "处置" k = some true := by
  simp [meets_8be41f09ca4b_52, List.all_eq_true, and_assoc]
example : meets_8be41f09ca4b_52 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_8be41f09ca4b_52 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_8be41f09ca4b_52 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_8be41f09ca4b_52 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_8be41f09ca4b_52 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第十四条（节选）　及时反馈
地方程序中的时间与方式要求
-/
def criteria_26decd41d314_14 : List String := ["及时"]
def meets_26decd41d314_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "反馈" == some true &&
    (criteria_26decd41d314_14.all fun key => reviews "反馈" key == some true)
theorem rule_26decd41d314_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_26decd41d314_14 a s e r = true ↔ a = true ∧ s = true ∧ e "反馈" = some true ∧
    ∀ k ∈ criteria_26decd41d314_14, r "反馈" k = some true := by
  simp [meets_26decd41d314_14, List.all_eq_true, and_assoc]
example : meets_26decd41d314_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_26decd41d314_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_26decd41d314_14 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_26decd41d314_14 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_26decd41d314_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第五十八条（节选）　依法公告
地方分句中的行为和依据核对
-/
def criteria_99ecb89ee271_58 : List String := ["法律依据"]
def meets_99ecb89ee271_58 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公告" == some true &&
    (criteria_99ecb89ee271_58.all fun key => reviews "公告" key == some true)
theorem rule_99ecb89ee271_58 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_99ecb89ee271_58 a s e r = true ↔ a = true ∧ s = true ∧ e "公告" = some true ∧
    ∀ k ∈ criteria_99ecb89ee271_58, r "公告" k = some true := by
  simp [meets_99ecb89ee271_58, List.all_eq_true, and_assoc]
example : meets_99ecb89ee271_58 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_99ecb89ee271_58 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_99ecb89ee271_58 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_99ecb89ee271_58 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_99ecb89ee271_58 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第十五条（节选）　向社会公告
地方程序中的时间与方式要求
-/
def criteria_41498039b0bb_15 : List String := ["面向社会"]
def meets_41498039b0bb_15 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公告" == some true &&
    (criteria_41498039b0bb_15.all fun key => reviews "公告" key == some true)
theorem rule_41498039b0bb_15 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_41498039b0bb_15 a s e r = true ↔ a = true ∧ s = true ∧ e "公告" = some true ∧
    ∀ k ∈ criteria_41498039b0bb_15, r "公告" k = some true := by
  simp [meets_41498039b0bb_15, List.all_eq_true, and_assoc]
example : meets_41498039b0bb_15 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_41498039b0bb_15 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_41498039b0bb_15 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_41498039b0bb_15 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_41498039b0bb_15 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第一条（节选）　依法处罚
地方分句中的行为和依据核对
-/
def criteria_7470114e96e0_1 : List String := ["法律依据"]
def meets_7470114e96e0_1 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处罚" == some true &&
    (criteria_7470114e96e0_1.all fun key => reviews "处罚" key == some true)
theorem rule_7470114e96e0_1 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_7470114e96e0_1 a s e r = true ↔ a = true ∧ s = true ∧ e "处罚" = some true ∧
    ∀ k ∈ criteria_7470114e96e0_1, r "处罚" k = some true := by
  simp [meets_7470114e96e0_1, List.all_eq_true, and_assoc]
example : meets_7470114e96e0_1 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_7470114e96e0_1 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_7470114e96e0_1 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_7470114e96e0_1 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_7470114e96e0_1 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第二十五条（节选）　及时通报
地方程序中的时间与方式要求
-/
def criteria_b1002372d816_25 : List String := ["及时"]
def meets_b1002372d816_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通报" == some true &&
    (criteria_b1002372d816_25.all fun key => reviews "通报" key == some true)
theorem rule_b1002372d816_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b1002372d816_25 a s e r = true ↔ a = true ∧ s = true ∧ e "通报" = some true ∧
    ∀ k ∈ criteria_b1002372d816_25, r "通报" k = some true := by
  simp [meets_b1002372d816_25, List.all_eq_true, and_assoc]
example : meets_b1002372d816_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b1002372d816_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b1002372d816_25 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_b1002372d816_25 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_b1002372d816_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
