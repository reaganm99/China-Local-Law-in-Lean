import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第三十三条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_38835c5162f5_33 : List String := ["面向社会"]
def meets_38835c5162f5_33 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_38835c5162f5_33.all fun key => reviews "公布" key == some true)
theorem rule_38835c5162f5_33 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_38835c5162f5_33 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_38835c5162f5_33, r "公布" k = some true := by
  simp [meets_38835c5162f5_33, List.all_eq_true, and_assoc]
example : meets_38835c5162f5_33 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_38835c5162f5_33 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_38835c5162f5_33 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_38835c5162f5_33 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_38835c5162f5_33 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第三十九条（节选）　定期编制
地方程序中的时间与方式要求
-/
def criteria_303415c401bf_39 : List String := ["定期"]
def meets_303415c401bf_39 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "编制" == some true &&
    (criteria_303415c401bf_39.all fun key => reviews "编制" key == some true)
theorem rule_303415c401bf_39 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_303415c401bf_39 a s e r = true ↔ a = true ∧ s = true ∧ e "编制" = some true ∧
    ∀ k ∈ criteria_303415c401bf_39, r "编制" k = some true := by
  simp [meets_303415c401bf_39, List.all_eq_true, and_assoc]
example : meets_303415c401bf_39 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_303415c401bf_39 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_303415c401bf_39 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_303415c401bf_39 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_303415c401bf_39 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第五十八条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_bd4abe27c286_58 : List String := ["面向社会"]
def meets_bd4abe27c286_58 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_bd4abe27c286_58.all fun key => reviews "公布" key == some true)
theorem rule_bd4abe27c286_58 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_bd4abe27c286_58 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_bd4abe27c286_58, r "公布" k = some true := by
  simp [meets_bd4abe27c286_58, List.all_eq_true, and_assoc]
example : meets_bd4abe27c286_58 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_bd4abe27c286_58 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_bd4abe27c286_58 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_bd4abe27c286_58 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_bd4abe27c286_58 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第八十二条（节选）　定期发布
地方程序中的时间与方式要求
-/
def criteria_47edc0560861_82 : List String := ["定期"]
def meets_47edc0560861_82 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发布" == some true &&
    (criteria_47edc0560861_82.all fun key => reviews "发布" key == some true)
theorem rule_47edc0560861_82 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_47edc0560861_82 a s e r = true ↔ a = true ∧ s = true ∧ e "发布" = some true ∧
    ∀ k ∈ criteria_47edc0560861_82, r "发布" k = some true := by
  simp [meets_47edc0560861_82, List.all_eq_true, and_assoc]
example : meets_47edc0560861_82 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_47edc0560861_82 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_47edc0560861_82 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_47edc0560861_82 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_47edc0560861_82 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第三十六条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_c63def2813fc_36 : List String := ["面向社会"]
def meets_c63def2813fc_36 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_c63def2813fc_36.all fun key => reviews "公布" key == some true)
theorem rule_c63def2813fc_36 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c63def2813fc_36 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_c63def2813fc_36, r "公布" k = some true := by
  simp [meets_c63def2813fc_36, List.all_eq_true, and_assoc]
example : meets_c63def2813fc_36 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c63def2813fc_36 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c63def2813fc_36 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_c63def2813fc_36 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_c63def2813fc_36 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第二十六条（节选）　依法批准
地方分句中的行为和依据核对
-/
def criteria_ca0bdcdcb82c_26 : List String := ["法律依据"]
def meets_ca0bdcdcb82c_26 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "批准" == some true &&
    (criteria_ca0bdcdcb82c_26.all fun key => reviews "批准" key == some true)
theorem rule_ca0bdcdcb82c_26 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ca0bdcdcb82c_26 a s e r = true ↔ a = true ∧ s = true ∧ e "批准" = some true ∧
    ∀ k ∈ criteria_ca0bdcdcb82c_26, r "批准" k = some true := by
  simp [meets_ca0bdcdcb82c_26, List.all_eq_true, and_assoc]
example : meets_ca0bdcdcb82c_26 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ca0bdcdcb82c_26 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ca0bdcdcb82c_26 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_ca0bdcdcb82c_26 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_ca0bdcdcb82c_26 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第四十七条（节选）　向社会接受
地方程序中的时间与方式要求
-/
def criteria_7efc45a17005_47 : List String := ["面向社会"]
def meets_7efc45a17005_47 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "接受" == some true &&
    (criteria_7efc45a17005_47.all fun key => reviews "接受" key == some true)
