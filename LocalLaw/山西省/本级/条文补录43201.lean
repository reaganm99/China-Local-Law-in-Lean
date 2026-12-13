import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第十五条（节选）　申报动物产地检疫的，应当申明动物种类、来源、数量、接收单位和调出时间，并提供下列材料：（一）养殖档案或者免疫档案；
所在地适用对象与文件或任务的关系
-/
-- 核对申报时须申明的五类事项，证明材料另计。第一项取「申报动物产地检疫」这类主体或条件，第二项取「动物种类」这类对应事项。
def listedPair_3a8f10ad27ae_15 (scope item : String) : Bool :=
  (["申报动物产地检疫"] : List String).contains scope && (["动物种类", "来源", "数量", "接收单位", "调出时间"] : List String).contains item
theorem rule_3a8f10ad27ae_15 (s i : String) :
    listedPair_3a8f10ad27ae_15 s i = true ↔ s ∈ (["申报动物产地检疫"] : List String) ∧ i ∈ (["动物种类", "来源", "数量", "接收单位", "调出时间"] : List String) := by
  simp only [listedPair_3a8f10ad27ae_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3a8f10ad27ae_15 "申报动物产地检疫" "动物种类" = true := by decide
example : listedPair_3a8f10ad27ae_15 "申报动物产地检疫" "调出时间" = true := by decide
example : listedPair_3a8f10ad27ae_15 "申报动物产地检疫" "未列事项" = false := by decide
example : listedPair_3a8f10ad27ae_15 "未列对象" "调出时间" = false := by decide

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第二十一条（节选）　以非食用为目的，出售、利用省重点和有重要生态、科学、社会价值的陆生野生动物的，应当提供狩猎、进出口等合法来源证明以及检疫证明。
所在地适用对象与文件或任务的关系
-/
-- 限以非食用为目的的本条陆生野生动物，两项证明均应提供。第一项取「出售」这类主体或条件，第二项取「合法来源证明」这类对应事项。
def listedPair_d9f667b498b0_21 (scope item : String) : Bool :=
  (["出售", "利用"] : List String).contains scope && (["合法来源证明", "检疫证明"] : List String).contains item
theorem rule_d9f667b498b0_21 (s i : String) :
    listedPair_d9f667b498b0_21 s i = true ↔ s ∈ (["出售", "利用"] : List String) ∧ i ∈ (["合法来源证明", "检疫证明"] : List String) := by
  simp only [listedPair_d9f667b498b0_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d9f667b498b0_21 "出售" "合法来源证明" = true := by decide
example : listedPair_d9f667b498b0_21 "利用" "检疫证明" = true := by decide
example : listedPair_d9f667b498b0_21 "出售" "未列事项" = false := by decide
example : listedPair_d9f667b498b0_21 "未列对象" "检疫证明" = false := by decide

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第二十五条（节选）　鼓励和支持数字经济领域实验室、技术创新中心、新型研发机构等科技创新平台建设，创建数字经济领域科技企业孵化器、大学科技园和众创空间等线上线下创业平台，推动数字经济科技成果转移转化。
所在地适用对象与文件或任务的关系
-/
-- 鼓励和支持建设的科技创新平台。第一项取「数字经济领域」这类主体或条件，第二项取「实验室」这类对应事项。
def listedPair_a5742c337488_25 (scope item : String) : Bool :=
  (["数字经济领域"] : List String).contains scope && (["实验室", "技术创新中心", "新型研发机构"] : List String).contains item
theorem rule_a5742c337488_25 (s i : String) :
    listedPair_a5742c337488_25 s i = true ↔ s ∈ (["数字经济领域"] : List String) ∧ i ∈ (["实验室", "技术创新中心", "新型研发机构"] : List String) := by
  simp only [listedPair_a5742c337488_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a5742c337488_25 "数字经济领域" "实验室" = true := by decide
example : listedPair_a5742c337488_25 "数字经济领域" "新型研发机构" = true := by decide
example : listedPair_a5742c337488_25 "数字经济领域" "未列事项" = false := by decide
example : listedPair_a5742c337488_25 "未列对象" "新型研发机构" = false := by decide

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第二十条（节选）　跨县以上行政区域调运林木种子应当附有植物检疫证书、质量检验合格证书、林木种子生产经营许可证，并附有标签和使用说明。
所在地适用对象与文件或任务的关系
-/
-- 仅译调运时列明的应附文件。第一项取「跨县以上行政区域调运林木种子」这类主体或条件，第二项取「植物检疫证书」这类对应事项。
def listedPair_a376b6d26471_20 (scope item : String) : Bool :=
  (["跨县以上行政区域调运林木种子"] : List String).contains scope && (["植物检疫证书", "质量检验合格证书", "林木种子生产经营许可证", "标签", "使用说明"] : List String).contains item
theorem rule_a376b6d26471_20 (s i : String) :
    listedPair_a376b6d26471_20 s i = true ↔ s ∈ (["跨县以上行政区域调运林木种子"] : List String) ∧ i ∈ (["植物检疫证书", "质量检验合格证书", "林木种子生产经营许可证", "标签", "使用说明"] : List String) := by
  simp only [listedPair_a376b6d26471_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a376b6d26471_20 "跨县以上行政区域调运林木种子" "植物检疫证书" = true := by decide
example : listedPair_a376b6d26471_20 "跨县以上行政区域调运林木种子" "使用说明" = true := by decide
example : listedPair_a376b6d26471_20 "跨县以上行政区域调运林木种子" "未列事项" = false := by decide
example : listedPair_a376b6d26471_20 "未列对象" "使用说明" = false := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第四十条（节选）　本条例规定的货值金额按照同类检疫合格及肉品品质检验合格的畜禽、畜禽产品的市场价格计算。
所在地适用对象与文件或任务的关系
-/
-- 货值金额所用市场价格限同类且检疫和肉品品质检验均合格的对象。第一项取「畜禽」这类主体或条件，第二项取「市场价格」这类对应事项。
def listedPair_0bf1c96b9d2f_40 (scope item : String) : Bool :=
  (["畜禽", "畜禽产品"] : List String).contains scope && (["市场价格"] : List String).contains item
theorem rule_0bf1c96b9d2f_40 (s i : String) :
    listedPair_0bf1c96b9d2f_40 s i = true ↔ s ∈ (["畜禽", "畜禽产品"] : List String) ∧ i ∈ (["市场价格"] : List String) := by
  simp only [listedPair_0bf1c96b9d2f_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0bf1c96b9d2f_40 "畜禽" "市场价格" = true := by decide
example : listedPair_0bf1c96b9d2f_40 "畜禽产品" "市场价格" = true := by decide
example : listedPair_0bf1c96b9d2f_40 "畜禽" "未列事项" = false := by decide
example : listedPair_0bf1c96b9d2f_40 "未列对象" "市场价格" = false := by decide

end LocalLaw.Supplement
