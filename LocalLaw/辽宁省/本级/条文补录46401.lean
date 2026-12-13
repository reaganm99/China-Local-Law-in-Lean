import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第三条（节选）　预防、制止违法犯罪，维护公共安全的活动。
条文明列的对象与对应事项
-/
-- 仅译本条公共安全技术防范的两项任务，不涉及具体实现。第一项取「预防」这类主体或条件，第二项取「违法犯罪」这类对应事项。
def listedPair_e126017d3aba_3 (scope item : String) : Bool :=
  (["预防", "制止"] : List String).contains scope && (["违法犯罪"] : List String).contains item
theorem rule_e126017d3aba_3 (s i : String) :
    listedPair_e126017d3aba_3 s i = true ↔ s ∈ (["预防", "制止"] : List String) ∧ i ∈ (["违法犯罪"] : List String) := by
  simp only [listedPair_e126017d3aba_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e126017d3aba_3 "预防" "违法犯罪" = true := by decide
example : listedPair_e126017d3aba_3 "制止" "违法犯罪" = true := by decide
example : listedPair_e126017d3aba_3 "预防" "未列事项" = false := by decide
example : listedPair_e126017d3aba_3 "未列对象" "违法犯罪" = false := by decide

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第十九条（节选）　有条件的乡、镇和企业，按照县人民武装部的安排，也可以自行组织民兵军事训练。
条文明列的对象与对应事项
-/
-- 仅译具备条件并按县人民武装部安排时可以自行组织的三类主体。第一项取「乡」这类主体或条件，第二项取「自行组织民兵军事训练」这类对应事项。
def listedPair_766e483c27e4_19 (scope item : String) : Bool :=
  (["乡", "镇", "企业"] : List String).contains scope && (["自行组织民兵军事训练"] : List String).contains item
theorem rule_766e483c27e4_19 (s i : String) :
    listedPair_766e483c27e4_19 s i = true ↔ s ∈ (["乡", "镇", "企业"] : List String) ∧ i ∈ (["自行组织民兵军事训练"] : List String) := by
  simp only [listedPair_766e483c27e4_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_766e483c27e4_19 "乡" "自行组织民兵军事训练" = true := by decide
example : listedPair_766e483c27e4_19 "企业" "自行组织民兵军事训练" = true := by decide
example : listedPair_766e483c27e4_19 "乡" "未列事项" = false := by decide
example : listedPair_766e483c27e4_19 "未列对象" "自行组织民兵军事训练" = false := by decide

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文节选
第十四条（节选）　流失、泄漏、渗漏、扩散下列医疗废物的，按照突发公共卫生事件的有关规定处理：
条文明列的对象与对应事项
-/
-- 以废物已确认属于本条所列范围为前提，核对四种情况适用的规定，不判定具体处置。第一项取「流失」这类主体或条件，第二项取「突发公共卫生事件的有关规定」这类对应事项。
def listedPair_fe19e983ddc7_14 (scope item : String) : Bool :=
  (["流失", "泄漏", "渗漏", "扩散"] : List String).contains scope && (["突发公共卫生事件的有关规定"] : List String).contains item
theorem rule_fe19e983ddc7_14 (s i : String) :
    listedPair_fe19e983ddc7_14 s i = true ↔ s ∈ (["流失", "泄漏", "渗漏", "扩散"] : List String) ∧ i ∈ (["突发公共卫生事件的有关规定"] : List String) := by
  simp only [listedPair_fe19e983ddc7_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fe19e983ddc7_14 "流失" "突发公共卫生事件的有关规定" = true := by decide
example : listedPair_fe19e983ddc7_14 "扩散" "突发公共卫生事件的有关规定" = true := by decide
example : listedPair_fe19e983ddc7_14 "流失" "未列事项" = false := by decide
example : listedPair_fe19e983ddc7_14 "未列对象" "突发公共卫生事件的有关规定" = false := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第十五条（节选）　所需费用纳入建设项目概算，从人民防空建设经费中支出。
条文明列的对象与对应事项
-/
-- 仅核对本条前句所指配建费用的概算归属与支出来源。第一项取「所需费用」这类主体或条件，第二项取「建设项目概算」这类对应事项。
def listedPair_20e410d2e192_15 (scope item : String) : Bool :=
  (["所需费用"] : List String).contains scope && (["建设项目概算", "人民防空建设经费"] : List String).contains item
theorem rule_20e410d2e192_15 (s i : String) :
    listedPair_20e410d2e192_15 s i = true ↔ s ∈ (["所需费用"] : List String) ∧ i ∈ (["建设项目概算", "人民防空建设经费"] : List String) := by
  simp only [listedPair_20e410d2e192_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_20e410d2e192_15 "所需费用" "建设项目概算" = true := by decide
example : listedPair_20e410d2e192_15 "所需费用" "人民防空建设经费" = true := by decide
example : listedPair_20e410d2e192_15 "所需费用" "未列事项" = false := by decide
example : listedPair_20e410d2e192_15 "未列对象" "人民防空建设经费" = false := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第四十条（节选）　（二）集中式供水：是指自水源集中取水，通过输配水管网送到用户供水方式，包括自建设施供水。为用户提供日常饮用水的供水站和为公共场所、居民社区提供的分质供水也属于集中式供水。
条文明列的对象与对应事项
-/
-- 仅核对第二项明示纳入集中式供水的类别，不推断其他供水方式。第一项取「集中式供水」这类主体或条件，第二项取「自建设施供水」这类对应事项。
def listedPair_cbdfd8f27e8b_40 (scope item : String) : Bool :=
  (["集中式供水"] : List String).contains scope && (["自建设施供水", "为用户提供日常饮用水的供水站", "为公共场所、居民社区提供的分质供水"] : List String).contains item
theorem rule_cbdfd8f27e8b_40 (s i : String) :
    listedPair_cbdfd8f27e8b_40 s i = true ↔ s ∈ (["集中式供水"] : List String) ∧ i ∈ (["自建设施供水", "为用户提供日常饮用水的供水站", "为公共场所、居民社区提供的分质供水"] : List String) := by
  simp only [listedPair_cbdfd8f27e8b_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cbdfd8f27e8b_40 "集中式供水" "自建设施供水" = true := by decide
example : listedPair_cbdfd8f27e8b_40 "集中式供水" "为公共场所、居民社区提供的分质供水" = true := by decide
example : listedPair_cbdfd8f27e8b_40 "集中式供水" "未列事项" = false := by decide
example : listedPair_cbdfd8f27e8b_40 "未列对象" "为公共场所、居民社区提供的分质供水" = false := by decide

end LocalLaw.Supplement
