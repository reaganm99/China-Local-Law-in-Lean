import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第三十四条（节选）　自贸试验区应当积极参与并支持建设国家实验室、合肥综合性国家科学中心、合肥滨湖科学城、合芜蚌国家自主创新示范区、全面创新改革试验省等创新平台，探索科技创新、制度创新和开放创新相互促进、融通发展的新路径、新模式。
所在地适用对象与文件或任务的关系
-/
-- 积极参与并支持建设的创新平台。第一项取「自贸试验区」这类主体或条件，第二项取「国家实验室」这类对应事项。
def listedPair_9698b9dfea35_34 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["国家实验室", "合肥综合性国家科学中心", "合肥滨湖科学城", "合芜蚌国家自主创新示范区", "全面创新改革试验省"] : List String).contains item
theorem rule_9698b9dfea35_34 (s i : String) :
    listedPair_9698b9dfea35_34 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["国家实验室", "合肥综合性国家科学中心", "合肥滨湖科学城", "合芜蚌国家自主创新示范区", "全面创新改革试验省"] : List String) := by
  simp only [listedPair_9698b9dfea35_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9698b9dfea35_34 "自贸试验区" "国家实验室" = true := by decide
example : listedPair_9698b9dfea35_34 "自贸试验区" "全面创新改革试验省" = true := by decide
example : listedPair_9698b9dfea35_34 "自贸试验区" "未列事项" = false := by decide
example : listedPair_9698b9dfea35_34 "未列对象" "全面创新改革试验省" = false := by decide

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第十四条（节选）　驻本省的人民解放军和人民武装警察部队，应当支持和配合地方开展国防教育。
所在地适用对象与文件或任务的关系
-/
-- 限驻本省部队对地方国防教育的职责。第一项取「人民解放军」这类主体或条件，第二项取「支持」这类对应事项。
def listedPair_d6a58bc94946_14 (scope item : String) : Bool :=
  (["人民解放军", "人民武装警察部队"] : List String).contains scope && (["支持", "配合"] : List String).contains item
theorem rule_d6a58bc94946_14 (s i : String) :
    listedPair_d6a58bc94946_14 s i = true ↔ s ∈ (["人民解放军", "人民武装警察部队"] : List String) ∧ i ∈ (["支持", "配合"] : List String) := by
  simp only [listedPair_d6a58bc94946_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d6a58bc94946_14 "人民解放军" "支持" = true := by decide
example : listedPair_d6a58bc94946_14 "人民武装警察部队" "配合" = true := by decide
example : listedPair_d6a58bc94946_14 "人民解放军" "未列事项" = false := by decide
example : listedPair_d6a58bc94946_14 "未列对象" "配合" = false := by decide

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第五条（节选）　中国人民解放军和人民武装警察部队驻皖部队，按照《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》进行选举。
所在地适用对象与文件或任务的关系
-/
-- 仅核对驻皖部队选举所依据的文件。第一项取「中国人民解放军」这类主体或条件，第二项取「《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》」这类对应事项。
def listedPair_8238333422ae_5 (scope item : String) : Bool :=
  (["中国人民解放军", "人民武装警察部队"] : List String).contains scope && (["《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》"] : List String).contains item
theorem rule_8238333422ae_5 (s i : String) :
    listedPair_8238333422ae_5 s i = true ↔ s ∈ (["中国人民解放军", "人民武装警察部队"] : List String) ∧ i ∈ (["《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》"] : List String) := by
  simp only [listedPair_8238333422ae_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8238333422ae_5 "中国人民解放军" "《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》" = true := by decide
example : listedPair_8238333422ae_5 "人民武装警察部队" "《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》" = true := by decide
example : listedPair_8238333422ae_5 "中国人民解放军" "未列事项" = false := by decide
example : listedPair_8238333422ae_5 "未列对象" "《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》" = false := by decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第十五条（节选）　畜禽屠宰场（厂、点）和肉类加工企业应当具备国家规定的卫生条件和动物防疫条件，并按照操作规程和技术要求屠宰、加工。
所在地适用对象与文件或任务的关系
-/
-- 仅列须符合的国家规定资格要求。第一项取「畜禽屠宰场（厂、点）」这类主体或条件，第二项取「卫生条件」这类对应事项。
def listedPair_5bf7acbd44e9_15 (scope item : String) : Bool :=
  (["畜禽屠宰场（厂、点）", "肉类加工企业"] : List String).contains scope && (["卫生条件", "动物防疫条件"] : List String).contains item
theorem rule_5bf7acbd44e9_15 (s i : String) :
    listedPair_5bf7acbd44e9_15 s i = true ↔ s ∈ (["畜禽屠宰场（厂、点）", "肉类加工企业"] : List String) ∧ i ∈ (["卫生条件", "动物防疫条件"] : List String) := by
  simp only [listedPair_5bf7acbd44e9_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5bf7acbd44e9_15 "畜禽屠宰场（厂、点）" "卫生条件" = true := by decide
example : listedPair_5bf7acbd44e9_15 "肉类加工企业" "动物防疫条件" = true := by decide
example : listedPair_5bf7acbd44e9_15 "畜禽屠宰场（厂、点）" "未列事项" = false := by decide
example : listedPair_5bf7acbd44e9_15 "未列对象" "动物防疫条件" = false := by decide

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第二十九条（节选）　具备开放条件的旧址、遗址、纪念设施或者场所，党史馆、军事馆、档案馆、博物馆、纪念馆、美术馆、图书馆等收藏研究单位应当按照有关规定，免费或者优惠向社会公众开放，并利用收藏的红色资源，开展公益讲座、媒体宣传、阅读推广等传承活动。
所在地适用对象与文件或任务的关系
-/
-- 按具备开放条件、利用所藏红色资源的前提核对传承活动。第一项取「党史馆」这类主体或条件，第二项取「公益讲座」这类对应事项。
def listedPair_e62c607305a7_29 (scope item : String) : Bool :=
  (["党史馆", "军事馆", "档案馆", "博物馆", "纪念馆", "美术馆", "图书馆"] : List String).contains scope && (["公益讲座", "媒体宣传", "阅读推广"] : List String).contains item
theorem rule_e62c607305a7_29 (s i : String) :
    listedPair_e62c607305a7_29 s i = true ↔ s ∈ (["党史馆", "军事馆", "档案馆", "博物馆", "纪念馆", "美术馆", "图书馆"] : List String) ∧ i ∈ (["公益讲座", "媒体宣传", "阅读推广"] : List String) := by
  simp only [listedPair_e62c607305a7_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e62c607305a7_29 "党史馆" "公益讲座" = true := by decide
example : listedPair_e62c607305a7_29 "图书馆" "阅读推广" = true := by decide
example : listedPair_e62c607305a7_29 "党史馆" "未列事项" = false := by decide
example : listedPair_e62c607305a7_29 "未列对象" "阅读推广" = false := by decide

end LocalLaw.Supplement
