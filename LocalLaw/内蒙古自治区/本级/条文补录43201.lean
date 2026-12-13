import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第四十条（节选）　农村牧区公路养护应当按照相关技术规范和操作规程进行，保持路基、边坡稳定，路面、构造物完好，保持农村牧区公路处于良好技术状态。
所在地适用对象与文件或任务的关系
-/
-- 核对养护须遵循的两类依据。第一项取「农村牧区公路养护」这类主体或条件，第二项取「技术规范」这类对应事项。
def listedPair_96b796410faf_40 (scope item : String) : Bool :=
  (["农村牧区公路养护"] : List String).contains scope && (["技术规范", "操作规程"] : List String).contains item
theorem rule_96b796410faf_40 (s i : String) :
    listedPair_96b796410faf_40 s i = true ↔ s ∈ (["农村牧区公路养护"] : List String) ∧ i ∈ (["技术规范", "操作规程"] : List String) := by
  simp only [listedPair_96b796410faf_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_96b796410faf_40 "农村牧区公路养护" "技术规范" = true := by decide
example : listedPair_96b796410faf_40 "农村牧区公路养护" "操作规程" = true := by decide
example : listedPair_96b796410faf_40 "农村牧区公路养护" "未列事项" = false := by decide
example : listedPair_96b796410faf_40 "未列对象" "操作规程" = false := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第二十九条（节选）　动物卫生监督机构依法对动物、动物产品实施检疫，签发检疫合格证明，加施检疫标志。
所在地适用对象与文件或任务的关系
-/
-- 仅译法定检疫机构的管辖对象。第一项取「动物」这类主体或条件，第二项取「动物卫生监督机构」这类对应事项。
def listedPair_5ece0de69ede_29 (scope item : String) : Bool :=
  (["动物", "动物产品"] : List String).contains scope && (["动物卫生监督机构"] : List String).contains item
theorem rule_5ece0de69ede_29 (s i : String) :
    listedPair_5ece0de69ede_29 s i = true ↔ s ∈ (["动物", "动物产品"] : List String) ∧ i ∈ (["动物卫生监督机构"] : List String) := by
  simp only [listedPair_5ece0de69ede_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5ece0de69ede_29 "动物" "动物卫生监督机构" = true := by decide
example : listedPair_5ece0de69ede_29 "动物产品" "动物卫生监督机构" = true := by decide
example : listedPair_5ece0de69ede_29 "动物" "未列事项" = false := by decide
example : listedPair_5ece0de69ede_29 "未列对象" "动物卫生监督机构" = false := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第十五条（节选）　畜禽定点屠宰厂（场）屠宰的畜禽，应当依法经动物卫生监督机构检疫合格，并附有检疫证明。
所在地适用对象与文件或任务的关系
-/
-- 检疫合格与随附证明均为要求。第一项取「畜禽定点屠宰厂（场）屠宰的畜禽」这类主体或条件，第二项取「依法经动物卫生监督机构检疫合格」这类对应事项。
def listedPair_d307f81e550e_15 (scope item : String) : Bool :=
  (["畜禽定点屠宰厂（场）屠宰的畜禽"] : List String).contains scope && (["依法经动物卫生监督机构检疫合格", "附有检疫证明"] : List String).contains item
theorem rule_d307f81e550e_15 (s i : String) :
    listedPair_d307f81e550e_15 s i = true ↔ s ∈ (["畜禽定点屠宰厂（场）屠宰的畜禽"] : List String) ∧ i ∈ (["依法经动物卫生监督机构检疫合格", "附有检疫证明"] : List String) := by
  simp only [listedPair_d307f81e550e_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d307f81e550e_15 "畜禽定点屠宰厂（场）屠宰的畜禽" "依法经动物卫生监督机构检疫合格" = true := by decide
example : listedPair_d307f81e550e_15 "畜禽定点屠宰厂（场）屠宰的畜禽" "附有检疫证明" = true := by decide
example : listedPair_d307f81e550e_15 "畜禽定点屠宰厂（场）屠宰的畜禽" "未列事项" = false := by decide
example : listedPair_d307f81e550e_15 "未列对象" "附有检疫证明" = false := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第四十八条（节选）　本条例规定的货值金额按照同类检疫合格及肉品品质检验合格的畜禽、畜禽产品的市场价格计算。
所在地适用对象与文件或任务的关系
-/
-- 货值金额所用市场价格限同类且检疫和肉品品质检验均合格的对象。第一项取「畜禽」这类主体或条件，第二项取「市场价格」这类对应事项。
def listedPair_d307f81e550e_48 (scope item : String) : Bool :=
  (["畜禽", "畜禽产品"] : List String).contains scope && (["市场价格"] : List String).contains item
theorem rule_d307f81e550e_48 (s i : String) :
    listedPair_d307f81e550e_48 s i = true ↔ s ∈ (["畜禽", "畜禽产品"] : List String) ∧ i ∈ (["市场价格"] : List String) := by
  simp only [listedPair_d307f81e550e_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d307f81e550e_48 "畜禽" "市场价格" = true := by decide
example : listedPair_d307f81e550e_48 "畜禽产品" "市场价格" = true := by decide
example : listedPair_d307f81e550e_48 "畜禽" "未列事项" = false := by decide
example : listedPair_d307f81e550e_48 "未列对象" "市场价格" = false := by decide

end LocalLaw.Supplement