theorem rule_7efc45a17005_47 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_7efc45a17005_47 a s e r = true ↔ a = true ∧ s = true ∧ e "接受" = some true ∧
    ∀ k ∈ criteria_7efc45a17005_47, r "接受" k = some true := by
  simp [meets_7efc45a17005_47, List.all_eq_true, and_assoc]
example : meets_7efc45a17005_47 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_7efc45a17005_47 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_7efc45a17005_47 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_7efc45a17005_47 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_7efc45a17005_47 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第二十四条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_3d46e120560d_24 : List String := ["符合国家有关规定"]
def meets_3d46e120560d_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_3d46e120560d_24.all fun key => reviews "执行" key == some true)
theorem rule_3d46e120560d_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_3d46e120560d_24 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_3d46e120560d_24, r "执行" k = some true := by
  simp [meets_3d46e120560d_24, List.all_eq_true, and_assoc]
example : meets_3d46e120560d_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_3d46e120560d_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_3d46e120560d_24 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_3d46e120560d_24 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_3d46e120560d_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第十七条（节选）　如实记录
地方程序中的时间与方式要求
-/
def criteria_0ff6f9b14ffd_17 : List String := ["真实"]
def meets_0ff6f9b14ffd_17 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "记录" == some true &&
    (criteria_0ff6f9b14ffd_17.all fun key => reviews "记录" key == some true)
theorem rule_0ff6f9b14ffd_17 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0ff6f9b14ffd_17 a s e r = true ↔ a = true ∧ s = true ∧ e "记录" = some true ∧
    ∀ k ∈ criteria_0ff6f9b14ffd_17, r "记录" k = some true := by
  simp [meets_0ff6f9b14ffd_17, List.all_eq_true, and_assoc]
example : meets_0ff6f9b14ffd_17 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0ff6f9b14ffd_17 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0ff6f9b14ffd_17 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_0ff6f9b14ffd_17 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_0ff6f9b14ffd_17 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第三十三条（节选）　向社会开展
地方程序中的时间与方式要求
-/
def criteria_e2b9ecad8a81_33 : List String := ["面向社会"]
def meets_e2b9ecad8a81_33 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_e2b9ecad8a81_33.all fun key => reviews "开展" key == some true)
theorem rule_e2b9ecad8a81_33 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e2b9ecad8a81_33 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_e2b9ecad8a81_33, r "开展" k = some true := by
  simp [meets_e2b9ecad8a81_33, List.all_eq_true, and_assoc]
example : meets_e2b9ecad8a81_33 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e2b9ecad8a81_33 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e2b9ecad8a81_33 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_e2b9ecad8a81_33 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_e2b9ecad8a81_33 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第六十一条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_9a97b3fe4cc8_61 : List String := ["符合国家有关规定"]
def meets_9a97b3fe4cc8_61 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_9a97b3fe4cc8_61.all fun key => reviews "执行" key == some true)
theorem rule_9a97b3fe4cc8_61 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9a97b3fe4cc8_61 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_9a97b3fe4cc8_61, r "执行" k = some true := by
  simp [meets_9a97b3fe4cc8_61, List.all_eq_true, and_assoc]
example : meets_9a97b3fe4cc8_61 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9a97b3fe4cc8_61 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9a97b3fe4cc8_61 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_9a97b3fe4cc8_61 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_9a97b3fe4cc8_61 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第四十三条（节选）　按照国家规定实行
地方分句中的行为和依据核对
-/
def criteria_cfdad18b2283_43 : List String := ["符合国家规定"]
def meets_cfdad18b2283_43 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "实行" == some true &&
    (criteria_cfdad18b2283_43.all fun key => reviews "实行" key == some true)
theorem rule_cfdad18b2283_43 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_cfdad18b2283_43 a s e r = true ↔ a = true ∧ s = true ∧ e "实行" = some true ∧
    ∀ k ∈ criteria_cfdad18b2283_43, r "实行" k = some true := by
  simp [meets_cfdad18b2283_43, List.all_eq_true, and_assoc]
example : meets_cfdad18b2283_43 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_cfdad18b2283_43 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_cfdad18b2283_43 true true (fun _ => some true) (fun _ k => some (k != "符合国家规定")) = false := by decide
example : meets_cfdad18b2283_43 true true (fun _ => some true) (fun _ k => if k == "符合国家规定" then none else some true) = false := by decide
example : meets_cfdad18b2283_43 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
