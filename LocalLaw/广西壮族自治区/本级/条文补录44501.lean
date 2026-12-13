import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第十二条（节选）　对民兵、预备役人员实行人民武装、国防后备力量培训和民兵训练制度。自治区人民武装学校负责培训乡镇新招收的专职人民武装干部，并负责轮训县（市、区）人民武装部团以上干部；
行政主体与所列义务或权限的对应范围
-/
-- 仅译第二句中自治区学校对应的培训对象，不包括轮训。第一项取「自治区人民武装学校」这类主体或条件，第二项取「乡镇新招收的专职人民武装干部」这类对应事项。
def listedPair_50dd268ac7a5_12 (scope item : String) : Bool :=
  (["自治区人民武装学校"] : List String).contains scope && (["乡镇新招收的专职人民武装干部"] : List String).contains item
theorem rule_50dd268ac7a5_12 (s i : String) :
    listedPair_50dd268ac7a5_12 s i = true ↔ s ∈ (["自治区人民武装学校"] : List String) ∧ i ∈ (["乡镇新招收的专职人民武装干部"] : List String) := by
  simp only [listedPair_50dd268ac7a5_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_50dd268ac7a5_12 "自治区人民武装学校" "乡镇新招收的专职人民武装干部" = true := by decide
example : listedPair_50dd268ac7a5_12 "自治区人民武装学校" "乡镇新招收的专职人民武装干部" = true := by decide
example : listedPair_50dd268ac7a5_12 "自治区人民武装学校" "未列事项" = false := by decide
example : listedPair_50dd268ac7a5_12 "未列对象" "乡镇新招收的专职人民武装干部" = false := by decide

end LocalLaw.Supplement
