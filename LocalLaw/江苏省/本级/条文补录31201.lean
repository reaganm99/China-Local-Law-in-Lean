import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第四十七条（节选）　依法申请
地方分句中的行为和依据核对
-/
def criteria_4b6702646b86_47 : List String := ["法律依据"]
def meets_4b6702646b86_47 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "申请" == some true &&
    (criteria_4b6702646b86_47.all fun key => reviews "申请" key == some true)
theorem rule_4b6702646b86_47 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_4b6702646b86_47 a s e r = true ↔ a = true ∧ s = true ∧ e "申请" = some true ∧
    ∀ k ∈ criteria_4b6702646b86_47, r "申请" k = some true := by
  simp [meets_4b6702646b86_47, List.all_eq_true, and_assoc]
example : meets_4b6702646b86_47 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_4b6702646b86_47 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_4b6702646b86_47 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_4b6702646b86_47 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_4b6702646b86_47 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第二十一条（节选）　主动审查
地方程序中的时间与方式要求
-/
def criteria_9e5d8d8cfb92_21 : List String := ["主动"]
def meets_9e5d8d8cfb92_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "审查" == some true &&
    (criteria_9e5d8d8cfb92_21.all fun key => reviews "审查" key == some true)
theorem rule_9e5d8d8cfb92_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9e5d8d8cfb92_21 a s e r = true ↔ a = true ∧ s = true ∧ e "审查" = some true ∧
    ∀ k ∈ criteria_9e5d8d8cfb92_21, r "审查" k = some true := by
  simp [meets_9e5d8d8cfb92_21, List.all_eq_true, and_assoc]
example : meets_9e5d8d8cfb92_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9e5d8d8cfb92_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9e5d8d8cfb92_21 true true (fun _ => some true) (fun _ k => some (k != "主动")) = false := by decide
example : meets_9e5d8d8cfb92_21 true true (fun _ => some true) (fun _ k => if k == "主动" then none else some true) = false := by decide
example : meets_9e5d8d8cfb92_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第十九条（节选）　定期维护
地方程序中的时间与方式要求
-/
def criteria_0a2b1f5bf235_19 : List String := ["定期"]
def meets_0a2b1f5bf235_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "维护" == some true &&
    (criteria_0a2b1f5bf235_19.all fun key => reviews "维护" key == some true)
theorem rule_0a2b1f5bf235_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0a2b1f5bf235_19 a s e r = true ↔ a = true ∧ s = true ∧ e "维护" = some true ∧
    ∀ k ∈ criteria_0a2b1f5bf235_19, r "维护" k = some true := by
  simp [meets_0a2b1f5bf235_19, List.all_eq_true, and_assoc]
example : meets_0a2b1f5bf235_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0a2b1f5bf235_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0a2b1f5bf235_19 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_0a2b1f5bf235_19 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_0a2b1f5bf235_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第十七条（节选）　定期公布
地方程序中的时间与方式要求
-/
def criteria_00d744c7fbe9_17 : List String := ["定期"]
def meets_00d744c7fbe9_17 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_00d744c7fbe9_17.all fun key => reviews "公布" key == some true)
theorem rule_00d744c7fbe9_17 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_00d744c7fbe9_17 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_00d744c7fbe9_17, r "公布" k = some true := by
  simp [meets_00d744c7fbe9_17, List.all_eq_true, and_assoc]
example : meets_00d744c7fbe9_17 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_00d744c7fbe9_17 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_00d744c7fbe9_17 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_00d744c7fbe9_17 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_00d744c7fbe9_17 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第二十五条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_e69e766c658f_25 : List String := ["符合国家有关规定"]
def meets_e69e766c658f_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_e69e766c658f_25.all fun key => reviews "执行" key == some true)
theorem rule_e69e766c658f_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e69e766c658f_25 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_e69e766c658f_25, r "执行" k = some true := by
  simp [meets_e69e766c658f_25, List.all_eq_true, and_assoc]
