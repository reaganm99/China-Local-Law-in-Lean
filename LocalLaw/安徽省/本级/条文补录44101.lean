import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第三十二条（节选）　运输、携带、寄递国家重点保护野生动物或者其制品出县境的，应当持有或者附有特许猎捕证、人工繁育许可证、批准文件的副本或者专用标识，以及检疫证明。
地方行政责任与适用对象的列举
-/
-- 限将国家重点保护野生动物或者其制品带出县境时需持有或附有的共同证明，其他凭据另计。第一项取「运输」这类主体或条件，第二项取「检疫证明」这类对应事项。
def listedPair_ef072dd92fd9_32 (scope item : String) : Bool :=
  (["运输", "携带", "寄递"] : List String).contains scope && (["检疫证明"] : List String).contains item
theorem rule_ef072dd92fd9_32 (s i : String) :
    listedPair_ef072dd92fd9_32 s i = true ↔ s ∈ (["运输", "携带", "寄递"] : List String) ∧ i ∈ (["检疫证明"] : List String) := by
  simp only [listedPair_ef072dd92fd9_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ef072dd92fd9_32 "运输" "检疫证明" = true := by decide
example : listedPair_ef072dd92fd9_32 "寄递" "检疫证明" = true := by decide
example : listedPair_ef072dd92fd9_32 "运输" "未列事项" = false := by decide
example : listedPair_ef072dd92fd9_32 "未列对象" "检疫证明" = false := by decide

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第四十一条（节选）　鼓励党史馆、军事馆、档案馆、博物馆、纪念馆、美术馆、图书馆等收藏研究单位开展红色资源保护和传承的业务交流，探索成立馆际联盟，推动在资源共享、展览展示、保护利用等领域的合作。
地方行政责任与适用对象的列举
-/
-- 鼓励所列收藏研究单位推动的红色资源合作领域。第一项取「党史馆」这类主体或条件，第二项取「资源共享」这类对应事项。
def listedPair_e62c607305a7_41 (scope item : String) : Bool :=
  (["党史馆", "军事馆", "档案馆", "博物馆", "纪念馆", "美术馆", "图书馆"] : List String).contains scope && (["资源共享", "展览展示", "保护利用"] : List String).contains item
theorem rule_e62c607305a7_41 (s i : String) :
    listedPair_e62c607305a7_41 s i = true ↔ s ∈ (["党史馆", "军事馆", "档案馆", "博物馆", "纪念馆", "美术馆", "图书馆"] : List String) ∧ i ∈ (["资源共享", "展览展示", "保护利用"] : List String) := by
  simp only [listedPair_e62c607305a7_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e62c607305a7_41 "党史馆" "资源共享" = true := by decide
example : listedPair_e62c607305a7_41 "图书馆" "保护利用" = true := by decide
example : listedPair_e62c607305a7_41 "党史馆" "未列事项" = false := by decide
example : listedPair_e62c607305a7_41 "未列对象" "保护利用" = false := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第二十条（节选）　劳动报酬主要包括：（一）工资分配制度、工资标准和工资支付办法；
地方行政责任与适用对象的列举
-/
-- 仅核对第一项的工资事项。第一项取「劳动报酬」这类主体或条件，第二项取「工资分配制度」这类对应事项。
def listedPair_cd8f31594cfb_20 (scope item : String) : Bool :=
  (["劳动报酬"] : List String).contains scope && (["工资分配制度", "工资标准", "工资支付办法"] : List String).contains item
theorem rule_cd8f31594cfb_20 (s i : String) :
    listedPair_cd8f31594cfb_20 s i = true ↔ s ∈ (["劳动报酬"] : List String) ∧ i ∈ (["工资分配制度", "工资标准", "工资支付办法"] : List String) := by
  simp only [listedPair_cd8f31594cfb_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cd8f31594cfb_20 "劳动报酬" "工资分配制度" = true := by decide
example : listedPair_cd8f31594cfb_20 "劳动报酬" "工资支付办法" = true := by decide
example : listedPair_cd8f31594cfb_20 "劳动报酬" "未列事项" = false := by decide
example : listedPair_cd8f31594cfb_20 "未列对象" "工资支付办法" = false := by decide

end LocalLaw.Supplement
