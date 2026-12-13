import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第十四条（节选）　鼓励在细胞和基因临床研究中推动真实世界数据有效积累，提升真实世界数据的适用性，为细胞和基因产品注册提供安全性和有效性证据，或者为已上市产品的说明书变更提供证据。
公共政策、机构分工与行政管理事项
-/
-- 鼓励数据积累的注册评价目的。第一项取「真实世界数据」这类主体或条件，第二项取「安全性」这类对应事项。
def listedPair_872ae7fb70a9_14 (scope item : String) : Bool :=
  (["真实世界数据"] : List String).contains scope && (["安全性", "有效性"] : List String).contains item
theorem rule_872ae7fb70a9_14 (s i : String) :
    listedPair_872ae7fb70a9_14 s i = true ↔ s ∈ (["真实世界数据"] : List String) ∧ i ∈ (["安全性", "有效性"] : List String) := by
  simp only [listedPair_872ae7fb70a9_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_872ae7fb70a9_14 "真实世界数据" "安全性" = true := by decide
example : listedPair_872ae7fb70a9_14 "真实世界数据" "有效性" = true := by decide
example : listedPair_872ae7fb70a9_14 "真实世界数据" "未列事项" = false := by decide
example : listedPair_872ae7fb70a9_14 "未列对象" "有效性" = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第二十二条（节选）　支持企业、科研机构、高等学校、医疗机构开展细胞和基因技术的相关研究以及应用，开发具有核心知识产权的细胞和基因技术以及配套设备、软件和数据库等。
公共政策、机构分工与行政管理事项
-/
-- 科技政策支持对象及事项，不处理具体研究。第一项取「企业」这类主体或条件，第二项取「相关研究」这类对应事项。
def listedPair_872ae7fb70a9_22 (scope item : String) : Bool :=
  (["企业", "科研机构", "高等学校", "医疗机构"] : List String).contains scope && (["相关研究", "应用"] : List String).contains item
theorem rule_872ae7fb70a9_22 (s i : String) :
    listedPair_872ae7fb70a9_22 s i = true ↔ s ∈ (["企业", "科研机构", "高等学校", "医疗机构"] : List String) ∧ i ∈ (["相关研究", "应用"] : List String) := by
  simp only [listedPair_872ae7fb70a9_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_872ae7fb70a9_22 "企业" "相关研究" = true := by decide
example : listedPair_872ae7fb70a9_22 "医疗机构" "应用" = true := by decide
example : listedPair_872ae7fb70a9_22 "企业" "未列事项" = false := by decide
example : listedPair_872ae7fb70a9_22 "未列对象" "应用" = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第三十七条（节选）　鼓励金融机构为细胞和基因产业发展提供金融支持，加大信贷支持力度，降低企业融资成本。
公共政策、机构分工与行政管理事项
-/
-- 对产业发展的鼓励性金融政策。第一项取「金融机构」这类主体或条件，第二项取「金融支持」这类对应事项。
def listedPair_872ae7fb70a9_37 (scope item : String) : Bool :=
  (["金融机构"] : List String).contains scope && (["金融支持", "信贷支持"] : List String).contains item
theorem rule_872ae7fb70a9_37 (s i : String) :
    listedPair_872ae7fb70a9_37 s i = true ↔ s ∈ (["金融机构"] : List String) ∧ i ∈ (["金融支持", "信贷支持"] : List String) := by
  simp only [listedPair_872ae7fb70a9_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_872ae7fb70a9_37 "金融机构" "金融支持" = true := by decide
example : listedPair_872ae7fb70a9_37 "金融机构" "信贷支持" = true := by decide
example : listedPair_872ae7fb70a9_37 "金融机构" "未列事项" = false := by decide
example : listedPair_872ae7fb70a9_37 "未列对象" "信贷支持" = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第四十四条（节选）　鼓励建设和引进具有资质的专业检验检测机构提供细胞和基因产品检验检测服务。
公共政策、机构分工与行政管理事项
-/
-- 原文鼓励的机构发展方式。第一项取「具有资质的专业检验检测机构」这类主体或条件，第二项取「建设」这类对应事项。
def listedPair_872ae7fb70a9_44 (scope item : String) : Bool :=
  (["具有资质的专业检验检测机构"] : List String).contains scope && (["建设", "引进"] : List String).contains item
theorem rule_872ae7fb70a9_44 (s i : String) :
    listedPair_872ae7fb70a9_44 s i = true ↔ s ∈ (["具有资质的专业检验检测机构"] : List String) ∧ i ∈ (["建设", "引进"] : List String) := by
  simp only [listedPair_872ae7fb70a9_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_872ae7fb70a9_44 "具有资质的专业检验检测机构" "建设" = true := by decide
example : listedPair_872ae7fb70a9_44 "具有资质的专业检验检测机构" "引进" = true := by decide
example : listedPair_872ae7fb70a9_44 "具有资质的专业检验检测机构" "未列事项" = false := by decide
example : listedPair_872ae7fb70a9_44 "未列对象" "引进" = false := by decide

end LocalLaw.Supplement