example : meets_e69e766c658f_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e69e766c658f_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e69e766c658f_25 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_e69e766c658f_25 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_e69e766c658f_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第四十四条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_87c1b1e47fd8_44 : List String := ["符合国家有关规定"]
def meets_87c1b1e47fd8_44 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_87c1b1e47fd8_44.all fun key => reviews "执行" key == some true)
theorem rule_87c1b1e47fd8_44 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_87c1b1e47fd8_44 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_87c1b1e47fd8_44, r "执行" k = some true := by
  simp [meets_87c1b1e47fd8_44, List.all_eq_true, and_assoc]
example : meets_87c1b1e47fd8_44 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_87c1b1e47fd8_44 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_87c1b1e47fd8_44 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_87c1b1e47fd8_44 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_87c1b1e47fd8_44 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第十二条（节选）　如实登记
地方程序中的时间与方式要求
-/
def criteria_0ff3dfd51d73_12 : List String := ["真实"]
def meets_0ff3dfd51d73_12 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "登记" == some true &&
    (criteria_0ff3dfd51d73_12.all fun key => reviews "登记" key == some true)
theorem rule_0ff3dfd51d73_12 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0ff3dfd51d73_12 a s e r = true ↔ a = true ∧ s = true ∧ e "登记" = some true ∧
    ∀ k ∈ criteria_0ff3dfd51d73_12, r "登记" k = some true := by
  simp [meets_0ff3dfd51d73_12, List.all_eq_true, and_assoc]
example : meets_0ff3dfd51d73_12 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0ff3dfd51d73_12 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0ff3dfd51d73_12 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_0ff3dfd51d73_12 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_0ff3dfd51d73_12 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第九条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_8acff79b0580_9 : List String := ["面向社会"]
def meets_8acff79b0580_9 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_8acff79b0580_9.all fun key => reviews "公布" key == some true)
theorem rule_8acff79b0580_9 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_8acff79b0580_9 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_8acff79b0580_9, r "公布" k = some true := by
  simp [meets_8acff79b0580_9, List.all_eq_true, and_assoc]
example : meets_8acff79b0580_9 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_8acff79b0580_9 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_8acff79b0580_9 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_8acff79b0580_9 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_8acff79b0580_9 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第四十七条（节选）　事先办理
地方程序中的时间与方式要求
-/
def criteria_01a9c73ee46d_47 : List String := ["在相应事项之前"]
def meets_01a9c73ee46d_47 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "办理" == some true &&
    (criteria_01a9c73ee46d_47.all fun key => reviews "办理" key == some true)
theorem rule_01a9c73ee46d_47 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_01a9c73ee46d_47 a s e r = true ↔ a = true ∧ s = true ∧ e "办理" = some true ∧
    ∀ k ∈ criteria_01a9c73ee46d_47, r "办理" k = some true := by
  simp [meets_01a9c73ee46d_47, List.all_eq_true, and_assoc]
example : meets_01a9c73ee46d_47 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_01a9c73ee46d_47 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_01a9c73ee46d_47 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_01a9c73ee46d_47 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_01a9c73ee46d_47 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第三十条（节选）　事先告知
地方程序中的时间与方式要求
-/
def criteria_bad29c58b597_30 : List String := ["在相应事项之前"]
def meets_bad29c58b597_30 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_bad29c58b597_30.all fun key => reviews "告知" key == some true)
theorem rule_bad29c58b597_30 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_bad29c58b597_30 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_bad29c58b597_30, r "告知" k = some true := by
  simp [meets_bad29c58b597_30, List.all_eq_true, and_assoc]
example : meets_bad29c58b597_30 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_bad29c58b597_30 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_bad29c58b597_30 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_bad29c58b597_30 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_bad29c58b597_30 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第六十九条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_f7c43b52ef60_69 : List String := ["符合国家有关规定"]
def meets_f7c43b52ef60_69 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_f7c43b52ef60_69.all fun key => reviews "执行" key == some true)
theorem rule_f7c43b52ef60_69 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f7c43b52ef60_69 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_f7c43b52ef60_69, r "执行" k = some true := by
  simp [meets_f7c43b52ef60_69, List.all_eq_true, and_assoc]
example : meets_f7c43b52ef60_69 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f7c43b52ef60_69 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f7c43b52ef60_69 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_f7c43b52ef60_69 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_f7c43b52ef60_69 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
