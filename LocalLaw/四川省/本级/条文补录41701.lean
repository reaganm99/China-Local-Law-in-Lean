import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第十一条（节选）　血站是不以营利为目的的公益性组织，负责采集、提供临床用血。血站建设和开展无偿献血的费用由同级政府核拨。
公共政策、机构分工与行政管理事项
-/
-- 相关费用的核拨机关。第一项取「血站建设」这类主体或条件，第二项取「同级政府」这类对应事项。
def listedPair_ca6aba71fa52_11 (scope item : String) : Bool :=
  (["血站建设", "开展无偿献血"] : List String).contains scope && (["同级政府"] : List String).contains item
theorem rule_ca6aba71fa52_11 (s i : String) :
    listedPair_ca6aba71fa52_11 s i = true ↔ s ∈ (["血站建设", "开展无偿献血"] : List String) ∧ i ∈ (["同级政府"] : List String) := by
  simp only [listedPair_ca6aba71fa52_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ca6aba71fa52_11 "血站建设" "同级政府" = true := by decide
example : listedPair_ca6aba71fa52_11 "开展无偿献血" "同级政府" = true := by decide
example : listedPair_ca6aba71fa52_11 "血站建设" "未列事项" = false := by decide
example : listedPair_ca6aba71fa52_11 "未列对象" "同级政府" = false := by decide

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第十五条（节选）　无偿献血的公民本人临床需要用血时，凭无偿献血证书和身份证明享有下列优惠：（一）献血之日起三年内可无偿享用献血量三倍的医疗用血；
公共政策、机构分工与行政管理事项
-/
-- 本人临床需要用血享受优惠所需凭证。第一项取「无偿献血的公民本人」这类主体或条件，第二项取「无偿献血证书」这类对应事项。
def listedPair_ca6aba71fa52_15 (scope item : String) : Bool :=
  (["无偿献血的公民本人"] : List String).contains scope && (["无偿献血证书", "身份证明"] : List String).contains item
theorem rule_ca6aba71fa52_15 (s i : String) :
    listedPair_ca6aba71fa52_15 s i = true ↔ s ∈ (["无偿献血的公民本人"] : List String) ∧ i ∈ (["无偿献血证书", "身份证明"] : List String) := by
  simp only [listedPair_ca6aba71fa52_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ca6aba71fa52_15 "无偿献血的公民本人" "无偿献血证书" = true := by decide
example : listedPair_ca6aba71fa52_15 "无偿献血的公民本人" "身份证明" = true := by decide
example : listedPair_ca6aba71fa52_15 "无偿献血的公民本人" "未列事项" = false := by decide
example : listedPair_ca6aba71fa52_15 "未列对象" "身份证明" = false := by decide

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第十八条（节选）　血站应做好血液的储备、管理工作，保障医疗用血的需求，确保供血的质量。
公共政策、机构分工与行政管理事项
-/
-- 仅列机构的公共服务责任。第一项取「血站」这类主体或条件，第二项取「保障医疗用血的需求」这类对应事项。
def listedPair_ca6aba71fa52_18 (scope item : String) : Bool :=
  (["血站"] : List String).contains scope && (["保障医疗用血的需求", "确保供血的质量"] : List String).contains item
theorem rule_ca6aba71fa52_18 (s i : String) :
    listedPair_ca6aba71fa52_18 s i = true ↔ s ∈ (["血站"] : List String) ∧ i ∈ (["保障医疗用血的需求", "确保供血的质量"] : List String) := by
  simp only [listedPair_ca6aba71fa52_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ca6aba71fa52_18 "血站" "保障医疗用血的需求" = true := by decide
example : listedPair_ca6aba71fa52_18 "血站" "确保供血的质量" = true := by decide
example : listedPair_ca6aba71fa52_18 "血站" "未列事项" = false := by decide
example : listedPair_ca6aba71fa52_18 "未列对象" "确保供血的质量" = false := by decide

end LocalLaw.Supplement
