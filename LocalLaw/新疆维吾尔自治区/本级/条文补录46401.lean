import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第二十四条（节选）　禁止利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水和其他废弃物。
条文明列的对象与对应事项
-/
-- 只译第二款对所列无防渗漏措施的沟渠或坑塘的两类禁止用途，废弃物性质由外部核定。第一项取「输送」这类主体或条件，第二项取「含有毒污染物的废水」这类对应事项。
def listedPair_3eeed51b503f_24 (scope item : String) : Bool :=
  (["输送", "存贮"] : List String).contains scope && (["含有毒污染物的废水", "其他废弃物"] : List String).contains item
theorem rule_3eeed51b503f_24 (s i : String) :
    listedPair_3eeed51b503f_24 s i = true ↔ s ∈ (["输送", "存贮"] : List String) ∧ i ∈ (["含有毒污染物的废水", "其他废弃物"] : List String) := by
  simp only [listedPair_3eeed51b503f_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3eeed51b503f_24 "输送" "含有毒污染物的废水" = true := by decide
example : listedPair_3eeed51b503f_24 "存贮" "其他废弃物" = true := by decide
example : listedPair_3eeed51b503f_24 "输送" "未列事项" = false := by decide
example : listedPair_3eeed51b503f_24 "未列对象" "其他废弃物" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第十五条（节选）　城市地下交通干线以及其他开发利用城市地下空间工程的规划与建设，应当兼顾人民防空的需要，
条文明列的对象与对应事项
-/
-- 仅译这两类工程在规划与建设时兼顾人民防空需要的要求。第一项取「城市地下交通干线」这类主体或条件，第二项取「规划」这类对应事项。
def listedPair_5696afbbb09f_15 (scope item : String) : Bool :=
  (["城市地下交通干线", "其他开发利用城市地下空间工程"] : List String).contains scope && (["规划", "建设"] : List String).contains item
theorem rule_5696afbbb09f_15 (s i : String) :
    listedPair_5696afbbb09f_15 s i = true ↔ s ∈ (["城市地下交通干线", "其他开发利用城市地下空间工程"] : List String) ∧ i ∈ (["规划", "建设"] : List String) := by
  simp only [listedPair_5696afbbb09f_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5696afbbb09f_15 "城市地下交通干线" "规划" = true := by decide
example : listedPair_5696afbbb09f_15 "其他开发利用城市地下空间工程" "建设" = true := by decide
example : listedPair_5696afbbb09f_15 "城市地下交通干线" "未列事项" = false := by decide
example : listedPair_5696afbbb09f_15 "未列对象" "建设" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第三条（节选）　以实现其政治、意识形态等目的的主张和行为。
条文明列的对象与对应事项
-/
-- 只核对定义末尾指出的目的和表现形式，不能凭目的或形式推定违法。第一项取「主张」这类主体或条件，第二项取「政治」这类对应事项。
def listedPair_e68acf1bd3be_3 (scope item : String) : Bool :=
  (["主张", "行为"] : List String).contains scope && (["政治", "意识形态"] : List String).contains item
theorem rule_e68acf1bd3be_3 (s i : String) :
    listedPair_e68acf1bd3be_3 s i = true ↔ s ∈ (["主张", "行为"] : List String) ∧ i ∈ (["政治", "意识形态"] : List String) := by
  simp only [listedPair_e68acf1bd3be_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e68acf1bd3be_3 "主张" "政治" = true := by decide
example : listedPair_e68acf1bd3be_3 "行为" "意识形态" = true := by decide
example : listedPair_e68acf1bd3be_3 "主张" "未列事项" = false := by decide
example : listedPair_e68acf1bd3be_3 "未列对象" "意识形态" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第七条（节选）　防范和惩治极端主义活动是反恐怖主义的重要治本之策。
条文明列的对象与对应事项
-/
-- 仅核对原文将两类工作列为治本之策的原则性表述。第一项取「防范」这类主体或条件，第二项取「极端主义活动」这类对应事项。
def listedPair_e68acf1bd3be_7 (scope item : String) : Bool :=
  (["防范", "惩治"] : List String).contains scope && (["极端主义活动"] : List String).contains item
theorem rule_e68acf1bd3be_7 (s i : String) :
    listedPair_e68acf1bd3be_7 s i = true ↔ s ∈ (["防范", "惩治"] : List String) ∧ i ∈ (["极端主义活动"] : List String) := by
  simp only [listedPair_e68acf1bd3be_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e68acf1bd3be_7 "防范" "极端主义活动" = true := by decide
example : listedPair_e68acf1bd3be_7 "惩治" "极端主义活动" = true := by decide
example : listedPair_e68acf1bd3be_7 "防范" "未列事项" = false := by decide
example : listedPair_e68acf1bd3be_7 "未列对象" "极端主义活动" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第二十四条（节选）　城市公交、轨道交通、铁路、民航等营运单位，应当落实安全防范制度，
条文明列的对象与对应事项
-/
-- 只核对条文第一分句所列营运单位类别与制度落实责任。第一项取「城市公交」这类主体或条件，第二项取「落实安全防范制度」这类对应事项。
def listedPair_e68acf1bd3be_24 (scope item : String) : Bool :=
  (["城市公交", "轨道交通", "铁路", "民航"] : List String).contains scope && (["落实安全防范制度"] : List String).contains item
theorem rule_e68acf1bd3be_24 (s i : String) :
    listedPair_e68acf1bd3be_24 s i = true ↔ s ∈ (["城市公交", "轨道交通", "铁路", "民航"] : List String) ∧ i ∈ (["落实安全防范制度"] : List String) := by
  simp only [listedPair_e68acf1bd3be_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e68acf1bd3be_24 "城市公交" "落实安全防范制度" = true := by decide
example : listedPair_e68acf1bd3be_24 "民航" "落实安全防范制度" = true := by decide
example : listedPair_e68acf1bd3be_24 "城市公交" "未列事项" = false := by decide
example : listedPair_e68acf1bd3be_24 "未列对象" "落实安全防范制度" = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第七条（节选）　支持区域内民用爆炸物品从业单位重组整合，调整优化行业结构，
条文明列的对象与对应事项
-/
-- 仅核对本条对区域内有关单位重组的产业政策支持。第一项取「区域内民用爆炸物品从业单位」这类主体或条件，第二项取「重组整合」这类对应事项。
def listedPair_b385f943b587_7 (scope item : String) : Bool :=
  (["区域内民用爆炸物品从业单位"] : List String).contains scope && (["重组整合"] : List String).contains item
theorem rule_b385f943b587_7 (s i : String) :
    listedPair_b385f943b587_7 s i = true ↔ s ∈ (["区域内民用爆炸物品从业单位"] : List String) ∧ i ∈ (["重组整合"] : List String) := by
  simp only [listedPair_b385f943b587_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b385f943b587_7 "区域内民用爆炸物品从业单位" "重组整合" = true := by decide
example : listedPair_b385f943b587_7 "区域内民用爆炸物品从业单位" "重组整合" = true := by decide
example : listedPair_b385f943b587_7 "区域内民用爆炸物品从业单位" "未列事项" = false := by decide
example : listedPair_b385f943b587_7 "未列对象" "重组整合" = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第十五条（节选）　明确配送的品种、数量等，以及双方安全管理责任。
条文明列的对象与对应事项
-/
-- 只核对本条鼓励签订配送服务协议时明列的三类约定事项，不能据此推定必须签约。第一项取「明确」这类主体或条件，第二项取「品种」这类对应事项。
def listedPair_b385f943b587_15 (scope item : String) : Bool :=
  (["明确"] : List String).contains scope && (["品种", "数量", "双方安全管理责任"] : List String).contains item
theorem rule_b385f943b587_15 (s i : String) :
    listedPair_b385f943b587_15 s i = true ↔ s ∈ (["明确"] : List String) ∧ i ∈ (["品种", "数量", "双方安全管理责任"] : List String) := by
  simp only [listedPair_b385f943b587_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b385f943b587_15 "明确" "品种" = true := by decide
example : listedPair_b385f943b587_15 "明确" "双方安全管理责任" = true := by decide
example : listedPair_b385f943b587_15 "明确" "未列事项" = false := by decide
example : listedPair_b385f943b587_15 "未列对象" "双方安全管理责任" = false := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第五十五条（节选）　本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因
条文明列的对象与对应事项
-/
-- 限条文明示的六个名称，列举以外的法定目录、管制与用途另核。第一项取「毒品」这类主体或条件，第二项取「鸦片」这类对应事项。
def listedPair_2931ddd6b3a4_55 (scope item : String) : Bool :=
  (["毒品"] : List String).contains scope && (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String).contains item
theorem rule_2931ddd6b3a4_55 (s i : String) :
    listedPair_2931ddd6b3a4_55 s i = true ↔ s ∈ (["毒品"] : List String) ∧ i ∈ (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String) := by
  simp only [listedPair_2931ddd6b3a4_55, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2931ddd6b3a4_55 "毒品" "鸦片" = true := by decide
example : listedPair_2931ddd6b3a4_55 "毒品" "可卡因" = true := by decide
example : listedPair_2931ddd6b3a4_55 "毒品" "未列事项" = false := by decide
example : listedPair_2931ddd6b3a4_55 "未列对象" "可卡因" = false := by decide

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第二十七条（节选）　旅客应当接受并配合铁路运输企业的安全检查，
条文明列的对象与对应事项
-/
-- 仅译旅客的两项义务，不涉及检查方式和具体物品。第一项取「旅客」这类主体或条件，第二项取「接受」这类对应事项。
def listedPair_4dbc59060259_27 (scope item : String) : Bool :=
  (["旅客"] : List String).contains scope && (["接受", "配合"] : List String).contains item
theorem rule_4dbc59060259_27 (s i : String) :
    listedPair_4dbc59060259_27 s i = true ↔ s ∈ (["旅客"] : List String) ∧ i ∈ (["接受", "配合"] : List String) := by
  simp only [listedPair_4dbc59060259_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4dbc59060259_27 "旅客" "接受" = true := by decide
example : listedPair_4dbc59060259_27 "旅客" "配合" = true := by decide
example : listedPair_4dbc59060259_27 "旅客" "未列事项" = false := by decide
example : listedPair_4dbc59060259_27 "未列对象" "配合" = false := by decide

end LocalLaw.Supplement
