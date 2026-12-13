import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第三十三条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_b244498400a5_33 : List String := ["面向社会"]
def meets_b244498400a5_33 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_b244498400a5_33.all fun key => reviews "公布" key == some true)
theorem rule_b244498400a5_33 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b244498400a5_33 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_b244498400a5_33, r "公布" k = some true := by
  simp [meets_b244498400a5_33, List.all_eq_true, and_assoc]
example : meets_b244498400a5_33 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b244498400a5_33 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b244498400a5_33 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_b244498400a5_33 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_b244498400a5_33 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第四十一条（节选）　依法查处
地方分句中的行为和依据核对
-/
def criteria_4726bd58a5b3_41 : List String := ["法律依据"]
def meets_4726bd58a5b3_41 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "查处" == some true &&
    (criteria_4726bd58a5b3_41.all fun key => reviews "查处" key == some true)
theorem rule_4726bd58a5b3_41 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_4726bd58a5b3_41 a s e r = true ↔ a = true ∧ s = true ∧ e "查处" = some true ∧
    ∀ k ∈ criteria_4726bd58a5b3_41, r "查处" k = some true := by
  simp [meets_4726bd58a5b3_41, List.all_eq_true, and_assoc]
example : meets_4726bd58a5b3_41 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_4726bd58a5b3_41 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_4726bd58a5b3_41 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_4726bd58a5b3_41 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_4726bd58a5b3_41 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第十八条（节选）　及时公布
地方程序中的时间与方式要求
-/
def criteria_6697d04bee62_18 : List String := ["及时"]
def meets_6697d04bee62_18 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_6697d04bee62_18.all fun key => reviews "公布" key == some true)
theorem rule_6697d04bee62_18 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_6697d04bee62_18 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_6697d04bee62_18, r "公布" k = some true := by
  simp [meets_6697d04bee62_18, List.all_eq_true, and_assoc]
example : meets_6697d04bee62_18 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_6697d04bee62_18 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_6697d04bee62_18 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_6697d04bee62_18 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_6697d04bee62_18 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第二十三条（节选）　如实提供
地方程序中的时间与方式要求
-/
def criteria_6697d04bee62_23 : List String := ["真实"]
def meets_6697d04bee62_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_6697d04bee62_23.all fun key => reviews "提供" key == some true)
theorem rule_6697d04bee62_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_6697d04bee62_23 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_6697d04bee62_23, r "提供" k = some true := by
  simp [meets_6697d04bee62_23, List.all_eq_true, and_assoc]
example : meets_6697d04bee62_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_6697d04bee62_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_6697d04bee62_23 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_6697d04bee62_23 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_6697d04bee62_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第二十三条（节选）　无偿提供
地方程序中的时间与方式要求
-/
def criteria_030df7071791_23 : List String := ["无偿"]
def meets_030df7071791_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_030df7071791_23.all fun key => reviews "提供" key == some true)
theorem rule_030df7071791_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_030df7071791_23 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_030df7071791_23, r "提供" k = some true := by
  simp [meets_030df7071791_23, List.all_eq_true, and_assoc]
example : meets_030df7071791_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_030df7071791_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_030df7071791_23 true true (fun _ => some true) (fun _ k => some (k != "无偿")) = false := by decide
example : meets_030df7071791_23 true true (fun _ => some true) (fun _ k => if k == "无偿" then none else some true) = false := by decide
example : meets_030df7071791_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第二十八条（节选）　定期检查
地方程序中的时间与方式要求
-/
def criteria_030df7071791_28 : List String := ["定期"]
def meets_030df7071791_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "检查" == some true &&
    (criteria_030df7071791_28.all fun key => reviews "检查" key == some true)
theorem rule_030df7071791_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_030df7071791_28 a s e r = true ↔ a = true ∧ s = true ∧ e "检查" = some true ∧
    ∀ k ∈ criteria_030df7071791_28, r "检查" k = some true := by
  simp [meets_030df7071791_28, List.all_eq_true, and_assoc]
