import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第二十一条（节选）　人民防空主管部门和组建单位，可以根据需要组织短期脱产训练或者综合演练。
条文明列的对象与对应事项
-/
-- 仅译根据需要可以组织的两类事项与主体。第一项取「人民防空主管部门」这类主体或条件，第二项取「短期脱产训练」这类对应事项。
def listedPair_b125842349c3_21 (scope item : String) : Bool :=
  (["人民防空主管部门", "组建单位"] : List String).contains scope && (["短期脱产训练", "综合演练"] : List String).contains item
theorem rule_b125842349c3_21 (s i : String) :
    listedPair_b125842349c3_21 s i = true ↔ s ∈ (["人民防空主管部门", "组建单位"] : List String) ∧ i ∈ (["短期脱产训练", "综合演练"] : List String) := by
  simp only [listedPair_b125842349c3_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b125842349c3_21 "人民防空主管部门" "短期脱产训练" = true := by decide
example : listedPair_b125842349c3_21 "组建单位" "综合演练" = true := by decide
example : listedPair_b125842349c3_21 "人民防空主管部门" "未列事项" = false := by decide
example : listedPair_b125842349c3_21 "未列对象" "综合演练" = false := by decide

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第三十一条（节选）　转基因种子的科研、试验、生产、经营、进出口严格依照国家有关转基因生物安全管理的规定执行。
条文明列的对象与对应事项
-/
-- 仅译所列转基因种子活动适用的规范来源，具体行为要求另核。第一项取「科研」这类主体或条件，第二项取「国家有关转基因生物安全管理的规定」这类对应事项。
def listedPair_ca61f025824a_31 (scope item : String) : Bool :=
  (["科研", "试验", "生产", "经营", "进出口"] : List String).contains scope && (["国家有关转基因生物安全管理的规定"] : List String).contains item
theorem rule_ca61f025824a_31 (s i : String) :
    listedPair_ca61f025824a_31 s i = true ↔ s ∈ (["科研", "试验", "生产", "经营", "进出口"] : List String) ∧ i ∈ (["国家有关转基因生物安全管理的规定"] : List String) := by
  simp only [listedPair_ca61f025824a_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ca61f025824a_31 "科研" "国家有关转基因生物安全管理的规定" = true := by decide
example : listedPair_ca61f025824a_31 "进出口" "国家有关转基因生物安全管理的规定" = true := by decide
example : listedPair_ca61f025824a_31 "科研" "未列事项" = false := by decide
example : listedPair_ca61f025824a_31 "未列对象" "国家有关转基因生物安全管理的规定" = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第三条（节选）　民兵是不脱离生产的群众武装组织，是中国人民解放军的助手和后备力量。
条文明列的对象与对应事项
-/
-- 仅核对本条对民兵与中国人民解放军关系的两项表述。第一项取「民兵」这类主体或条件，第二项取「助手」这类对应事项。
def listedPair_44d0d7093bf8_3 (scope item : String) : Bool :=
  (["民兵"] : List String).contains scope && (["助手", "后备力量"] : List String).contains item
theorem rule_44d0d7093bf8_3 (s i : String) :
    listedPair_44d0d7093bf8_3 s i = true ↔ s ∈ (["民兵"] : List String) ∧ i ∈ (["助手", "后备力量"] : List String) := by
  simp only [listedPair_44d0d7093bf8_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_3 "民兵" "助手" = true := by decide
example : listedPair_44d0d7093bf8_3 "民兵" "后备力量" = true := by decide
example : listedPair_44d0d7093bf8_3 "民兵" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_3 "未列对象" "后备力量" = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第二十六条（节选）　民兵、预备役人员的军事训练，应当按照上级军事领导指挥机关的要求进行，
条文明列的对象与对应事项
-/
-- 仅译本句所列人员在训练中应遵循的要求来源。第一项取「民兵」这类主体或条件，第二项取「上级军事领导指挥机关的要求」这类对应事项。
def listedPair_44d0d7093bf8_26 (scope item : String) : Bool :=
  (["民兵", "预备役人员"] : List String).contains scope && (["上级军事领导指挥机关的要求"] : List String).contains item
theorem rule_44d0d7093bf8_26 (s i : String) :
    listedPair_44d0d7093bf8_26 s i = true ↔ s ∈ (["民兵", "预备役人员"] : List String) ∧ i ∈ (["上级军事领导指挥机关的要求"] : List String) := by
  simp only [listedPair_44d0d7093bf8_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_26 "民兵" "上级军事领导指挥机关的要求" = true := by decide
example : listedPair_44d0d7093bf8_26 "预备役人员" "上级军事领导指挥机关的要求" = true := by decide
example : listedPair_44d0d7093bf8_26 "民兵" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_26 "未列对象" "上级军事领导指挥机关的要求" = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第二十八条（节选）　民兵、预备役人员的军事训练由县（市、区）人民武装部、预备役部队组织实施，
条文明列的对象与对应事项
-/
-- 仅译本条所列人员训练的组织实施主体，不推断地点和例外。第一项取「县（市、区）人民武装部」这类主体或条件，第二项取「组织实施」这类对应事项。
def listedPair_44d0d7093bf8_28 (scope item : String) : Bool :=
  (["县（市、区）人民武装部", "预备役部队"] : List String).contains scope && (["组织实施"] : List String).contains item
theorem rule_44d0d7093bf8_28 (s i : String) :
    listedPair_44d0d7093bf8_28 s i = true ↔ s ∈ (["县（市、区）人民武装部", "预备役部队"] : List String) ∧ i ∈ (["组织实施"] : List String) := by
  simp only [listedPair_44d0d7093bf8_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_28 "县（市、区）人民武装部" "组织实施" = true := by decide
example : listedPair_44d0d7093bf8_28 "预备役部队" "组织实施" = true := by decide
example : listedPair_44d0d7093bf8_28 "县（市、区）人民武装部" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_28 "未列对象" "组织实施" = false := by decide

end LocalLaw.Supplement
