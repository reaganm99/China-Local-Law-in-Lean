import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第五条（节选）　军事设施的保护工作应与经济建设和对外开放统筹兼顾。
地方条文的公共服务对象和行政事项
-/
-- 只列条文要求统筹兼顾的两个方面。第一项取「军事设施的保护工作」这类主体或条件，第二项取「经济建设」这类对应事项。
def listedPair_bed2130fce79_5 (scope item : String) : Bool :=
  (["军事设施的保护工作"] : List String).contains scope && (["经济建设", "对外开放"] : List String).contains item
theorem rule_bed2130fce79_5 (s i : String) :
    listedPair_bed2130fce79_5 s i = true ↔ s ∈ (["军事设施的保护工作"] : List String) ∧ i ∈ (["经济建设", "对外开放"] : List String) := by
  simp only [listedPair_bed2130fce79_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bed2130fce79_5 "军事设施的保护工作" "经济建设" = true := by decide
example : listedPair_bed2130fce79_5 "军事设施的保护工作" "对外开放" = true := by decide
example : listedPair_bed2130fce79_5 "军事设施的保护工作" "未列事项" = false := by decide
example : listedPair_bed2130fce79_5 "未列对象" "对外开放" = false := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第六条（节选）　省和有军事设施的地、市、州、县（含县级市、省辖市的区，下同），成立军事设施保护工作领导小组。
地方条文的公共服务对象和行政事项
-/
-- 只译有军事设施的地市州县应设立的工作机构，县按条文明示范围理解。第一项取「地」这类主体或条件，第二项取「成立军事设施保护工作领导小组」这类对应事项。
def listedPair_bed2130fce79_6 (scope item : String) : Bool :=
  (["地", "市", "州", "县（含县级市、省辖市的区，下同）"] : List String).contains scope && (["成立军事设施保护工作领导小组"] : List String).contains item
theorem rule_bed2130fce79_6 (s i : String) :
    listedPair_bed2130fce79_6 s i = true ↔ s ∈ (["地", "市", "州", "县（含县级市、省辖市的区，下同）"] : List String) ∧ i ∈ (["成立军事设施保护工作领导小组"] : List String) := by
  simp only [listedPair_bed2130fce79_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bed2130fce79_6 "地" "成立军事设施保护工作领导小组" = true := by decide
example : listedPair_bed2130fce79_6 "县（含县级市、省辖市的区，下同）" "成立军事设施保护工作领导小组" = true := by decide
example : listedPair_bed2130fce79_6 "地" "未列事项" = false := by decide
example : listedPair_bed2130fce79_6 "未列对象" "成立军事设施保护工作领导小组" = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第二十五条（节选）　动用民兵、预备役部队的，应当按规定的程序和权限报批，由当地军事机关或者基层人民武装部、预备役部（分）队组织实施。
地方条文的公共服务对象和行政事项
-/
-- 仅列明事前报批的行政要求。第一项取「民兵」这类主体或条件，第二项取「按规定的程序和权限报批」这类对应事项。
def listedPair_0a42eeb04ecb_25 (scope item : String) : Bool :=
  (["民兵", "预备役部队"] : List String).contains scope && (["按规定的程序和权限报批"] : List String).contains item
theorem rule_0a42eeb04ecb_25 (s i : String) :
    listedPair_0a42eeb04ecb_25 s i = true ↔ s ∈ (["民兵", "预备役部队"] : List String) ∧ i ∈ (["按规定的程序和权限报批"] : List String) := by
  simp only [listedPair_0a42eeb04ecb_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0a42eeb04ecb_25 "民兵" "按规定的程序和权限报批" = true := by decide
example : listedPair_0a42eeb04ecb_25 "预备役部队" "按规定的程序和权限报批" = true := by decide
example : listedPair_0a42eeb04ecb_25 "民兵" "未列事项" = false := by decide
example : listedPair_0a42eeb04ecb_25 "未列对象" "按规定的程序和权限报批" = false := by decide

end LocalLaw.Supplement
