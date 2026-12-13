import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第二十四条（节选）　农村公路养护应当按照技术规范和操作规程进行，保持路基、路面、桥梁涵洞、隧道和附属设施处于良好技术状态，保证农村公路正常使用。
适用对象与法定事项的地方条文列举
-/
-- 所列部分均须保持良好技术状态。第一项取「农村公路养护」这类主体或条件，第二项取「路基」这类对应事项。
def listedPair_c8ff79c0c7bf_24 (scope item : String) : Bool :=
  (["农村公路养护"] : List String).contains scope && (["路基", "路面", "桥梁涵洞", "隧道", "附属设施"] : List String).contains item
theorem rule_c8ff79c0c7bf_24 (s i : String) :
    listedPair_c8ff79c0c7bf_24 s i = true ↔ s ∈ (["农村公路养护"] : List String) ∧ i ∈ (["路基", "路面", "桥梁涵洞", "隧道", "附属设施"] : List String) := by
  simp only [listedPair_c8ff79c0c7bf_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c8ff79c0c7bf_24 "农村公路养护" "路基" = true := by decide
example : listedPair_c8ff79c0c7bf_24 "农村公路养护" "附属设施" = true := by decide
example : listedPair_c8ff79c0c7bf_24 "农村公路养护" "未列事项" = false := by decide
example : listedPair_c8ff79c0c7bf_24 "未列对象" "附属设施" = false := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第三十二条（节选）　动物、动物产品的检疫信息，应当与动物检疫合格证明标注的数量、种类、标识、用途、生产单位、启运地、到达地等信息一致。
适用对象与法定事项的地方条文列举
-/
-- 检疫信息与合格证明须一致的列举字段。第一项取「动物」这类主体或条件，第二项取「数量」这类对应事项。
def listedPair_25adf47f94ad_32 (scope item : String) : Bool :=
  (["动物", "动物产品"] : List String).contains scope && (["数量", "种类", "标识", "用途", "生产单位", "启运地", "到达地"] : List String).contains item
theorem rule_25adf47f94ad_32 (s i : String) :
    listedPair_25adf47f94ad_32 s i = true ↔ s ∈ (["动物", "动物产品"] : List String) ∧ i ∈ (["数量", "种类", "标识", "用途", "生产单位", "启运地", "到达地"] : List String) := by
  simp only [listedPair_25adf47f94ad_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_25adf47f94ad_32 "动物" "数量" = true := by decide
example : listedPair_25adf47f94ad_32 "动物产品" "到达地" = true := by decide
example : listedPair_25adf47f94ad_32 "动物" "未列事项" = false := by decide
example : listedPair_25adf47f94ad_32 "未列对象" "到达地" = false := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第四十四条（节选）　动物卫生监督检查站对经过的动物、动物产品，应当按照下列规定查验相关资料：（一）运输动物的,查验动物检疫合格证明、畜禽标识;（二）运输动物产品的,查验动物检疫合格证明、检疫标志。
适用对象与法定事项的地方条文列举
-/
-- 仅译动物卫生监督检查站查验运送动物时的两项资料。第一项取「运输动物的」这类主体或条件，第二项取「动物检疫合格证明」这类对应事项。
def listedPair_25adf47f94ad_44 (scope item : String) : Bool :=
  (["运输动物的"] : List String).contains scope && (["动物检疫合格证明", "畜禽标识"] : List String).contains item
theorem rule_25adf47f94ad_44 (s i : String) :
    listedPair_25adf47f94ad_44 s i = true ↔ s ∈ (["运输动物的"] : List String) ∧ i ∈ (["动物检疫合格证明", "畜禽标识"] : List String) := by
  simp only [listedPair_25adf47f94ad_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_25adf47f94ad_44 "运输动物的" "动物检疫合格证明" = true := by decide
example : listedPair_25adf47f94ad_44 "运输动物的" "畜禽标识" = true := by decide
example : listedPair_25adf47f94ad_44 "运输动物的" "未列事项" = false := by decide
example : listedPair_25adf47f94ad_44 "未列对象" "畜禽标识" = false := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第十五条（节选）　禁止在南水北调工程保护范围内生产、加工、储存易燃、易爆、剧毒、放射性等危险物品，倾倒废液、废渣等有毒有害物质，以及实施影响工程运行、危害工程安全和供水安全的其他行为。
适用对象与法定事项的地方条文列举
-/
-- 只核对禁止倾倒的有毒有害物质示例。第一项取「南水北调工程保护范围」这类主体或条件，第二项取「废液」这类对应事项。
def listedPair_fc34e37477a7_15 (scope item : String) : Bool :=
  (["南水北调工程保护范围"] : List String).contains scope && (["废液", "废渣"] : List String).contains item
theorem rule_fc34e37477a7_15 (s i : String) :
    listedPair_fc34e37477a7_15 s i = true ↔ s ∈ (["南水北调工程保护范围"] : List String) ∧ i ∈ (["废液", "废渣"] : List String) := by
  simp only [listedPair_fc34e37477a7_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fc34e37477a7_15 "南水北调工程保护范围" "废液" = true := by decide
example : listedPair_fc34e37477a7_15 "南水北调工程保护范围" "废渣" = true := by decide
example : listedPair_fc34e37477a7_15 "南水北调工程保护范围" "未列事项" = false := by decide
example : listedPair_fc34e37477a7_15 "未列对象" "废渣" = false := by decide

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第二十一条（节选）　运输、邮寄、携带省重点保护野生动物及其制品出县境的，应当持有狩猎、人工繁育、进出口等合法来源证明，以及检疫证明。
适用对象与法定事项的地方条文列举
-/
-- 限将省重点保护野生动物及其制品带出县境，所列证明均须持有。第一项取「运输」这类主体或条件，第二项取「合法来源证明」这类对应事项。
def listedPair_4f44749c8740_21 (scope item : String) : Bool :=
  (["运输", "邮寄", "携带"] : List String).contains scope && (["合法来源证明", "检疫证明"] : List String).contains item
theorem rule_4f44749c8740_21 (s i : String) :
    listedPair_4f44749c8740_21 s i = true ↔ s ∈ (["运输", "邮寄", "携带"] : List String) ∧ i ∈ (["合法来源证明", "检疫证明"] : List String) := by
  simp only [listedPair_4f44749c8740_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4f44749c8740_21 "运输" "合法来源证明" = true := by decide
example : listedPair_4f44749c8740_21 "携带" "检疫证明" = true := by decide
example : listedPair_4f44749c8740_21 "运输" "未列事项" = false := by decide
example : listedPair_4f44749c8740_21 "未列对象" "检疫证明" = false := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第五十五条（节选）　军事建设工程、抢险救灾及其他临时性建筑和农民宅基地自建两层以下住宅的勘察设计活动，不适用本条例。
适用对象与法定事项的地方条文列举
-/
-- 仅限所列项目的勘察设计活动。第一项取「军事建设工程」这类主体或条件，第二项取「不适用本条例」这类对应事项。
def listedPair_a1f0a083c243_55 (scope item : String) : Bool :=
  (["军事建设工程", "抢险救灾及其他临时性建筑", "农民宅基地自建两层以下住宅"] : List String).contains scope && (["不适用本条例"] : List String).contains item
theorem rule_a1f0a083c243_55 (s i : String) :
    listedPair_a1f0a083c243_55 s i = true ↔ s ∈ (["军事建设工程", "抢险救灾及其他临时性建筑", "农民宅基地自建两层以下住宅"] : List String) ∧ i ∈ (["不适用本条例"] : List String) := by
  simp only [listedPair_a1f0a083c243_55, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a1f0a083c243_55 "军事建设工程" "不适用本条例" = true := by decide
example : listedPair_a1f0a083c243_55 "农民宅基地自建两层以下住宅" "不适用本条例" = true := by decide
example : listedPair_a1f0a083c243_55 "军事建设工程" "未列事项" = false := by decide
example : listedPair_a1f0a083c243_55 "未列对象" "不适用本条例" = false := by decide

end LocalLaw.Supplement