example : meets_030df7071791_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_030df7071791_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_030df7071791_28 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_030df7071791_28 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_030df7071791_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第二十一条（节选）　定期公布
地方程序中的时间与方式要求
-/
def criteria_ee598fe0c04e_21 : List String := ["定期"]
def meets_ee598fe0c04e_21 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_ee598fe0c04e_21.all fun key => reviews "公布" key == some true)
theorem rule_ee598fe0c04e_21 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ee598fe0c04e_21 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_ee598fe0c04e_21, r "公布" k = some true := by
  simp [meets_ee598fe0c04e_21, List.all_eq_true, and_assoc]
example : meets_ee598fe0c04e_21 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ee598fe0c04e_21 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ee598fe0c04e_21 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_ee598fe0c04e_21 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_ee598fe0c04e_21 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第六十二条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_722b769ff7dd_62 : List String := ["符合国家有关规定"]
def meets_722b769ff7dd_62 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_722b769ff7dd_62.all fun key => reviews "执行" key == some true)
theorem rule_722b769ff7dd_62 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_722b769ff7dd_62 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_722b769ff7dd_62, r "执行" k = some true := by
  simp [meets_722b769ff7dd_62, List.all_eq_true, and_assoc]
example : meets_722b769ff7dd_62 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_722b769ff7dd_62 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_722b769ff7dd_62 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_722b769ff7dd_62 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_722b769ff7dd_62 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第八条（节选）　依法公开
地方分句中的行为和依据核对
-/
def criteria_61ad0282761c_8 : List String := ["法律依据"]
def meets_61ad0282761c_8 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公开" == some true &&
    (criteria_61ad0282761c_8.all fun key => reviews "公开" key == some true)
theorem rule_61ad0282761c_8 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_61ad0282761c_8 a s e r = true ↔ a = true ∧ s = true ∧ e "公开" = some true ∧
    ∀ k ∈ criteria_61ad0282761c_8, r "公开" k = some true := by
  simp [meets_61ad0282761c_8, List.all_eq_true, and_assoc]
example : meets_61ad0282761c_8 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_61ad0282761c_8 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_61ad0282761c_8 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_61ad0282761c_8 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_61ad0282761c_8 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第二十三条（节选）　立即报告
地方程序中的时间与方式要求
-/
def criteria_07285a1726b2_23 : List String := ["立即"]
def meets_07285a1726b2_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_07285a1726b2_23.all fun key => reviews "报告" key == some true)
theorem rule_07285a1726b2_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_07285a1726b2_23 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_07285a1726b2_23, r "报告" k = some true := by
  simp [meets_07285a1726b2_23, List.all_eq_true, and_assoc]
example : meets_07285a1726b2_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_07285a1726b2_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_07285a1726b2_23 true true (fun _ => some true) (fun _ k => some (k != "立即")) = false := by decide
example : meets_07285a1726b2_23 true true (fun _ => some true) (fun _ k => if k == "立即" then none else some true) = false := by decide
example : meets_07285a1726b2_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第二十条（节选）　按照国家规定申请
地方分句中的行为和依据核对
-/
def criteria_325032f06bc0_20 : List String := ["符合国家规定"]
def meets_325032f06bc0_20 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "申请" == some true &&
    (criteria_325032f06bc0_20.all fun key => reviews "申请" key == some true)
theorem rule_325032f06bc0_20 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_325032f06bc0_20 a s e r = true ↔ a = true ∧ s = true ∧ e "申请" = some true ∧
    ∀ k ∈ criteria_325032f06bc0_20, r "申请" k = some true := by
  simp [meets_325032f06bc0_20, List.all_eq_true, and_assoc]
example : meets_325032f06bc0_20 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_325032f06bc0_20 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_325032f06bc0_20 true true (fun _ => some true) (fun _ k => some (k != "符合国家规定")) = false := by decide
example : meets_325032f06bc0_20 true true (fun _ => some true) (fun _ k => if k == "符合国家规定" then none else some true) = false := by decide
example : meets_325032f06bc0_20 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
